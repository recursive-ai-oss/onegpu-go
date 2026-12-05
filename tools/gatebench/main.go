// Command gatebench runs onegpu's kernel and device benchmarks on one machine and writes the README bench table.
//
// It builds the test binary of the kernels package (or takes a prebuilt one), checks the kernels against their CPU
// references, then runs the benchmark groups one by one: before each group it waits until the machine's one-minute load
// is at most -max-load (a group that had to start loaded is rerun), records the load while the group runs, and keeps the
// raw `go test -bench` output for benchstat. The table compares each row with the figure the onegpu-csharp documentation
// publishes for the same device and with the device's peak. See README.md in this directory for the method.
package main

import (
	"bufio"
	"context"
	_ "embed"
	"encoding/json"
	"flag"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"runtime"
	"sort"
	"strconv"
	"strings"
	"time"
)

//go:embed reference.json
var referenceJSON []byte

type device struct {
	ID      string             `json:"id"`
	Adapter string             `json:"adapter"`
	Peaks   map[string]float64 `json:"peaks_gflops"`
}

type group struct {
	Name  string `json:"name"`
	Pkg   string `json:"pkg"`
	Bench string `json:"bench"`
}

type row struct {
	ID     string             `json:"id"`
	Label  string             `json:"label"`
	Match  []string           `json:"match"`
	Unit   string             `json:"unit"` // gflops, us or ms: what the figure and the published number are in
	DType  string             `json:"dtype"`
	CSharp map[string]float64 `json:"csharp"`
}

type reference struct {
	Devices []device `json:"devices"`
	Groups  []group  `json:"groups"`
	Rows    []row    `json:"rows"`
}

type groupRun struct {
	Name          string    `json:"name"`
	Attempts      int       `json:"attempts"`
	StartedLoaded bool      `json:"started_loaded"`
	LoadStart     float64   `json:"load1_start"`
	LoadMin       float64   `json:"load1_min"`
	LoadMax       float64   `json:"load1_max"`
	LoadEnd       float64   `json:"load1_end"`
	Seconds       float64   `json:"seconds"`
	Benchmarks    int       `json:"benchmarks"`
	Truncated     bool      `json:"truncated"`
	Failed        string    `json:"failed,omitempty"`
	Started       time.Time `json:"started"`
}

var (
	repo       = flag.String("repo", ".", "the onegpu-go checkout (the working directory of the test binaries)")
	outDir     = flag.String("out", "bench-out", "directory for the table, raw output and run record")
	backend    = flag.String("backend", "", "GPU backend the benchmarks open (vulkan, metal); default the platform's")
	adapter    = flag.String("adapter", "", "adapter name fragment to open (ONEGPU_TEST_ADAPTER); default the platform's choice")
	count      = flag.Int("count", 6, "benchmark repetitions per row (benchstat wants at least 6)")
	groupsFlag = flag.String("groups", "", "comma-separated group names to run; default all")
	filter     = flag.String("filter", "", "replace every group's benchmark filter with this regular expression (a dry run)")
	benchtime  = flag.String("benchtime", "", "value for -test.benchtime, e.g. 1x or 200ms; default the testing package's")
	maxLoad    = flag.Float64("max-load", 2, "start a group only when the one-minute load average is at most this")
	waitMax    = flag.Duration("wait", 15*time.Minute, "longest wait for the load to fall before a group starts anyway (and is rerun)")
	reruns     = flag.Int("reruns", 2, "how many times a group that started loaded is rerun")
	groupLimit = flag.Duration("group-limit", 20*time.Minute, "longest wall time of one group; a group over it is cut and marked")
	binary     = flag.String("binary", "", "prebuilt kernels test binary (default: build ./kernels)")
	rootBinary = flag.String("root-binary", "", "prebuilt test binary of the root package (default: build it when a group needs it)")
	verifyRun  = flag.String("verify-run", "", "restrict the correctness check to tests matching this regular expression (a dry run); default all short tests")
	skipVerify = flag.Bool("skip-verify", false, "skip the CPU-reference check before timing (only for a dry run of the harness itself)")
	label      = flag.String("label", "", "text printed at the top of the table, e.g. \"indicative\"")
)

func main() {
	flag.Parse()
	if err := run(); err != nil {
		fmt.Fprintln(os.Stderr, "gatebench:", err)
		os.Exit(1)
	}
}

func run() error {
	var ref reference
	if err := json.Unmarshal(referenceJSON, &ref); err != nil {
		return err
	}
	if *count < 1 {
		return fmt.Errorf("-count must be at least 1")
	}
	absRepo, err := filepath.Abs(*repo)
	if err != nil {
		return err
	}
	out, err := filepath.Abs(*outDir)
	if err != nil {
		return err
	}
	rawDir := filepath.Join(out, "raw")
	if err := os.MkdirAll(rawDir, 0o755); err != nil {
		return err
	}
	selected := map[string]bool{}
	for _, g := range strings.Split(*groupsFlag, ",") {
		if g = strings.TrimSpace(g); g != "" {
			selected[g] = true
		}
	}
	var groups []group
	for _, g := range ref.Groups {
		if len(selected) == 0 || selected[g.Name] {
			if *filter != "" {
				g.Bench = *filter
			}
			groups = append(groups, g)
		}
	}
	if len(groups) == 0 {
		return fmt.Errorf("no group selected")
	}

	env := testEnv()
	bins := map[string]string{}
	build := func(pkg string) (string, error) {
		if b := bins[pkg]; b != "" {
			return b, nil
		}
		given := *binary
		if pkg == "." {
			given = *rootBinary
		}
		if given != "" {
			bins[pkg], _ = filepath.Abs(given)
			return bins[pkg], nil
		}
		name := "root.test"
		if pkg == "./kernels" {
			name = "kernels.test"
		}
		dst := filepath.Join(out, name)
		cmd := exec.Command("go", "test", "-c", "-o", dst, pkg)
		cmd.Dir, cmd.Stdout, cmd.Stderr = absRepo, os.Stderr, os.Stderr
		cmd.Env = os.Environ()
		if err := cmd.Run(); err != nil {
			return "", fmt.Errorf("building %s: %w", pkg, err)
		}
		bins[pkg] = dst
		return dst, nil
	}
	kbin, err := build("./kernels")
	if err != nil {
		return err
	}
	cwd := func(pkg string) string { return filepath.Join(absRepo, strings.TrimPrefix(pkg, "./")) }

	// Which device the benchmarks open.
	info, err := runCapture(kbin, cwd("./kernels"), env, 2*time.Minute, "-test.run", "^$", "-test.bench", "^BenchmarkDeviceInfo$", "-test.benchtime", "1x", "-test.v")
	if err != nil {
		return fmt.Errorf("device probe: %w\n%s", err, info)
	}
	var deviceLine string
	for _, l := range strings.Split(info, "\n") {
		if i := strings.Index(l, "device: "); i >= 0 {
			deviceLine = strings.TrimSpace(l[i+len("device: "):])
		}
	}
	if deviceLine == "" {
		return fmt.Errorf("no GPU device opened (the benchmarks skip without one):\n%s", info)
	}
	var dev *device
	for i := range ref.Devices {
		if strings.Contains(deviceLine, ref.Devices[i].Adapter) {
			dev = &ref.Devices[i]
		}
	}

	rec := machineRecord(deviceLine, loadNow())
	before := loadNow()

	// Correctness before timing: the kernels' own tests, against their CPU references, on the same device.
	if !*skipVerify {
		fmt.Fprintln(os.Stderr, "verifying kernels against the CPU references ...")
		vargs := []string{"-test.short", "-test.count", "1"}
		if *verifyRun != "" {
			vargs = append(vargs, "-test.run", *verifyRun)
		}
		vout, err := runCapture(kbin, cwd("./kernels"), env, 30*time.Minute, vargs...)
		_ = os.WriteFile(filepath.Join(out, "verify.txt"), []byte(vout), 0o644)
		if err != nil {
			return fmt.Errorf("kernel check failed, nothing was timed (see %s):\n%s", filepath.Join(out, "verify.txt"), tail(vout, 20))
		}
	}

	var runs []groupRun
	results := map[string][]sample{} // benchmark name -> samples over all groups
	for _, g := range groups {
		bin, err := build(g.Pkg)
		if err != nil {
			return err
		}
		var gr groupRun
		var text string
		for attempt := 1; attempt <= 1+*reruns; attempt++ {
			gr, text = runGroup(g, bin, cwd(g.Pkg), env, out)
			gr.Attempts = attempt
			if !gr.StartedLoaded {
				break
			}
			fmt.Fprintf(os.Stderr, "group %s started under load %.2f; rerunning\n", g.Name, gr.LoadStart)
		}
		runs = append(runs, gr)
		_ = os.WriteFile(filepath.Join(rawDir, g.Name+".txt"), []byte(text), 0o644)
		for _, s := range parse(text) {
			results[s.name] = append(results[s.name], s)
		}
	}
	after := loadNow()

	table := render(ref, dev, rec, results, runs, before, after)
	if err := os.WriteFile(filepath.Join(out, "results.md"), []byte(table), 0o644); err != nil {
		return err
	}
	js, _ := json.MarshalIndent(struct {
		Machine map[string]string `json:"machine"`
		Device  string            `json:"device"`
		Groups  []groupRun        `json:"groups"`
		Before  float64           `json:"load1_before"`
		After   float64           `json:"load1_after"`
	}{rec, deviceLine, runs, before, after}, "", " ")
	if err := os.WriteFile(filepath.Join(out, "run.json"), js, 0o644); err != nil {
		return err
	}
	if p, err := exec.LookPath("benchstat"); err == nil {
		for _, g := range groups {
			raw := filepath.Join(rawDir, g.Name+".txt")
			if o, err := exec.Command(p, raw).Output(); err == nil {
				_ = os.WriteFile(filepath.Join(out, "raw", g.Name+".benchstat.txt"), o, 0o644)
			}
		}
	}
	fmt.Print(table)
	return nil
}

// testEnv is the environment of the test binaries: the requested device, and none of the validation switches, which
// slow every call and would make the numbers unrepresentative.
func testEnv() []string {
	var env []string
	for _, e := range os.Environ() {
		k, _, _ := strings.Cut(e, "=")
		switch k {
		case "ONEGPU_VALIDATION", "MTL_DEBUG_LAYER", "MTL_DEBUG_LAYER_ERROR_MODE", "MTL_SHADER_VALIDATION", "MTL_CAPTURE_ENABLED":
			continue
		}
		env = append(env, e)
	}
	if *backend != "" {
		env = append(env, "ONEGPU_TEST_BACKEND="+*backend)
	}
	if *adapter != "" {
		env = append(env, "ONEGPU_TEST_ADAPTER="+*adapter)
	}
	return env
}

func runCapture(bin, dir string, env []string, limit time.Duration, args ...string) (string, error) {
	ctx, cancel := context.WithTimeout(context.Background(), limit)
	defer cancel()
	cmd := exec.CommandContext(ctx, bin, args...)
	cmd.Dir, cmd.Env = dir, env
	b, err := cmd.CombinedOutput()
	return string(b), err
}

// runGroup waits for a quiet machine, runs one benchmark group and samples the load while it runs.
func runGroup(g group, bin, dir string, env []string, out string) (groupRun, string) {
	gr := groupRun{Name: g.Name}
	deadline := time.Now().Add(*waitMax)
	for loadNow() > *maxLoad && time.Now().Before(deadline) {
		fmt.Fprintf(os.Stderr, "group %s: waiting for load1 <= %.1f (now %.2f)\n", g.Name, *maxLoad, loadNow())
		time.Sleep(10 * time.Second)
	}
	fmt.Fprintf(os.Stderr, "group %s: starting at load1 %.2f\n", g.Name, loadNow())
	gr.LoadStart = loadNow()
	gr.StartedLoaded = gr.LoadStart > *maxLoad
	gr.Started = time.Now().UTC()
	gr.LoadMin, gr.LoadMax = gr.LoadStart, gr.LoadStart

	args := []string{"-test.run", "^$", "-test.bench", g.Bench, "-test.benchmem", "-test.count", strconv.Itoa(*count), "-test.timeout", (*groupLimit + 5*time.Minute).String()}
	if *benchtime != "" {
		args = append(args, "-test.benchtime", *benchtime)
	}
	ctx, cancel := context.WithTimeout(context.Background(), *groupLimit)
	defer cancel()
	cmd := exec.CommandContext(ctx, bin, args...)
	cmd.Dir, cmd.Env = dir, env
	var buf strings.Builder
	cmd.Stdout, cmd.Stderr = &buf, &buf

	stop := make(chan struct{})
	done := make(chan struct{})
	go func() {
		defer close(done)
		t := time.NewTicker(5 * time.Second)
		defer t.Stop()
		for {
			select {
			case <-stop:
				return
			case <-t.C:
				l := loadNow()
				gr.LoadMin, gr.LoadMax = min(gr.LoadMin, l), max(gr.LoadMax, l)
			}
		}
	}()
	t0 := time.Now()
	err := cmd.Run()
	gr.Seconds = time.Since(t0).Seconds()
	close(stop)
	<-done
	gr.LoadEnd = loadNow()
	gr.LoadMax = max(gr.LoadMax, gr.LoadEnd)
	if ctx.Err() != nil {
		gr.Truncated = true
	}
	if err != nil {
		gr.Failed = err.Error()
	}
	text := buf.String()
	gr.Benchmarks = len(parse(text))
	return gr, text
}

type sample struct {
	name    string
	ns      float64
	metrics map[string]float64
}

var nameSuffix = regexp.MustCompile(`-\d+$`)

// parse reads `go test -bench` lines: name, iterations, then value-unit pairs.
func parse(text string) []sample {
	var out []sample
	sc := bufio.NewScanner(strings.NewReader(text))
	sc.Buffer(make([]byte, 1<<20), 1<<20)
	for sc.Scan() {
		f := strings.Fields(sc.Text())
		if len(f) < 4 || !strings.HasPrefix(f[0], "Benchmark") {
			continue
		}
		if _, err := strconv.Atoi(f[1]); err != nil {
			continue
		}
		s := sample{name: nameSuffix.ReplaceAllString(strings.TrimPrefix(f[0], "Benchmark"), ""), metrics: map[string]float64{}}
		for i := 2; i+1 < len(f); i += 2 {
			v, err := strconv.ParseFloat(f[i], 64)
			if err != nil {
				break
			}
			s.metrics[f[i+1]] = v
		}
		ns, ok := s.metrics["ns/op"]
		if !ok {
			continue
		}
		s.ns = ns
		out = append(out, s)
	}
	return out
}

func median(v []float64) float64 {
	sort.Float64s(v)
	n := len(v)
	if n == 0 {
		return 0
	}
	if n%2 == 1 {
		return v[n/2]
	}
	return (v[n/2-1] + v[n/2]) / 2
}

func tail(s string, n int) string {
	l := strings.Split(strings.TrimRight(s, "\n"), "\n")
	if len(l) > n {
		l = l[len(l)-n:]
	}
	return strings.Join(l, "\n")
}

// render builds the markdown report.
func render(ref reference, dev *device, rec map[string]string, results map[string][]sample, runs []groupRun, before, after float64) string {
	var b strings.Builder
	if *label != "" {
		fmt.Fprintf(&b, "**%s**\n\n", *label)
	}
	fmt.Fprintf(&b, "## Bench table\n\n")
	keys := make([]string, 0, len(rec))
	for k := range rec {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	for _, k := range keys {
		fmt.Fprintf(&b, "- %s: %s\n", k, rec[k])
	}
	fmt.Fprintf(&b, "- load1 before / after the run: %.2f / %.2f; each group started at load1 <= %.1f or was rerun (see below)\n", before, after, *maxLoad)
	fmt.Fprintf(&b, "- repetitions per row: %d (median shown; raw output in raw/ for benchstat)\n\n", *count)
	if dev == nil {
		b.WriteString("This device has no published reference: rows show the Go figure alone.\n\n")
	}
	b.WriteString("Ratio is Go over C# in speed (above 1 means Go is faster); % of peak uses the device peak for the row's element type.\n\n")
	b.WriteString("| row | Go | C# published | ratio | % of device peak |\n|---|---:|---:|---:|---:|\n")
	used := map[string]bool{}
	for _, r := range ref.Rows {
		var samples []sample
		for _, m := range r.Match {
			re, err := regexp.Compile(m)
			if err != nil {
				continue
			}
			names := make([]string, 0)
			for n := range results {
				if re.MatchString(n) {
					names = append(names, n)
				}
			}
			sort.Strings(names)
			for _, n := range names {
				samples = append(samples, results[n]...)
				used[n] = true
			}
			if len(samples) > 0 {
				break
			}
		}
		if len(samples) == 0 {
			continue
		}
		var goV float64
		var cell string
		switch r.Unit {
		case "gflops":
			var v []float64
			for _, s := range samples {
				if g, ok := s.metrics["GFLOP/s"]; ok {
					v = append(v, g)
				}
			}
			goV = median(v)
			cell = fmt.Sprintf("%.0f GFLOP/s", goV)
		case "us":
			var v []float64
			for _, s := range samples {
				v = append(v, s.ns/1e3)
			}
			goV = median(v)
			cell = fmt.Sprintf("%.1f us", goV)
		default:
			var v []float64
			for _, s := range samples {
				v = append(v, s.ns/1e6)
			}
			goV = median(v)
			cell = fmt.Sprintf("%.3f ms", goV)
		}
		cs, ratio, peak := "-", "-", "-"
		if dev != nil {
			if c, ok := r.CSharp[dev.ID]; ok && c > 0 && goV > 0 {
				switch r.Unit {
				case "gflops":
					cs, ratio = fmt.Sprintf("%.0f GFLOP/s", c), fmt.Sprintf("%.2f", goV/c)
				case "us":
					cs, ratio = fmt.Sprintf("%.1f us", c), fmt.Sprintf("%.2f", c/goV)
				default:
					cs, ratio = fmt.Sprintf("%.3g ms", c), fmt.Sprintf("%.2f", c/goV)
				}
			}
			if p, ok := dev.Peaks[r.DType]; ok && p > 0 && (r.Unit == "gflops" || strings.HasPrefix(r.ID, "attn-") || strings.HasPrefix(r.ID, "conv-")) {
				var g []float64
				for _, s := range samples {
					if v, ok := s.metrics["GFLOP/s"]; ok {
						g = append(g, v)
					}
				}
				if len(g) > 0 {
					peak = fmt.Sprintf("%.1f %%", 100*median(g)/p)
				}
			}
		}
		fmt.Fprintf(&b, "| %s | %s | %s | %s | %s |\n", r.Label, cell, cs, ratio, peak)
	}

	var extra []string
	for n := range results {
		if !used[n] {
			extra = append(extra, n)
		}
	}
	sort.Strings(extra)
	if len(extra) > 0 {
		b.WriteString("\n### Rows without a published figure\n\n| benchmark | time per op | GFLOP/s |\n|---|---:|---:|\n")
		for _, n := range extra {
			var ns, gf []float64
			for _, s := range results[n] {
				ns = append(ns, s.ns)
				if g, ok := s.metrics["GFLOP/s"]; ok {
					gf = append(gf, g)
				}
			}
			t := median(ns)
			ts := fmt.Sprintf("%.0f ns", t)
			switch {
			case t >= 1e6:
				ts = fmt.Sprintf("%.3f ms", t/1e6)
			case t >= 1e3:
				ts = fmt.Sprintf("%.1f us", t/1e3)
			}
			g := "-"
			if len(gf) > 0 {
				g = fmt.Sprintf("%.0f", median(gf))
			}
			fmt.Fprintf(&b, "| %s | %s | %s |\n", n, ts, g)
		}
	}

	b.WriteString("\n### Groups\n\n| group | attempts | benchmarks | seconds | load1 start / min / max / end | notes |\n|---|---:|---:|---:|---|---|\n")
	for _, g := range runs {
		var notes []string
		if g.StartedLoaded {
			notes = append(notes, "started loaded after every rerun")
		}
		if g.Truncated {
			notes = append(notes, "cut at the group time limit")
		}
		if g.Failed != "" {
			notes = append(notes, "failed: "+g.Failed)
		}
		if g.Benchmarks == 0 {
			notes = append(notes, "no benchmark matched")
		}
		fmt.Fprintf(&b, "| %s | %d | %d | %.0f | %.2f / %.2f / %.2f / %.2f | %s |\n", g.Name, g.Attempts, g.Benchmarks, g.Seconds, g.LoadStart, g.LoadMin, g.LoadMax, g.LoadEnd, strings.Join(notes, "; "))
	}
	return b.String()
}

// machineRecord describes the machine: CPU, cores, OS, GPU, driver and the device the benchmarks opened.
func machineRecord(deviceLine string, load float64) map[string]string {
	rec := map[string]string{
		"device opened": deviceLine,
		"go":            runtime.Version(),
		"os/arch":       runtime.GOOS + "/" + runtime.GOARCH,
		"cpu cores":     strconv.Itoa(runtime.NumCPU()),
		"date (UTC)":    time.Now().UTC().Format("2006-01-02 15:04"),
	}
	switch runtime.GOOS {
	case "linux":
		if f, err := os.Open("/proc/cpuinfo"); err == nil {
			sc := bufio.NewScanner(f)
			for sc.Scan() {
				if k, v, ok := strings.Cut(sc.Text(), ":"); ok && strings.TrimSpace(k) == "model name" {
					rec["cpu"] = strings.TrimSpace(v)
					break
				}
			}
			f.Close()
		}
		if o, err := exec.Command("nvidia-smi", "--query-gpu=name,driver_version", "--format=csv,noheader").Output(); err == nil {
			rec["gpu, driver"] = strings.TrimSpace(strings.Split(string(o), "\n")[0])
		}
		if b, err := os.ReadFile("/etc/os-release"); err == nil {
			for _, l := range strings.Split(string(b), "\n") {
				if v, ok := strings.CutPrefix(l, "PRETTY_NAME="); ok {
					rec["os"] = strings.Trim(v, `"`)
				}
			}
		}
	case "darwin":
		if o, err := exec.Command("sysctl", "-n", "machdep.cpu.brand_string").Output(); err == nil {
			rec["cpu"] = strings.TrimSpace(string(o))
		}
		if o, err := exec.Command("sw_vers", "-productVersion").Output(); err == nil {
			rec["os"] = "macOS " + strings.TrimSpace(string(o))
		}
		if o, err := exec.Command("sysctl", "-n", "hw.model").Output(); err == nil {
			rec["machine"] = strings.TrimSpace(string(o))
		}
	}
	return rec
}

// loadNow returns the one-minute load average, or 0 where the platform gives none.
func loadNow() float64 {
	switch runtime.GOOS {
	case "linux":
		b, err := os.ReadFile("/proc/loadavg")
		if err != nil {
			return 0
		}
		f := strings.Fields(string(b))
		if len(f) == 0 {
			return 0
		}
		v, _ := strconv.ParseFloat(f[0], 64)
		return v
	case "darwin":
		o, err := exec.Command("sysctl", "-n", "vm.loadavg").Output()
		if err != nil {
			return 0
		}
		f := strings.Fields(strings.Trim(string(o), "{} \n"))
		if len(f) == 0 {
			return 0
		}
		v, _ := strconv.ParseFloat(f[0], 64)
		return v
	}
	return 0
}

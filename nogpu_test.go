//go:build linux && !android

package onegpu_test

import (
	"debug/elf"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
)

// A CPU-only program built with onegpu_nogpu is a static executable: no
// interpreter, no needed libraries. Without the tag the Vulkan backend's FFI
// makes it a dynamic glibc program, which the second build confirms so that the
// first check cannot pass for the wrong reason.
func TestNoGPUTagIsStatic(t *testing.T) {
	if testing.Short() {
		t.Skip("builds two programs")
	}
	goTool, err := exec.LookPath("go")
	if err != nil {
		t.Skip("no go tool on PATH")
	}
	dir := t.TempDir()
	build := func(name string, tags ...string) *elf.File {
		out := filepath.Join(dir, name)
		args := []string{"build", "-o", out}
		if len(tags) > 0 {
			args = append(args, "-tags", tags[0])
		}
		args = append(args, "./testdata/nogpuprog")
		cmd := exec.Command(goTool, args...)
		cmd.Env = append(os.Environ(), "CGO_ENABLED=0")
		if b, err := cmd.CombinedOutput(); err != nil {
			t.Fatalf("go build: %v\n%s", err, b)
		}
		f, err := elf.Open(out)
		if err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() { f.Close() })
		return f
	}
	dynamic := func(f *elf.File) bool {
		for _, p := range f.Progs {
			if p.Type == elf.PT_INTERP {
				return true
			}
		}
		libs, _ := f.ImportedLibraries()
		return len(libs) > 0
	}
	if !dynamic(build("full")) {
		t.Fatal("the default build is expected to link the C library dynamically")
	}
	if dynamic(build("nogpu", "onegpu_nogpu")) {
		t.Fatal("onegpu_nogpu build is dynamically linked")
	}
}

// With cgo enabled the standard library links runtime/cgo (the race detector
// and os/user's C lookup need it), which defines the runtime hooks that the FFI
// otherwise supplies itself. The program must still link and run, and the FFI
// must work through the runtime's own hooks.
func TestLinksWithRuntimeCgo(t *testing.T) {
	if testing.Short() {
		t.Skip("builds a program")
	}
	goTool, err := exec.LookPath("go")
	if err != nil {
		t.Skip("no go tool on PATH")
	}
	if _, err := exec.LookPath("gcc"); err != nil {
		t.Skip("no C compiler")
	}
	out := filepath.Join(t.TempDir(), "prog")
	cmd := exec.Command(goTool, "build", "-o", out, "./testdata/cgolinkprog")
	cmd.Env = append(os.Environ(), "CGO_ENABLED=1")
	if b, err := cmd.CombinedOutput(); err != nil {
		t.Fatalf("go build with cgo: %v\n%s", err, b)
	}
	if b, err := exec.Command(out).CombinedOutput(); err != nil {
		t.Fatalf("run: %v\n%s", err, b)
	}
}

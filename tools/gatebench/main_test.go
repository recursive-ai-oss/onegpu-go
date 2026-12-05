package main

import (
	"encoding/json"
	"strings"
	"testing"
)

const sampleOutput = `goos: linux
BenchmarkSpeedGemm/square-f16-4096-32   	      10	 3400000 ns/op	 40000 GFLOP/s	 4096 B/op	 12 allocs/op
BenchmarkSpeedGemm/square-f16-4096-32   	      10	 3500000 ns/op	 39000 GFLOP/s	 4096 B/op	 12 allocs/op
BenchmarkSpeedGemm/square-f16-4096-32   	      10	 3600000 ns/op	 38000 GFLOP/s	 4096 B/op	 12 allocs/op
BenchmarkRecurrent/BiLSTM-seq80-in256-h256-b1-32 	 700	 750000 ns/op	 110 GFLOP/s
BenchmarkUpload64KiB-32 	 1000	 5000 ns/op
PASS
`

func TestParseAndRender(t *testing.T) {
	var ref reference
	if err := json.Unmarshal(referenceJSON, &ref); err != nil {
		t.Fatal(err)
	}
	s := parse(sampleOutput)
	if len(s) != 5 || s[0].name != "SpeedGemm/square-f16-4096" || s[0].metrics["GFLOP/s"] != 40000 {
		t.Fatalf("parse: %+v", s)
	}
	results := map[string][]sample{}
	for _, x := range s {
		results[x.name] = append(results[x.name], x)
	}
	*count = 3
	dev := &ref.Devices[0]
	out := render(ref, dev, map[string]string{"cpu": "x"}, results, []groupRun{{Name: "g", Attempts: 1, Benchmarks: 5}}, 0.5, 0.6)
	for _, want := range []string{
		"| GEMM f16 4096 | 39000 GFLOP/s | 36500 GFLOP/s | 1.07 | 67.2 % |",
		"| BiLSTM seq80 in256 h256 b1 | 0.750 ms | 0.68 ms | 0.91 | - |",
		"| Upload64KiB | 5.0 us | - |",
	} {
		if !strings.Contains(out, want) {
			t.Errorf("table lacks %q:\n%s", want, out)
		}
	}
}

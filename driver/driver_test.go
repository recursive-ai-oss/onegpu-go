package driver_test

import (
	"strings"
	"testing"

	"recursiveai.org/go/onegpu/driver"
)

func TestDescribe(t *testing.T) {
	var none driver.ComputeCapabilities
	if none.Describe() != "" {
		t.Fatalf("the zero value reports nothing, got %q", none.Describe())
	}
	c := driver.ComputeCapabilities{SubgroupSize: 32, SubgroupMinSize: 16, SubgroupMaxSize: 64, SubgroupOps: driver.SubgroupBasic | driver.SubgroupShuffleRelative, MaxBufferBytes: 1 << 30}
	d := c.Describe()
	if !strings.Contains(d, "Subgroup size 32 (range 16..64), operations basic, shuffle_relative") || strings.Count(d, "\n") != 4 {
		t.Fatalf("%q", d)
	}
}

func TestNames(t *testing.T) {
	ops := (driver.SubgroupVote | driver.SubgroupQuad).Names()
	if len(ops) != 2 || ops[0] != "vote" || ops[1] != "quad" {
		t.Fatal(ops)
	}
	f := (driver.FeatureFloat16 | driver.FeatureCooperativeMatrix).Names()
	if len(f) != 2 || f[0] != "float16" || f[1] != "cooperativematrix" {
		t.Fatal(f)
	}
	if driver.AdapterSoftware.String() != "software" || driver.LostNoProgress.String() != "noprogress" {
		t.Fatal("names")
	}
}

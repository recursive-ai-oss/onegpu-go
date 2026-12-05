package spirv

import (
	"os"
	"path/filepath"
	"sort"
	"testing"
)

// FuzzSpirvModules starts from the compiler-made modules the library ships, so mutations stay near valid
// modules and reach the operand walk, the entry-point table and the cooperative-matrix scan rather than stopping at the
// header checks. A module Parse accepts must also answer the lookups the root makes.
func FuzzSpirvModules(f *testing.F) {
	files, _ := filepath.Glob("../../kernels/internal/shaders/*.spv")
	sort.Slice(files, func(i, j int) bool {
		a, _ := os.Stat(files[i])
		b, _ := os.Stat(files[j])
		if a == nil || b == nil || a.Size() == b.Size() {
			return files[i] < files[j]
		}
		return a.Size() < b.Size()
	})
	seeded := 0
	for _, name := range files {
		if b, err := os.ReadFile(name); err == nil && len(b) <= 24<<10 {
			f.Add(b)
			if seeded++; seeded == 24 {
				break
			}
		}
	}
	f.Add(spvModule(spvBase()...))
	f.Fuzz(func(t *testing.T, b []byte) {
		m, err := Parse(b)
		if err != nil {
			return
		}
		if len(m.EntryPoints) == 0 {
			t.Fatal("a module with no entry point was accepted")
		}
		for _, ep := range m.EntryPoints {
			if _, ok := m.EntryFor(ep.Name, ep.Model); !ok {
				t.Fatalf("entry %q of model %d listed but not found", ep.Name, ep.Model)
			}
			m.Entry(ep.Name)
		}
		if m2, err := Parse(b); err != nil || len(m2.Capabilities) != len(m.Capabilities) || len(m2.EntryPoints) != len(m.EntryPoints) {
			t.Fatal("a second parse of the same bytes differs")
		}
	})
}

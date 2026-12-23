package vulkan

import (
	"os"
	"path/filepath"
	"testing"
)

// The load rules need no Vulkan: a copy of a small system DLL under a name of its own stands in for the loader.
func TestOpenLoader(t *testing.T) {
	system := filepath.Join(os.Getenv("SystemRoot"), "System32", "version.dll")
	dll, err := os.ReadFile(system)
	if err != nil {
		t.Fatal(err)
	}
	// Not t.TempDir: a loaded DLL cannot be removed, which would fail the test.
	dir, err := os.MkdirTemp("", "onegpu")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(dir) })
	const name = "onegpu_loader_test.dll"
	path := filepath.Join(dir, name)
	if err := os.WriteFile(path, dll, 0o600); err != nil {
		t.Fatal(err)
	}
	t.Chdir(dir)

	// Refused and not found come first: once loaded, a DLL is found by its bare name.
	for _, refused := range []string{`.\` + name, "./" + name, filepath.VolumeName(dir) + name, path[len(filepath.VolumeName(path)):]} {
		if _, err := vkOpenLoader(refused); err == nil {
			t.Errorf("%q: a relative path loaded", refused)
		}
	}
	if _, err := vkOpenLoader(name); err == nil {
		t.Errorf("%q: a bare name outside System32 loaded", name)
	}
	if _, err := vkOpenLoader(filepath.Join(dir, "missing.dll"), "version.dll"); err != nil {
		t.Errorf("the name after a path that does not load: %v", err)
	}
	for _, full := range []string{path, filepath.ToSlash(path)} {
		if lib, err := vkOpenLoader(full); err != nil || lib == 0 {
			t.Errorf("%q: handle %#x, %v", full, lib, err)
		}
	}
}

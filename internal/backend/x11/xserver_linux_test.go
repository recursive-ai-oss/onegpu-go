//go:build linux && !android && (amd64 || arm64)

package x11

import (
	"os"
	"os/exec"
	"strings"
	"testing"
)

// x11TestServer returns the name of an X server for a test: ONEGPU_TEST_X_DISPLAY when set, otherwise a private Xvfb
// that ends with the test. The DISPLAY variable is never used, so a test never opens windows on a person's screen.
func x11TestServer(t *testing.T) string {
	t.Helper()
	if n := os.Getenv("ONEGPU_TEST_X_DISPLAY"); n != "" {
		return n
	}
	path, err := exec.LookPath("Xvfb")
	if err != nil {
		t.Skip("no X server: set ONEGPU_TEST_X_DISPLAY or install Xvfb")
	}
	rd, wr, err := os.Pipe()
	if err != nil {
		t.Fatal(err)
	}
	cmd := exec.Command(path, "-displayfd", "3", "-screen", "0", "1280x1024x24", "-nolisten", "tcp")
	cmd.ExtraFiles = []*os.File{wr}
	if err := cmd.Start(); err != nil {
		t.Skipf("cannot start Xvfb: %v", err)
	}
	wr.Close()
	t.Cleanup(func() { _ = cmd.Process.Kill(); _, _ = cmd.Process.Wait() })
	buf := make([]byte, 32)
	n, _ := rd.Read(buf)
	rd.Close()
	num := strings.TrimSpace(string(buf[:n]))
	if num == "" {
		t.Skip("Xvfb did not report a display")
	}
	return ":" + num
}

func TestResizeWaitsForTheServer(t *testing.T) {
	d, err := Open(x11TestServer(t))
	if err != nil {
		t.Skip(err)
	}
	defer d.Close()
	w, err := d.CreateWindow(20, 20)
	if err != nil {
		t.Fatal(err)
	}
	if err := d.Resize(w, 77, 55); err != nil {
		t.Fatal(err)
	}
	if gw, gh, ok := d.geometry(w); !ok || gw != 77 || gh != 55 {
		t.Fatalf("geometry %dx%d ok=%v, want 77x55", gw, gh, ok)
	}
}

//go:build (linux && !android && (amd64 || arm64)) || windows

package onegpu_test

import (
	"os"
	"os/exec"
	"strings"
	"testing"
)

// cvXServer returns the name of an X server for a test: ONEGPU_TEST_X_DISPLAY when set, otherwise a private Xvfb
// that ends with the test. The DISPLAY variable is never used, so a test never opens windows on a person's screen.
func cvXServer(t *testing.T) string {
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

// cvOnXServer makes a test run with the X server it chose as its process's DISPLAY. A Vulkan driver reads DISPLAY from the
// C environment when it first opens its own X connection, and Go's os.Setenv does not reach that environment without cgo,
// so when the test process was started with another DISPLAY (or none) the test runs again as a child started with the
// right one, and the parent reports the child's result. It returns the server's name, or "" in the parent.
func cvOnXServer(t *testing.T) string {
	t.Helper()
	name := cvXServer(t)
	if os.Getenv("DISPLAY") == name && os.Getenv("ONEGPU_TEST_X_CHILD") != "" {
		return name
	}
	if os.Getenv("ONEGPU_TEST_X_CHILD") != "" {
		t.Fatalf("child started with DISPLAY=%q, want %q", os.Getenv("DISPLAY"), name)
	}
	cmd := exec.Command(os.Args[0], "-test.run=^"+t.Name()+"$", "-test.v", "-test.short")
	cmd.Env = append(os.Environ(), "DISPLAY="+name, "ONEGPU_TEST_X_DISPLAY="+name, "ONEGPU_TEST_X_CHILD=1")
	out, err := cmd.CombinedOutput()
	if err != nil {
		t.Fatalf("%v\n%s", err, out)
	}
	if strings.Contains(string(out), "--- SKIP") {
		t.Skipf("skipped in the child:\n%s", out)
	}
	return ""
}

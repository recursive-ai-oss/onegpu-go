//go:build linux && !android && (amd64 || arm64)

package x11

import "testing"

// An X error (a request on a window that no longer exists) must not end the process: Xlib's default handler would.
func TestErrorHandlerKeepsProcessAlive(t *testing.T) {
	d, err := Open(x11TestServer(t))
	if err != nil {
		t.Skip(err)
	}
	defer d.Close()
	w, err := d.CreateWindow(16, 16)
	if err != nil {
		t.Fatal(err)
	}
	if err := d.Destroy(w); err != nil {
		t.Fatal(err)
	}
	// Both requests name a destroyed window: the server answers BadWindow.
	_ = d.Destroy(w)
	_ = d.Resize(w, 32, 32)
}

package cpu

import (
	"bytes"
	"testing"

	"recursiveai.org/go/onegpu/driver"
	"recursiveai.org/go/onegpu/internal/texel"
)

// FuzzCPUTransfer runs buffer writes, reads and copies against a byte-slice model of the buffers, and region copies between
// buffers and a texture against the region's own bytes. Ranges lie inside their objects and copies inside one buffer do not
// overlap, as the root guarantees.
func FuzzCPUTransfer(f *testing.F) {
	f.Add([]byte{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28})
	f.Add([]byte{3, 0, 0, 7, 1, 9, 9, 9, 2, 4, 5, 2, 0, 1, 3, 3, 3, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1})
	f.Fuzz(func(t *testing.T, data []byte) {
		fzRun(t, func() { fzTransfer(t, data) })
	})
}

func fzTransfer(t *testing.T, data []byte) {
	d := fzDevice(t)
	r := &fzReader{b: data}
	sizes := []uint64{40 + uint64(r.n(200)), 1 + uint64(r.n(300))}
	var bufs [2]*buffer
	var model [2][]byte
	for i := range bufs {
		b, err := d.CreateBuffer(driver.BufferDesc{Size: sizes[i], Usage: fzAllUsage})
		if err != nil {
			t.Fatal(err)
		}
		bufs[i] = b.(*buffer)
		model[i] = make([]byte, sizes[i])
	}
	desc := fzDesc(r)
	desc.Usage = driver.TextureCopySrc | driver.TextureCopyDst | driver.TextureSampled
	tex, err := d.CreateTexture(desc)
	if err != nil {
		t.Fatal(err)
	}
	im := tex.(*texture).img
	for step := 0; step < 8; step++ {
		switch r.n(5) {
		case 0: // write
			i := r.n(2)
			off := uint64(r.n(int(sizes[i])))
			n := r.n(int(sizes[i]-off) + 1)
			p := make([]byte, n)
			for k := range p {
				p[k] = r.u8() + byte(k)
			}
			if err := d.Write(bufs[i], off, p); err != nil {
				t.Fatal(err)
			}
			copy(model[i][off:], p)
		case 1: // read
			i := r.n(2)
			off := uint64(r.n(int(sizes[i])))
			n := r.n(int(sizes[i]-off) + 1)
			got := make([]byte, n)
			if _, err := d.Read(bufs[i], off, got); err != nil {
				t.Fatal(err)
			}
			if !bytes.Equal(got, model[i][off:off+uint64(n)]) {
				t.Fatalf("read of buffer %d [%d,%d) differs from the model", i, off, off+uint64(n))
			}
		case 2: // copy
			s, dst := r.n(2), r.n(2)
			so, do := uint64(r.n(int(sizes[s]))), uint64(r.n(int(sizes[dst])))
			n := min(uint64(1+r.n(100)), sizes[s]-so, sizes[dst]-do)
			if s == dst && so < do+n && do < so+n {
				continue // the root refuses overlapping ranges of one buffer
			}
			if err := d.Submit([]driver.Command{driver.CopyBuffer{Src: bufs[s], Dst: bufs[dst], SrcOffset: so, DstOffset: do, Size: n}}); err != nil {
				t.Fatal(err)
			}
			copy(model[dst][do:do+n], append([]byte(nil), model[s][so:so+n]...))
		case 3: // texture write and read back
			if im.Samples > 1 {
				continue
			}
			reg := fzRegionOf(r, im)
			n := int(reg.Width) * int(reg.Height) * int(reg.Depth) * im.BPT
			p := make([]byte, n)
			for k := range p {
				p[k] = r.u8() + byte(k)
			}
			if err := d.WriteTexture(tex, reg, p); err != nil {
				t.Fatal(err)
			}
			got := make([]byte, n)
			if _, err := d.ReadTexture(tex, reg, got); err != nil {
				t.Fatal(err)
			}
			if !bytes.Equal(got, p) {
				t.Fatal("a texture region read back differs from what was written")
			}
		case 4: // texture to buffer and back, with the root's resolved pitches
			if im.Samples > 1 {
				continue
			}
			reg := fzRegionOf(r, im)
			bpt := uint64(im.BPT)
			i := r.n(2)
			bpr := uint64(reg.Width)*bpt + uint64(r.n(3))*bpt
			rpi := uint64(reg.Height) + uint64(r.n(2))
			need := texelStrided(reg, bpt, bpr, rpi)
			off := 4 * bpt * uint64(r.n(3)) // a multiple of 4 and of the texel size
			if off+need > sizes[i] {
				continue
			}
			lay := driver.BufferTextureCopy{Offset: off, BytesPerRow: bpr, RowsPerImage: rpi}
			if err := d.Submit([]driver.Command{driver.CopyTextureToBuffer{Src: tex, Dst: bufs[i], Region: reg, Layout: lay}}); err != nil {
				t.Fatal(err)
			}
			if _, err := d.Read(bufs[i], 0, model[i]); err != nil { // the model takes the device's bytes: only the rows the copy touches are checked below
				t.Fatal(err)
			}
			tight := make([]byte, int(reg.Width)*int(reg.Height)*int(reg.Depth)*im.BPT)
			if _, err := d.ReadTexture(tex, reg, tight); err != nil {
				t.Fatal(err)
			}
			rb := uint64(reg.Width) * bpt
			for z := uint64(0); z < uint64(reg.Depth); z++ {
				for y := uint64(0); y < uint64(reg.Height); y++ {
					o := off + z*rpi*bpr + y*bpr
					row := (z*uint64(reg.Height) + y) * rb
					if !bytes.Equal(model[i][o:o+rb], tight[row:row+rb]) {
						t.Fatalf("row %d of slice %d in the buffer differs from the texture", y, z)
					}
				}
			}
			if err := d.Submit([]driver.Command{driver.CopyBufferToTexture{Src: bufs[i], Dst: tex, Region: reg, Layout: lay}}); err != nil {
				t.Fatal(err)
			}
		}
	}
	// A final read of everything must equal the model: copies and texture transfers did not touch bytes outside their ranges.
	for i := range bufs {
		got := make([]byte, sizes[i])
		if _, err := d.Read(bufs[i], 0, got); err != nil {
			t.Fatal(err)
		}
		if !bytes.Equal(got, model[i]) {
			t.Fatalf("buffer %d differs from the model at the end", i)
		}
	}
}

// texelStrided is the span in bytes of a strided region copy.
func texelStrided(r driver.TextureRegion, bpt, bpr, rpi uint64) uint64 {
	return (uint64(r.Depth)-1)*rpi*bpr + (uint64(r.Height)-1)*bpr + uint64(r.Width)*bpt
}

// fzRegionOf picks a region inside a level of im.
func fzRegionOf(r *fzReader, im *texel.Image) driver.TextureRegion {
	mip := r.n(im.Mips)
	w, h, d := im.Level(mip)
	reg := driver.TextureRegion{Mip: uint32(mip), Layer: uint32(r.n(im.Layers))}
	reg.X, reg.Y, reg.Z = uint32(r.n(w)), uint32(r.n(h)), uint32(r.n(d))
	reg.Width, reg.Height, reg.Depth = uint32(1+r.n(w-int(reg.X))), uint32(1+r.n(h-int(reg.Y))), uint32(1+r.n(d-int(reg.Z)))
	return reg
}

// fzDesc builds a texture description that meets the rules on driver.TextureDesc, small enough to allocate every time.
func fzDesc(r *fzReader) driver.TextureDesc {
	d := driver.TextureDesc{Format: driver.Format(1 + r.n(driver.FormatCount-1)), Samples: 1}
	d.Dimension = driver.TextureDimension(r.n(4))
	d.Width, d.Height, d.Depth, d.Layers = uint32(1+r.n(9)), uint32(1+r.n(9)), 1, uint32(1+r.n(4))
	switch d.Dimension {
	case driver.Dimension1D:
		d.Height = 1
	case driver.DimensionCube:
		d.Height = d.Width
		d.Layers = 6 * uint32(1+r.n(2))
	case driver.Dimension3D:
		d.Depth, d.Layers = uint32(1+r.n(6)), 1
	}
	full := 1
	for m := max(d.Width, d.Height, d.Depth); m > 1; m >>= 1 {
		full++
	}
	d.Mips = uint32(1 + r.n(full))
	return d
}

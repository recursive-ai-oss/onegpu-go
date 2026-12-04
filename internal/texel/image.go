package texel

import (
	"errors"
	"sync"

	"recursiveai.org/go/onegpu/driver"
)

// MaxBytes bounds the memory one image may take; a larger texture is refused as out of memory.
const MaxBytes = 1 << 30

// Image is the storage of one texture: a byte slice per (mip level, layer) subresource laid out as the driver package
// documents (a 3-D texture has one layer that holds every slice of a level). A multisampled image keeps the samples of a
// level one after another, each a whole tightly packed plane.
type Image struct {
	Format  driver.Format
	Dim     driver.TextureDimension
	W, H, D int // level 0 size; D is 1 unless the texture is 3-D
	Mips    int
	Layers  int // array layers (1 for a 3-D texture)
	Samples int
	BPT     int

	subs [][]byte

	mu sync.Mutex // serializes atomic read-modify-write operations on texels
}

// ErrTooLarge is returned by [NewImage] when the image would take more than [MaxBytes].
var ErrTooLarge = errors.New("texel: image too large")

// LevelDims returns the size of level m of an image whose level 0 is w x h x d: halved per level, rounded down, at
// least one (Vulkan 1.3 12.? Image Mip Levels).
func LevelDims(w, h, d, m int) (int, int, int) {
	return max(1, w>>uint(m)), max(1, h>>uint(m)), max(1, d>>uint(m))
}

// NewImage allocates zeroed storage for desc, which the caller has validated.
func NewImage(desc driver.TextureDesc) (*Image, error) {
	im := &Image{Format: desc.Format, Dim: desc.Dimension, W: int(desc.Width), H: int(desc.Height), D: int(desc.Depth),
		Mips: int(desc.Mips), Layers: int(desc.Layers), Samples: int(desc.Samples), BPT: desc.Format.BytesPerTexel()}
	if im.Dim != driver.Dimension3D {
		im.D = 1
	} else {
		im.Layers = 1
	}
	var total uint64
	for m := 0; m < im.Mips; m++ {
		w, h, d := LevelDims(im.W, im.H, im.D, m)
		n := uint64(w) * uint64(h) * uint64(d) * uint64(im.BPT) * uint64(im.Samples)
		total += n * uint64(im.Layers)
		if total > MaxBytes {
			return nil, ErrTooLarge
		}
	}
	im.subs = make([][]byte, im.Mips*im.Layers)
	for m := 0; m < im.Mips; m++ {
		w, h, d := LevelDims(im.W, im.H, im.D, m)
		n := w * h * d * im.BPT * im.Samples
		for l := 0; l < im.Layers; l++ {
			im.subs[m*im.Layers+l] = make([]byte, n)
		}
	}
	return im, nil
}

// Bytes returns the number of bytes the image takes.
func (im *Image) Bytes() uint64 {
	var n uint64
	for _, s := range im.subs {
		n += uint64(len(s))
	}
	return n
}

// Level returns the size of mip level m.
func (im *Image) Level(m int) (w, h, d int) { return LevelDims(im.W, im.H, im.D, m) }

// at returns the bytes of the texel (x, y, z) of sample s.
func (im *Image) at(mip, layer, x, y, z, s int) []byte {
	w, h, d := im.Level(mip)
	off := (((s*d+z)*h+y)*w + x) * im.BPT
	return im.subs[mip*im.Layers+layer][off : off+im.BPT]
}

// Raw returns the bytes of the texel (x, y, z) of sample s, for callers that handle one aspect of a packed format (the
// stencil byte of Depth32FloatStencil8 is the fifth); the slice aliases the image.
func (im *Image) Raw(mip, layer, x, y, z, s int) []byte { return im.at(mip, layer, x, y, z, s) }

// Texel decodes the texel (x, y, z) of sample s; coordinates must lie inside the level.
func (im *Image) Texel(mip, layer, x, y, z, s int) Texel {
	return Decode(im.Format, im.at(mip, layer, x, y, z, s))
}

// Put encodes t into the texel (x, y, z) of sample s.
func (im *Image) Put(mip, layer, x, y, z, s int, t Texel) {
	Encode(im.Format, im.at(mip, layer, x, y, z, s), t)
}

// Atomic applies f to the 32-bit texel at (x, y, z) under the image's lock and returns the value it replaced.
func (im *Image) Atomic(mip, layer, x, y, z int, f func(old uint32) uint32) uint32 {
	b := im.at(mip, layer, x, y, z, 0)
	im.mu.Lock()
	old := le32(b)
	put32(b, f(old))
	im.mu.Unlock()
	return old
}

// WriteRegion copies tightly packed data (width*height*depth texels) into the region.
func (im *Image) WriteRegion(r driver.TextureRegion, data []byte) { im.copyRegion(r, data, 0, 0, true) }

// ReadRegion copies the region into dst, tightly packed.
func (im *Image) ReadRegion(r driver.TextureRegion, dst []byte) { im.copyRegion(r, dst, 0, 0, false) }

// WriteRegionStrided copies a buffer with the given row pitch and slice pitch (both in bytes, 0 for tight) into the
// region; src starts at the first texel row.
func (im *Image) WriteRegionStrided(r driver.TextureRegion, src []byte, bytesPerRow, rowsPerImage uint64) {
	im.copyRegion(r, src, bytesPerRow, rowsPerImage, true)
}

// ReadRegionStrided copies the region into dst with the given row pitch and slice pitch.
func (im *Image) ReadRegionStrided(r driver.TextureRegion, dst []byte, bytesPerRow, rowsPerImage uint64) {
	im.copyRegion(r, dst, bytesPerRow, rowsPerImage, false)
}

// StridedSize is the number of bytes from the first texel row to the end of the last row of a region copied with the
// given pitches (0 for tight).
func StridedSize(r driver.TextureRegion, bpt int, bytesPerRow, rowsPerImage uint64) uint64 {
	rb := uint64(r.Width) * uint64(bpt)
	if bytesPerRow == 0 {
		bytesPerRow = rb
	}
	if rowsPerImage == 0 {
		rowsPerImage = uint64(r.Height)
	}
	return (uint64(r.Depth)-1)*rowsPerImage*bytesPerRow + (uint64(r.Height)-1)*bytesPerRow + rb
}

func (im *Image) copyRegion(r driver.TextureRegion, buf []byte, bpr, rpi uint64, toImage bool) {
	rb := int(r.Width) * im.BPT
	if bpr == 0 {
		bpr = uint64(rb)
	}
	if rpi == 0 {
		rpi = uint64(r.Height)
	}
	w, h, _ := im.Level(int(r.Mip))
	sub := im.subs[int(r.Mip)*im.Layers+int(r.Layer)]
	for z := 0; z < int(r.Depth); z++ {
		for y := 0; y < int(r.Height); y++ {
			bo := uint64(z)*rpi*bpr + uint64(y)*bpr
			io := (((int(r.Z)+z)*h+int(r.Y)+y)*w + int(r.X)) * im.BPT
			if toImage {
				copy(sub[io:io+rb], buf[bo:bo+uint64(rb)])
			} else {
				copy(buf[bo:bo+uint64(rb)], sub[io:io+rb])
			}
		}
	}
}

// CopyRegion copies the box sr of src to the box dr of dst; both images have the same format and sample count, and the
// boxes have the same size. Rows are copied one at a time, so overlap inside one subresource goes row by row in
// increasing order, the order the root refuses overlapping regions in.
func CopyRegion(dst *Image, dr driver.TextureRegion, src *Image, sr driver.TextureRegion) {
	rb := int(sr.Width) * src.BPT
	sw, sh, sd := src.Level(int(sr.Mip))
	dw, dh, dd := dst.Level(int(dr.Mip))
	ss := src.subs[int(sr.Mip)*src.Layers+int(sr.Layer)]
	ds := dst.subs[int(dr.Mip)*dst.Layers+int(dr.Layer)]
	for s := 0; s < src.Samples; s++ {
		for z := 0; z < int(sr.Depth); z++ {
			for y := 0; y < int(sr.Height); y++ {
				so := (((s*sd+int(sr.Z)+z)*sh+int(sr.Y)+y)*sw + int(sr.X)) * src.BPT
				do := (((s*dd+int(dr.Z)+z)*dh+int(dr.Y)+y)*dw + int(dr.X)) * dst.BPT
				copy(ds[do:do+rb], ss[so:so+rb])
			}
		}
	}
}

// GenerateMips fills levels 1.. of every layer from level 0, each level from the one before it: every texel is the
// linear filter of the previous level at the texel's center with clamped edges (Vulkan 1.3 16.6; vkCmdBlitImage with a
// linear filter), computed in float64 and rounded when encoded.
func (im *Image) GenerateMips() {
	for l := 0; l < im.Layers; l++ {
		for m := 1; m < im.Mips; m++ {
			sw, sh, sd := im.Level(m - 1)
			dw, dh, dd := im.Level(m)
			for z := 0; z < dd; z++ {
				zt := axisTaps((float64(z)+0.5)/float64(dd), sd, true, driver.AddressClamp, 0)
				for y := 0; y < dh; y++ {
					yt := axisTaps((float64(y)+0.5)/float64(dh), sh, true, driver.AddressClamp, 0)
					for x := 0; x < dw; x++ {
						xt := axisTaps((float64(x)+0.5)/float64(dw), sw, true, driver.AddressClamp, 0)
						var acc [4]float64
						for _, tz := range zt.t[:zt.n] {
							for _, ty := range yt.t[:yt.n] {
								for _, tx := range xt.t[:xt.n] {
									wt := float64(float64(tz.w*ty.w) * tx.w)
									t := im.Texel(m-1, l, tx.i, ty.i, tz.i, 0)
									for c := 0; c < 4; c++ {
										acc[c] += float64(wt * t.F[c])
									}
								}
							}
						}
						im.Put(m, l, x, y, z, 0, Texel{F: acc})
					}
				}
			}
		}
	}
}

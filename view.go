package onegpu

import (
	"fmt"

	"recursiveai.org/go/onegpu/driver"
)

// ViewKind is how a view presents its texture to a shader.
type ViewKind = driver.ViewKind

// The view kinds. [ViewAuto] picks the kind from the texture and the view's layer count.
const (
	ViewAuto      = driver.ViewAuto
	View1D        = driver.View1D
	View2D        = driver.View2D
	View2DArray   = driver.View2DArray
	ViewCube      = driver.ViewCube
	ViewCubeArray = driver.ViewCubeArray
	View3D        = driver.View3D
)

// ViewDesc selects levels and layers of a texture and the kind of image a shader sees. The zero value is the whole
// texture with the automatic kind.
//
// MipCount and LayerCount of 0 mean every level or layer from the base on. [ViewAuto] resolves to [View3D] for a 3-D
// texture, [View1D] for a 1-D one, otherwise [View2D] for one layer, [ViewCube] for the six layers of a cube texture,
// [ViewCubeArray] for more of them and [View2DArray] for several layers of a 2-D texture. A view of a 3-D texture
// always has layer 0 and one layer.
//
// Allowed: a 2-D texture as [View2D] (one layer) or [View2DArray]; a cube texture also as [ViewCube] (six layers) and
// [ViewCubeArray] (a multiple of six), and its single layers as [View2D]; a 3-D texture as [View3D]; a 1-D texture as
// [View1D]; a multisampled texture as [View2D]. The ranges must lie inside the texture. A cube view of a texture is
// not seamless: filtering clamps at the edge of each face.
type ViewDesc struct {
	Kind                  ViewKind
	BaseMip, MipCount     uint32
	BaseLayer, LayerCount uint32
}

// MipView returns a view of the single level mip with the automatic kind.
func MipView(mip uint32) ViewDesc { return ViewDesc{BaseMip: mip, MipCount: 1} }

// LayerView returns a 2-D view of the single layer.
func LayerView(layer uint32) ViewDesc { return ViewDesc{Kind: View2D, BaseLayer: layer, LayerCount: 1} }

// resolveView returns the view with every default filled in, or the reason it does not fit the texture.
func (t *Texture) resolveView(op string, v ViewDesc) (driver.TextureView, error) {
	bad := func(msg string) (driver.TextureView, error) {
		return driver.TextureView{}, &ShapeError{Op: op, Arg: "view", Msg: msg}
	}
	d := t.desc
	if v.Kind > View3D {
		return bad("is not a view kind")
	}
	if v.BaseMip >= d.Mips {
		return bad(fmt.Sprintf("base level %d does not exist; the texture has %d", v.BaseMip, d.Mips))
	}
	mc := v.MipCount
	if mc == 0 {
		mc = d.Mips - v.BaseMip
	}
	if uint64(v.BaseMip)+uint64(mc) > uint64(d.Mips) {
		return bad(fmt.Sprintf("levels %d..%d are outside the texture's %d", v.BaseMip, uint64(v.BaseMip)+uint64(mc)-1, d.Mips))
	}
	layers := d.Layers
	if d.Dimension == Dimension3D {
		layers = 1
	}
	if v.BaseLayer >= layers {
		return bad(fmt.Sprintf("base layer %d does not exist; the texture has %d", v.BaseLayer, layers))
	}
	lc := v.LayerCount
	if lc == 0 {
		lc = layers - v.BaseLayer
		if d.Dimension == Dimension3D {
			lc = 1
		}
	}
	if uint64(v.BaseLayer)+uint64(lc) > uint64(layers) {
		return bad(fmt.Sprintf("layers %d..%d are outside the texture's %d", v.BaseLayer, uint64(v.BaseLayer)+uint64(lc)-1, layers))
	}
	kind := v.Kind
	if kind == ViewAuto {
		switch {
		case d.Dimension == Dimension3D:
			kind = View3D
		case d.Dimension == Dimension1D:
			kind = View1D
		case lc == 1:
			kind = View2D
		case d.Dimension == DimensionCube && lc == 6:
			kind = ViewCube
		case d.Dimension == DimensionCube && lc%6 == 0:
			kind = ViewCubeArray
		default:
			kind = View2DArray
		}
	}
	okKind := false
	switch d.Dimension {
	case Dimension2D:
		okKind = (kind == View2D && lc == 1) || kind == View2DArray
	case DimensionCube:
		okKind = (kind == View2D && lc == 1) || kind == View2DArray || (kind == ViewCube && lc == 6) || (kind == ViewCubeArray && lc%6 == 0)
	case Dimension3D:
		okKind = kind == View3D
	case Dimension1D:
		okKind = kind == View1D && lc == 1
	}
	if !okKind {
		return bad(fmt.Sprintf("a %s view of %d layers does not fit a %s texture", kind, lc, d.Dimension))
	}
	if d.SampleCount > 1 && mc != 1 {
		return bad("a multisampled texture has one level")
	}
	return driver.TextureView{Texture: t.be, Kind: kind, BaseMip: v.BaseMip, MipCount: mc, BaseLayer: v.BaseLayer, LayerCount: lc}, nil
}

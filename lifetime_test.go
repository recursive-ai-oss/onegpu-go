package onegpu_test

import (
	"context"
	"encoding/binary"
	"errors"
	"math"
	"os"
	"strings"
	"testing"

	"recursiveai.org/go/oneshader"

	"recursiveai.org/go/onegpu"
)

// lcEach runs fn on every backend of this program that the machine can open, with the validation layer on when
// ONEGPU_VALIDATION=1 and any validation message a failure. ONEGPU_TEST_ADAPTER picks the adapter by name or kind.
func lcEach(t *testing.T, fn func(t *testing.T, d *onegpu.Device)) {
	for _, b := range []onegpu.Backend{onegpu.BackendCPU, onegpu.BackendVulkan, onegpu.BackendMetal, onegpu.BackendD3D12, onegpu.BackendWebGPU} {
		t.Run(string(b), func(t *testing.T) {
			opts := []onegpu.Option{onegpu.WithBackend(b), onegpu.WithValidation(os.Getenv("ONEGPU_VALIDATION") == "1")}
			if a := os.Getenv("ONEGPU_TEST_ADAPTER"); a != "" && b != onegpu.BackendCPU {
				opts = append(opts, tAdapter(a))
			}
			d, err := onegpu.Open(context.Background(), opts...)
			if err != nil {
				t.Skipf("no %s device: %v", b, err)
			}
			t.Cleanup(func() {
				_ = d.Close()
				if msgs := d.TakeValidationMessages(); len(msgs) > 0 {
					t.Errorf("validation messages:\n%s", strings.Join(msgs, "\n"))
				}
			})
			fn(t, d)
		})
	}
}

func lcPush(words ...uint32) []byte {
	var b []byte
	for _, w := range words {
		b = binary.LittleEndian.AppendUint32(b, w)
	}
	return b
}

// lcCompute is everything a compute dispatch uses, made one object at a time so a test can close any of them.
type lcCompute struct {
	in, out, indirect *onegpu.Buffer
	module            *onegpu.ShaderModule
	layout            *onegpu.PipelineLayout
	pipeline          *onegpu.ComputePipeline
	group             *onegpu.BindGroup
	set               *onegpu.TimestampSet
}

func lcNewCompute(t *testing.T, d *onegpu.Device) *lcCompute {
	t.Helper()
	sh := cmpShader(t, cmpAddSrc, "main")
	c := &lcCompute{in: cmpWords(t, d, 1, 2, 3, 4), out: cmpWords(t, d, 0, 0, 0, 0), indirect: cmpWords(t, d, 1, 1, 1)}
	ld, err := onegpu.LayoutOf([]onegpu.Shader{sh}, onegpu.LayoutOptions{})
	must(t, err)
	c.layout, err = d.NewPipelineLayout(ld)
	must(t, err)
	c.module, err = d.NewShaderModule(sh)
	must(t, err)
	c.pipeline, err = d.NewComputePipeline(onegpu.ComputePipelineDesc{Layout: c.layout, Shader: c.module})
	must(t, err)
	c.group, err = d.NewBindGroup(c.layout, 0, onegpu.BufferEntry(0, c.in), onegpu.BufferEntry(1, c.out))
	must(t, err)
	if d.Capabilities().Timestamps {
		c.set, err = d.NewTimestampSet(2)
		must(t, err)
	}
	return c
}

func (c *lcCompute) closeAll() {
	for _, o := range []interface{ Close() error }{c.group, c.pipeline, c.module, c.layout, c.in, c.out, c.indirect} {
		_ = o.Close()
	}
	if c.set != nil {
		_ = c.set.Close()
	}
}

// Every object a compute dispatch uses can be closed right after Submit returns, before the device has finished:
// the submitted work completes and the validation layer sees nothing in use being destroyed.
func TestLifetimeCloseAfterSubmitCompute(t *testing.T) {
	classes := map[string]func(c *lcCompute) interface{ Close() error }{
		"input buffer":     func(c *lcCompute) interface{ Close() error } { return c.in },
		"output buffer":    func(c *lcCompute) interface{ Close() error } { return c.out },
		"indirect buffer":  func(c *lcCompute) interface{ Close() error } { return c.indirect },
		"shader module":    func(c *lcCompute) interface{ Close() error } { return c.module },
		"pipeline layout":  func(c *lcCompute) interface{ Close() error } { return c.layout },
		"compute pipeline": func(c *lcCompute) interface{ Close() error } { return c.pipeline },
		"bind group":       func(c *lcCompute) interface{ Close() error } { return c.group },
		"timestamp set": func(c *lcCompute) interface{ Close() error } {
			if c.set == nil {
				return nil
			}
			return c.set
		},
	}
	lcEach(t, func(t *testing.T, d *onegpu.Device) {
		for name, pick := range classes {
			t.Run(name, func(t *testing.T) {
				ctx := context.Background()
				c := lcNewCompute(t, d)
				defer c.closeAll()
				if pick(c) == nil {
					t.Skip("the device has no timestamps")
				}
				enc, err := d.NewEncoder()
				must(t, err)
				desc := onegpu.ComputePassDesc{}
				if c.set != nil {
					desc.Timestamps = &onegpu.PassTimestamps{Set: c.set, Begin: 0, End: 1}
				}
				p, err := enc.BeginComputePass(desc)
				must(t, err)
				must(t, p.SetPipeline(c.pipeline))
				must(t, p.SetBindGroup(0, c.group))
				must(t, p.SetPushConstants(0, lcPush(4, 10)))
				must(t, p.DispatchIndirect(c.indirect, 0))
				must(t, p.End())
				must(t, d.Submit(ctx, enc))
				// The read is submitted work too: it keeps the output alive until it is done.
				got := make([]byte, 16)
				pend, err := d.ReadBufferAsync(c.out, 0, got)
				must(t, err)
				if err := pick(c).Close(); err != nil {
					t.Fatalf("Close: %v", err)
				}
				must(t, d.WaitIdle(ctx))
				must(t, pend.Wait(ctx))
				for i, w := range []uint32{11, 12, 13, 14} {
					if v := binary.LittleEndian.Uint32(got[4*i:]); v != w {
						t.Fatalf("word %d = %d, want %d", i, v, w)
					}
				}
				// Closing again, or after everything else, is fine.
				must(t, pick(c).Close())
			})
		}
	})
}

// The kernel shorthand: closing the kernel and its bind group right after Submit leaves the dispatch intact.
func TestLifetimeCloseAfterSubmitKernel(t *testing.T) {
	lcEach(t, func(t *testing.T, d *onegpu.Device) {
		ctx := context.Background()
		in, out := cmpWords(t, d, 1, 2, 3, 4), cmpWords(t, d, 0, 0, 0, 0)
		defer in.Close()
		defer out.Close()
		k, err := d.NewKernel(cmpShader(t, cmpAddSrc, "main"))
		must(t, err)
		g, err := k.NewBindGroup(0, onegpu.BufferEntry(0, in), onegpu.BufferEntry(1, out))
		must(t, err)
		enc, err := d.NewEncoder()
		must(t, err)
		must(t, enc.DispatchPush(k, k.GroupsFor(4, 1, 1), lcPush(4, 100), g))
		must(t, d.Submit(ctx, enc))
		got := make([]byte, 16)
		pend, err := d.ReadBufferAsync(out, 0, got)
		must(t, err)
		must(t, k.Close())
		must(t, g.Close())
		must(t, d.WaitIdle(ctx))
		must(t, pend.Wait(ctx))
		if v := binary.LittleEndian.Uint32(got[12:]); v != 104 {
			t.Fatalf("last word %d, want 104", v)
		}
	})
}

const lcSampleSrc = `
[[vk::binding(0, 0)]] Texture2D<float4> Tex;
[[vk::binding(1, 0)]] SamplerState Smp;
[[vk::binding(2, 0)]] RWStructuredBuffer<float4> Out;
[numthreads(1, 1, 1)]
void main() { Out[0] = Tex.SampleLevel(Smp, float2(0.5, 0.5), 0); }
`

// A texture and a sampler a bind group refers to can be closed right after Submit, and so can the group.
func TestLifetimeCloseAfterSubmitTextureSampler(t *testing.T) {
	for _, name := range []string{"texture", "sampler", "bind group"} {
		t.Run(name, func(t *testing.T) {
			lcEach(t, func(t *testing.T, d *onegpu.Device) {
				ctx := context.Background()
				tex, err := d.NewTexture(onegpu.Texture2D(1, 1, onegpu.FormatRgba8Unorm, onegpu.TextureSampled|onegpu.TextureCopyDst))
				must(t, err)
				defer tex.Close()
				must(t, d.WriteTexture(ctx, tex, tex.Level(0, 0), []byte{64, 128, 192, 255}))
				smp, err := d.NewSampler(onegpu.SamplerDesc{})
				must(t, err)
				defer smp.Close()
				out, err := d.NewBuffer(onegpu.BufferDesc{Size: 16, Usage: onegpu.DefaultComputeUsage})
				must(t, err)
				defer out.Close()
				k, err := d.NewKernel(cmpShader(t, lcSampleSrc, "main"))
				must(t, err)
				defer k.Close()
				g, err := k.NewBindGroup(0, onegpu.TextureEntry(0, tex), onegpu.SamplerEntry(1, smp), onegpu.BufferEntry(2, out))
				must(t, err)
				defer g.Close()
				enc, err := d.NewEncoder()
				must(t, err)
				must(t, enc.Dispatch(k, [3]uint32{1, 1, 1}, g))
				must(t, d.Submit(ctx, enc))
				got := make([]byte, 16)
				pend, err := d.ReadBufferAsync(out, 0, got)
				must(t, err)
				switch name {
				case "texture":
					must(t, tex.Close())
				case "sampler":
					must(t, smp.Close())
				default:
					must(t, g.Close())
				}
				must(t, d.WaitIdle(ctx))
				must(t, pend.Wait(ctx))
				for i, want := range []float64{64, 128, 192, 255} {
					v := float64(math.Float32frombits(binary.LittleEndian.Uint32(got[4*i:])))
					if math.Abs(v-want/255) > 1e-6 {
						t.Fatalf("channel %d = %v, want %v", i, v, want/255)
					}
				}
			})
		})
	}
}

// lcColorSrc passes vertex colors through; unlike rdColorSrc it writes no point size, which Metal refuses in a
// triangle pipeline.
const lcColorSrc = `
struct VSIn { [[vk::location(0)]] float3 pos : POSITION; [[vk::location(1)]] float4 color : COLOR0; };
struct VSOut { float4 pos : SV_Position; [[vk::location(0)]] float4 color : COLOR0; };
VSOut vs(VSIn i) { VSOut o; o.pos = float4(i.pos, 1.0); o.color = i.color; return o; }
float4 ps([[vk::location(0)]] float4 color : COLOR0) : SV_Target { return color; }
`

// A graphics pipeline (with the layout and modules it made for itself), a vertex buffer and a render target can be
// closed right after Submit; the pending read of the target still gets the picture.
func TestLifetimeCloseAfterSubmitRender(t *testing.T) {
	for _, name := range []string{"pipeline", "vertex buffer", "render target"} {
		t.Run(name, func(t *testing.T) {
			lcEach(t, func(t *testing.T, d *onegpu.Device) {
				ctx := context.Background()
				vs, ps := rdShader(t, lcColorSrc, "vs", oneshader.StageVertex), rdShader(t, lcColorSrc, "ps", oneshader.StagePixel)
				pl, err := d.NewRenderPipeline(vs, ps, []onegpu.ColorTarget{{Format: onegpu.FormatRgba8Unorm}})
				must(t, err)
				defer pl.Close()
				verts := []float32{-1, -1, 0, 1, 0, 0, 1, -1, 1, 0, 1, 0, 0, 1, 1, -1, 0, 1, 0, 0, 1}
				vb, err := onegpu.NewTypedBufferFrom(ctx, d, verts, onegpu.WithBufferUsage(onegpu.BufferVertex|onegpu.BufferCopyDst))
				must(t, err)
				defer vb.Close()
				target, err := d.NewTexture(onegpu.Texture2D(4, 4, onegpu.FormatRgba8Unorm, onegpu.TextureRenderTarget|onegpu.TextureCopySrc))
				must(t, err)
				defer target.Close()
				enc, err := d.NewEncoder()
				must(t, err)
				pass, err := enc.BeginRenderPass(onegpu.RenderPassDesc{Colors: []onegpu.ColorAttachment{{Texture: target, Load: onegpu.LoadClear, Clear: [4]float64{0, 0, 0, 1}}}})
				must(t, err)
				must(t, pass.SetPipeline(pl))
				must(t, pass.SetVertexBuffer(0, vb.Buffer, 0, 0))
				must(t, pass.Draw(3, 1, 0, 0))
				must(t, pass.End())
				must(t, d.Submit(ctx, enc))
				px := make([]byte, target.LevelBytes(0))
				pend, err := d.ReadTextureAsync(target, target.Level(0, 0), px)
				must(t, err)
				switch name {
				case "pipeline":
					must(t, pl.Close())
				case "vertex buffer":
					must(t, vb.Close())
				default:
					must(t, target.Close())
				}
				must(t, d.WaitIdle(ctx))
				must(t, pend.Wait(ctx))
				at := func(x, y int) [4]byte { o := (y*4 + x) * 4; return [4]byte{px[o], px[o+1], px[o+2], px[o+3]} }
				if at(0, 3) != [4]byte{255, 0, 0, 255} || at(3, 0) != [4]byte{0, 0, 0, 255} {
					t.Fatalf("picture: bottom-left %v, top-right %v", at(0, 3), at(3, 0))
				}
			})
		})
	}
}

// Closing an object an unsubmitted encoder records makes Submit fail, loudly and typed, and the encoder stays
// unsubmitted.
func TestLifetimeCloseBeforeSubmitIsMisuse(t *testing.T) {
	d := openCPU(t)
	c := lcNewCompute(t, d)
	defer c.closeAll()
	enc, _ := d.NewEncoder()
	p, err := enc.BeginComputePass(onegpu.ComputePassDesc{})
	must(t, err)
	must(t, p.SetPipeline(c.pipeline))
	must(t, p.SetBindGroup(0, c.group))
	must(t, p.SetPushConstants(0, lcPush(4, 1)))
	must(t, p.Dispatch(1, 1, 1))
	must(t, p.End())
	must(t, c.group.Close())
	err = d.Submit(context.Background(), enc)
	if !errors.Is(err, onegpu.ErrMisuse) || enc.Submitted() {
		t.Fatalf("Submit after closing a recorded bind group: %v (submitted %v)", err, enc.Submitted())
	}
}

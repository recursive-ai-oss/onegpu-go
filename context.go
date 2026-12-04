package onegpu

import "context"

// The Context twins below follow the standard library's pattern (as in database/sql's ExecContext): the call without a
// context behaves as before, and the twin returns ctx.Err() at once when ctx is already done.
//
// A write or a submission can wait for the GPU when the device's staging memory is full, and that wait is bounded
// by the device's no-progress limit ([Device.LostTimeout]), not by ctx: a context that ends while the call is inside
// that wait is noticed when the call returns. [Device.ReadBuffer], [Device.ReadTexture], [Device.WaitIdle] and
// [Pending.Wait] already take a context and stop waiting as soon as it ends.

// WriteBufferContext is [Device.WriteBuffer] that returns ctx.Err() without writing when ctx is already done.
func (d *Device) WriteBufferContext(ctx context.Context, b *Buffer, offset uint64, data []byte) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.WriteBuffer(b, offset, data)
}

// WriteTextureContext is [Device.WriteTexture] that returns ctx.Err() without writing when ctx is already done.
func (d *Device) WriteTextureContext(ctx context.Context, t *Texture, r TextureRegion, data []byte) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.WriteTexture(t, r, data)
}

// SubmitContext is [Device.Submit] that returns ctx.Err() without submitting when ctx is already done. The encoder
// stays unsubmitted in that case and can be submitted later.
func (d *Device) SubmitContext(ctx context.Context, e *Encoder) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.Submit(e)
}

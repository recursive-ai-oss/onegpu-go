package onegpu

import "context"

// The Context twins below follow the standard library's pattern (as in database/sql's ExecContext): the call without a
// context behaves as before, and the twin returns ctx.Err() at once when ctx is already done.
//
// Where a backend can wait inside a write (the Vulkan backend waits for staging memory when its budget is full), ctx
// ends the wait: the call returns ctx.Err(), part of the range may have been written, and the device stays usable;
// nothing the GPU may still use is released. Where no backend call waits (every call here on the CPU, Metal, D3D12 and
// WebGPU backends, and [Device.Submit] everywhere) the twin differs from the plain call only in refusing a ctx that is
// already done. [Device.ReadBuffer], [Device.ReadTexture], [Device.WaitIdle] and [Pending.Wait] stop waiting as soon
// as ctx ends.

// WriteBufferContext is [Device.WriteBuffer] that returns ctx.Err() when ctx is done before or during the write.
func (d *Device) WriteBufferContext(ctx context.Context, b *Buffer, offset uint64, data []byte) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.writeBuffer(ctx, "Device.WriteBufferContext", b, offset, data)
}

// WriteTextureContext is [Device.WriteTexture] that returns ctx.Err() when ctx is done before or during the write.
func (d *Device) WriteTextureContext(ctx context.Context, t *Texture, r TextureRegion, data []byte) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.writeTexture(ctx, "Device.WriteTextureContext", t, r, data)
}

// SubmitContext is [Device.Submit] that returns ctx.Err() without submitting when ctx is already done. The encoder
// stays unsubmitted in that case and can be submitted later.
func (d *Device) SubmitContext(ctx context.Context, e *Encoder) error {
	if err := ctx.Err(); err != nil {
		return err
	}
	return d.Submit(e)
}

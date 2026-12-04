// OneShader: Metal Shading Language 2.4 or newer
#include <metal_stdlib>
using namespace metal;

struct XS_buffer_mem {
    uint data[1];
};

#ifdef ONESHADER_CHECK_LAYOUT
static_assert(__builtin_offsetof(XS_buffer_mem, data) == 0, "XS_buffer_mem.data offset");
#endif

kernel void IxReset(
    device XS_buffer_mem& XS [[buffer(0)]])
{
    XS.data[0u] = 4294967295u;
    XS.data[1u] = 0u;
    return;
}


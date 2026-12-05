#include "common.hlsli"

// Parameters shared by the small-product float32 kernels (split-k and few rows). The layout is the tile kernel's, so the
// host writes one push-constant block for all of them; the last two words say how the kernel cuts the product.
struct GemmParams {
    uint ty; uint m; uint n; uint k;
    uint batch; uint flags; float alpha; float beta;
    uint lda; uint ldb; uint ldc; uint oa;
    uint ob; uint oc; uint sa; uint sb;
    uint sc; uint hasBias; uint biasOff; uint biasRow;
    uint act; float p0; float p1; uint gridX;
    uint tilesM; uint tilesN; uint split; uint range;
};
[[vk::push_constant]] GemmParams gp;

// Stores element (gm, gn) of C: alpha * acc + beta * C, then the optional bias and activation, each step rounded to
// float32 (precise) exactly as the tile kernel does, so the fused result equals the chain of separate kernels.
void StoreC(RWByteAddressBuffer cb, RWByteAddressBuffer bias, float acc, uint ci, uint gm, uint gn) {
    precise float v = gp.alpha * acc;
    if (gp.beta != 0.0f) {
        precise float cv = gp.beta * asfloat(cb.Load(ci * 4));
        v = v + cv;
    }
    if (gp.hasBias != 0) {
        precise float bv = asfloat(bias.Load((gp.biasOff + (gp.biasRow != 0 ? gm : gn)) * 4));
        v = v + bv;
    }
    if (gp.act != U_NONE) v = ApplyUnary(gp.act, v, gp.p0, gp.p1);
    cb.Store(ci * 4, asuint(v));
}

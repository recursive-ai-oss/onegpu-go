#include "common.hlsli"
#define ET bfloat16_t
#define FROMBITS(b) ((ET)asfloat((b) << 16))
#include "cvk_gemm128_body.hlsli"

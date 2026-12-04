#include "common.hlsli"
#define ET bfloat16_t
#define FROMBITS(b) ((ET)asfloat((b) << 16))
#include "coop_gemm_body.hlsli"

[shader("compute")][numthreads(128, 1, 1)]
void GemmCoopBF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { GemmCoopMain(gid, tid.x); }

#include "common.hlsli"
#define ET float16_t
#define FROMBITS(b) ((ET)f16tof32(b))
#include "coop_gemm_body.hlsli"

[shader("compute")][numthreads(128, 1, 1)]
void GemmCoopF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { GemmCoopMain(gid, tid.x); }

#include "common.hlsli"
#define ET float16_t
#include "coop_gemm_body.hlsli"

[shader("compute")][numthreads(128, 1, 1)]
void GemmCoopF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { GemmCoopMain(gid, tid.x); }

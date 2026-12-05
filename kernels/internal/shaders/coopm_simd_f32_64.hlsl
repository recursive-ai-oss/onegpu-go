#include "common.hlsli"
#define ET float
#define FROMBITS(b) asfloat(b)
#define TYC T_F32
#define TYC_HALF 0
#define PD 64
#include "coopm_simd_body.hlsli"

[shader("compute")][numthreads(THREADS, 1, 1)]
void AttnSimdF32(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { AttnSimd(gid, tid.x); }

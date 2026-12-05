#include "common.hlsli"
#define ET float16_t
#define FROMBITS(b) ((ET)f16tof32(b))
#define TYC T_F16
#define TYC_HALF 1
#define PD 32
#include "coopm_simd_body.hlsli"

[shader("compute")][numthreads(THREADS, 1, 1)]
void AttnSimdF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { AttnSimd(gid, tid.x); }

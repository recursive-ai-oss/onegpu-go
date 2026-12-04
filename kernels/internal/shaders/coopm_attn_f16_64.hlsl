#include "common.hlsli"
#define ET float16_t
#define FROMBITS(b) ((ET)f16tof32(b))
#define TYC T_F16
#define NSG 2
#define TK 16
#define PD 64
#include "coop_attn_body.hlsli"

[shader("compute")][numthreads(64, 1, 1)]
void AttnCoopF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { AttnCoop(gid, tid.x); }

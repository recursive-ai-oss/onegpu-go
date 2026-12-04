#include "common.hlsli"
#define ET bfloat16_t
#define FROMBITS(b) ((ET)asfloat((b) << 16))
#define TYC T_BF16
#define NSG 1
#define TK 16
#define PD 128
#include "coop_attn_body.hlsli"

[shader("compute")][numthreads(32, 1, 1)]
void AttnCoopBF16(uint3 gid : SV_GroupID, uint3 tid : SV_GroupThreadID) { AttnCoop(gid, tid.x); }

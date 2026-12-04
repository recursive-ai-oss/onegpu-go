#include "common.hlsli"

// Recurrent layers (ONNX RNN, GRU, LSTM). The input projection is a Gemm; these passes run the recurrence.
// State buffer (float32), in units of dirs * batch * hidden: 0 the initial hidden state, 1 the cell state, 2 the GRU
// update gate, 3 the GRU reset gate times the previous state, 4 spare, then one unit per step holding that step's hidden
// state of every row (a row whose sequence has ended copies its state through).

float RcAct(uint kind, float a, float b, float x) {
    if (kind == 0) return 1.0f / (1.0f + exp(-x));
    if (kind == 1) return TanhF(x);
    if (kind == 2) return IsNaNBits(asuint(x)) ? x : max(x, 0.0f);
    if (kind == 3) { precise float t = a * x; return t + b; }
    if (kind == 4) { precise float t = a * x; return x < 0.0f ? t : x; }
    if (kind == 5) return x > a ? x : 0.0f;
    if (kind == 6) { precise float t = b * x; return a * TanhF(t); }
    if (kind == 7) { precise float t = a * x; return min(1.0f, max(0.0f, t + b)); }
    if (kind == 8) return x >= 0.0f ? x : a * (exp(x) - 1.0f);
    if (kind == 9) return x / (1.0f + abs(x));
    return max(x, 0.0f) + log(1.0f + exp(-abs(x)));
}

float RcClip(float x, float c) {
    if (c > 0.0f && !IsNaNBits(asuint(x))) return min(max(x, -c), c);
    return x;
}

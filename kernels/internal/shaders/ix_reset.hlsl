// Clears an index status: no invalid position, no operation.
[[vk::binding(0, 0)]] RWByteAddressBuffer XS;

[shader("compute")][numthreads(1, 1, 1)]
void IxReset() {
    XS.Store(0, 0xFFFFFFFFu);
    XS.Store(4, 0);
}

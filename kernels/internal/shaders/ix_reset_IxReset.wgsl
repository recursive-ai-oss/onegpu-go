@group(0) @binding(0) var<storage, read_write> XS: array<u32>;

@compute @workgroup_size(1, 1, 1)
fn IxReset() {
  XS[0] = 4294967295u;
  XS[1] = 0u;
  return;
}

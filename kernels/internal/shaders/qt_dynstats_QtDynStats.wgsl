@group(0) @binding(4) var<uniform> ds: array<vec4<u32>, 1>;
@group(0) @binding(0) var<storage, read_write> SX: array<u32>;
@group(0) @binding(2) var<storage, read_write> SS: array<u32>;
@group(0) @binding(3) var<storage, read_write> SZ: array<u32>;
var<workgroup> smin: array<f32, 256>;
var<workgroup> smax: array<f32, 256>;

@compute @workgroup_size(256, 1, 1)
fn QtDynStats(@builtin(local_invocation_id) a_QtDynStats_tid: vec3<u32>) {
  var p1: f32;
  var p2: f32;
  var p3: u32;
  var p4: u32;
  var p5: f32;
  var p6: f32;
  var p7: bool;
  var p8: f32;
  var p9: f32;
  let v9 = a_QtDynStats_tid;
  loop {
    let v10 = v9[0];
    p1 = 0.0f;
    p2 = 0.0f;
    p3 = v10;
    loop {
      let v11 = ds[0][0];
      let v12 = (p3 < v11);
      if !(v12) {
        break;
      }
      let v13 = ds[0][1];
      let v14 = v13 + p3;
      let v15 = v14 * 4u;
      let v16 = v15 >> 2u;
      let v17 = SX[(v16 * 4u) >> 2u];
      let v18 = bitcast<f32>(v17);
      let v19 = v17 & 2139095040u;
      let v20 = (v19 == 2139095040u);
      if v20 {
        let v21 = v17 & 8388607u;
        let v22 = (v21 != 0u);
        p7 = v22;
      } else {
        p7 = v20;
      }
      let v23 = !p7;
      if v23 {
        let v24 = min(p1, v18);
        let v25 = max(p2, v18);
        p8 = v24;
        p9 = v25;
      } else {
        p8 = p1;
        p9 = p2;
      }
      continuing {
        let v26 = p3 + 256u;
        p1 = p8;
        p2 = p9;
        p3 = v26;
      }
    }
    smin[v10] = p1;
    smax[v10] = p2;
    workgroupBarrier();
    p4 = 128u;
    loop {
      let v27 = (p4 > 0u);
      if !(v27) {
        break;
      }
      let v28 = (v10 < p4);
      if v28 {
        let v29 = smin[v10];
        let v30 = v10 + p4;
        let v31 = smin[v30];
        let v32 = min(v29, v31);
        smin[v10] = v32;
        let v33 = smax[v10];
        let v34 = smax[v30];
        let v35 = max(v33, v34);
        smax[v10] = v35;
      }
      workgroupBarrier();
      continuing {
        let v36 = p4 >> 1u;
        p4 = v36;
      }
    }
    let v37 = (v10 != 0u);
    if v37 {
      break;
    }
    let v38 = smin[0];
    let v39 = smax[0];
    let v40 = v39 - v38;
    let v41 = v40 / 255.0f;
    let v42 = (v41 == 0.0f);
    if v42 {
      p5 = 1.0f;
      p6 = 0.0f;
    } else {
      let v43 = v38 / v41;
      let v44 = -v43;
      let v45 = round(v44);
      let v46 = max(v45, 0.0f);
      let v47 = min(v46, 255.0f);
      p5 = v41;
      p6 = v47;
    }
    let v48 = ds[0][2];
    let v49 = v48 * 4u;
    let v50 = v49 >> 2u;
    let v51 = bitcast<u32>(p5);
    SS[(v50 * 4u) >> 2u] = v51;
    let v52 = ds[0][3];
    let v53 = v52 / 4u;
    let v54 = v53 * 4u;
    let v55 = v52 & 3u;
    let v56 = v54 >> 2u;
    let v57 = SZ[(v56 * 4u) >> 2u];
    let v58 = u32(p6);
    let v59 = v55 * 8u;
    let v60 = v59 & 31u;
    let v61 = 255u << v60;
    let v62 = ~v61;
    let v63 = v57 & v62;
    let v64 = v58 << v60;
    let v65 = v64 & v61;
    let v66 = v63 | v65;
    SZ[(v56 * 4u) >> 2u] = v66;
    break;
  }
  return;
}

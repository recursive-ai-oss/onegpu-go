@group(0) @binding(4) var<uniform> da: array<vec4<u32>, 2>;
@group(0) @binding(0) var<storage, read_write> AX: array<u32>;
@group(0) @binding(1) var<storage, read_write> AO: array<u32>;
@group(0) @binding(2) var<storage, read_write> AS: array<u32>;
@group(0) @binding(3) var<storage, read_write> AZ: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn QtDynApply(@builtin(workgroup_id) a_QtDynApply_gid: vec3<u32>, @builtin(local_invocation_id) a_QtDynApply_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: bool;
  var p5: u32;
  var p6: u32;
  var v37: u32;
  var v76: u32;
  let v6 = a_QtDynApply_gid;
  let v7 = a_QtDynApply_tid;
  loop {
    let v8 = da[0][1];
    let v9 = v6[1];
    let v10 = v9 * v8;
    let v11 = v6[0];
    let v12 = v10 + v11;
    let v13 = v12 * 256u;
    let v14 = v7[0];
    let v15 = v13 + v14;
    let v16 = da[0][3];
    let v17 = v16 / 4u;
    let v18 = v15 + v17;
    let v19 = v18 * 4u;
    let v20 = da[0][0];
    let v21 = v16 + v20;
    let v22 = (v19 >= v21);
    if v22 {
      break;
    }
    let v23 = da[1][0];
    let v24 = v23 * 4u;
    let v25 = v24 >> 2u;
    let v26 = AS[(v25 * 4u) >> 2u];
    let v27 = bitcast<f32>(v26);
    let v28 = da[1][1];
    loop {
      let v29 = v28 >> 2u;
      let v30 = v29 * 4u;
      let v31 = v30 >> 2u;
      let v32 = AZ[(v31 * 4u) >> 2u];
      let v33 = v28 & 3u;
      let v34 = v33 * 8u;
      let v35 = v34 & 31u;
      let v36 = v32 >> v35;
      v37 = v36 & 255u;
      break;
    }
    let v38 = f32(v37);
    let v39 = v19 >> 2u;
    let v40 = AO[(v39 * 4u) >> 2u];
    p1 = v40;
    p2 = 0u;
    loop {
      let v41 = (p2 < 4u);
      if !(v41) {
        break;
      }
      let v42 = v19 + p2;
      let v43 = i32(v42);
      let v44 = i32(v16);
      let v45 = v43 - v44;
      let v46 = (v45 < 0i);
      if v46 {
        p3 = v46;
      } else {
        let v47 = i32(v20);
        let v48 = (v45 >= v47);
        p3 = v48;
      }
      if p3 {
        p6 = p1;
        continue;
      }
      let v49 = da[0][2];
      let v50 = u32(v45);
      let v51 = v49 + v50;
      let v52 = v51 * 4u;
      let v53 = v52 >> 2u;
      let v54 = AX[(v53 * 4u) >> 2u];
      let v55 = bitcast<f32>(v54);
      let v56 = v55 / v27;
      let v57 = round(v56);
      let v58 = v57 + v38;
      let v59 = bitcast<u32>(v58);
      let v60 = v59 & 2139095040u;
      let v61 = (v60 == 2139095040u);
      if v61 {
        let v62 = v59 & 8388607u;
        let v63 = (v62 != 0u);
        p4 = v63;
      } else {
        p4 = v61;
      }
      let v64 = !p4;
      if v64 {
        let v65 = max(v58, 0.0f);
        let v66 = min(v65, 255.0f);
        let v67 = u32(v66);
        p5 = v67;
      } else {
        p5 = 0u;
      }
      let v68 = p2 * 8u;
      let v69 = v68 & 31u;
      let v70 = 255u << v69;
      let v71 = ~v70;
      let v72 = p1 & v71;
      let v73 = p5 << v69;
      let v74 = v73 & v70;
      let v75 = v72 | v74;
      p6 = v75;
      continuing {
        v76 = p2 + 1u;
        p1 = p6;
        p2 = v76;
      }
    }
    AO[(v39 * 4u) >> 2u] = p1;
    break;
  }
  return;
}

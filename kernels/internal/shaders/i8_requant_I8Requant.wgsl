@group(0) @binding(3) var<uniform> rq: array<vec4<u32>, 3>;
@group(0) @binding(0) var<storage, read_write> RS: array<u32>;
@group(0) @binding(1) var<storage, read_write> RM: array<u32>;
@group(0) @binding(2) var<storage, read_write> RY: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn I8Requant(@builtin(workgroup_id) a_I8Requant_gid: vec3<u32>, @builtin(local_invocation_id) a_I8Requant_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: f32;
  var p6: f32;
  var p7: bool;
  var p8: f32;
  var p9: u32;
  var v79: u32;
  let v9 = a_I8Requant_gid;
  let v10 = a_I8Requant_tid;
  loop {
    let v11 = rq[2][0];
    let v12 = v9[1];
    let v13 = v12 * v11;
    let v14 = v9[0];
    let v15 = v13 + v14;
    let v16 = v15 * 256u;
    let v17 = v10[0];
    let v18 = v16 + v17;
    let v19 = rq[0][2];
    let v20 = v19 / 4u;
    let v21 = v18 + v20;
    let v22 = v21 * 4u;
    let v23 = rq[0][1];
    let v24 = v19 + v23;
    let v25 = (v22 >= v24);
    if v25 {
      break;
    }
    let v26 = v22 >> 2u;
    let v27 = RY[(v26 * 4u) >> 2u];
    p1 = v27;
    p2 = 0u;
    loop {
      let v28 = (p2 < 4u);
      if !(v28) {
        break;
      }
      let v29 = v22 + p2;
      let v30 = i32(v29);
      let v31 = i32(v19);
      let v32 = v30 - v31;
      let v33 = (v32 < 0i);
      if v33 {
        p3 = v33;
      } else {
        let v34 = i32(v23);
        let v35 = (v32 >= v34);
        p3 = v35;
      }
      if p3 {
        p9 = p1;
        continue;
      }
      let v36 = u32(v32);
      let v37 = rq[0][0];
      let v38 = v36 % v37;
      let v39 = rq[0][3];
      let v40 = v39 + v36;
      let v41 = v40 * 4u;
      let v42 = v41 >> 2u;
      let v43 = RS[(v42 * 4u) >> 2u];
      let v44 = i32(v43);
      let v45 = f32(v44);
      let v46 = rq[1][1];
      let v47 = rq[1][0];
      let v48 = (v47 != 0u);
      if v48 {
        p4 = v38;
      } else {
        p4 = 0u;
      }
      let v49 = v46 + p4;
      let v50 = v49 * 4u;
      let v51 = v50 >> 2u;
      let v52 = RM[(v51 * 4u) >> 2u];
      let v53 = bitcast<f32>(v52);
      let v54 = v45 * v53;
      let v55 = round(v54);
      let v56 = rq[1][3];
      let v57 = (v56 != 0u);
      if v57 {
        p5 = -128.0f;
      } else {
        p5 = 0.0f;
      }
      if v57 {
        p6 = 127.0f;
      } else {
        p6 = 255.0f;
      }
      let v58 = bitcast<u32>(v55);
      let v59 = v58 & 2139095040u;
      let v60 = (v59 == 2139095040u);
      if v60 {
        let v61 = v58 & 8388607u;
        let v62 = (v61 != 0u);
        p7 = v62;
      } else {
        p7 = v60;
      }
      if p7 {
        p8 = p5;
      } else {
        let v63 = rq[1][2];
        let v64 = i32(v63);
        let v65 = f32(v64);
        let v66 = v55 + v65;
        let v67 = clamp(v66, p5, p6);
        p8 = v67;
      }
      let v68 = i32(p8);
      let v69 = u32(v68);
      let v70 = v69 & 255u;
      let v71 = p2 * 8u;
      let v72 = v71 & 31u;
      let v73 = 255u << v72;
      let v74 = ~v73;
      let v75 = p1 & v74;
      let v76 = v70 << v72;
      let v77 = v76 & v73;
      let v78 = v75 | v77;
      p9 = v78;
      continuing {
        v79 = p2 + 1u;
        p1 = p9;
        p2 = v79;
      }
    }
    RY[(v26 * 4u) >> 2u] = p1;
    break;
  }
  return;
}

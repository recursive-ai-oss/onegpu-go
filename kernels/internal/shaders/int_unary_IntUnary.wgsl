@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntUnary(@builtin(workgroup_id) a_IntUnary_gid: vec3<u32>, @builtin(local_invocation_id) a_IntUnary_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: u32;
  var p8: u32;
  let v8 = a_IntUnary_gid;
  let v9 = a_IntUnary_tid;
  loop {
    let v10 = ip[1][2];
    let v11 = v8[1];
    let v12 = v11 * v10;
    let v13 = v8[0];
    let v14 = v12 + v13;
    let v15 = v14 * 256u;
    let v16 = v9[0];
    let v17 = v15 + v16;
    let v18 = ip[0][0];
    let v19 = (v17 >= v18);
    if v19 {
      break;
    }
    let v20 = ip[1][1];
    let v21 = (v20 == 5u);
    if v21 {
      let v22 = ip[0][1];
      let v23 = v22 + v17;
      let v24 = v23 * 8u;
      let v25 = v24 >> 2u;
      let v26 = IA[(v25 * 4u) >> 2u];
      let v27 = v24 + 4u;
      let v28 = v27 >> 2u;
      let v29 = IA[(v28 * 4u) >> 2u];
      let v30 = ip[0][3];
      let v31 = v30 + v17;
      let v32 = ip[1][0];
      let v33 = (v32 == 0u);
      if v33 {
        let v34 = ~v26;
        let v35 = v34 + 1u;
        let v36 = ~v29;
        let v37 = (v35 == 0u);
        if v37 {
          p6 = 1u;
        } else {
          p6 = 0u;
        }
        let v38 = v36 + p6;
        p7 = v35;
        p8 = v38;
      } else {
        let v39 = v29 & 2147483648u;
        let v40 = (v39 != 0u);
        if v40 {
          let v41 = ~v26;
          let v42 = v41 + 1u;
          let v43 = ~v29;
          let v44 = (v42 == 0u);
          if v44 {
            p3 = 1u;
          } else {
            p3 = 0u;
          }
          let v45 = v43 + p3;
          p4 = v42;
          p5 = v45;
        } else {
          p4 = v26;
          p5 = v29;
        }
        p7 = p4;
        p8 = p5;
      }
      let v46 = v31 * 8u;
      let v47 = v46 >> 2u;
      IO[(v47 * 4u) >> 2u] = p7;
      let v48 = v46 + 4u;
      let v49 = v48 >> 2u;
      IO[(v49 * 4u) >> 2u] = p8;
    } else {
      let v50 = ip[0][1];
      let v51 = v50 + v17;
      let v52 = v51 * 4u;
      let v53 = v52 >> 2u;
      let v54 = IA[(v53 * 4u) >> 2u];
      let v55 = ip[1][0];
      let v56 = (v55 == 0u);
      if v56 {
        let v57 = 0u - v54;
        p2 = v57;
      } else {
        let v58 = i32(v54);
        let v59 = (v58 < 0i);
        if v59 {
          let v60 = 0u - v54;
          p1 = v60;
        } else {
          p1 = v54;
        }
        p2 = p1;
      }
      let v61 = ip[0][3];
      let v62 = v61 + v17;
      let v63 = v62 * 4u;
      let v64 = v63 >> 2u;
      IO[(v64 * 4u) >> 2u] = p2;
    }
    break;
  }
  return;
}

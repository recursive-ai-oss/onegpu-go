@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntFill(@builtin(workgroup_id) a_IntFill_gid: vec3<u32>, @builtin(local_invocation_id) a_IntFill_tid: vec3<u32>) {
  var p1: bool;
  var p2: bool;
  var p3: u32;
  var p4: u32;
  var p5: u32;
  var p6: u32;
  var p7: bool;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var v77: u32;
  let v10 = a_IntFill_gid;
  let v11 = a_IntFill_tid;
  loop {
    let v12 = ip[1][1];
    loop {
      let v13 = (v12 == 1u);
      if v13 {
        p1 = v13;
      } else {
        let v14 = (v12 == 2u);
        p1 = v14;
      }
      if p1 {
        p3 = 2u;
        break;
      }
      let v15 = (v12 == 6u);
      if v15 {
        p2 = v15;
      } else {
        let v16 = (v12 == 7u);
        p2 = v16;
      }
      if p2 {
        p3 = 1u;
        break;
      }
      let v17 = (v12 == 5u);
      if v17 {
        p3 = 8u;
        break;
      }
      p3 = 4u;
      break;
    }
    let v18 = (p3 == 8u);
    if v18 {
      let v19 = ip[1][2];
      let v20 = v10[1];
      let v21 = v20 * v19;
      let v22 = v10[0];
      let v23 = v21 + v22;
      let v24 = v23 * 256u;
      let v25 = v11[0];
      let v26 = v24 + v25;
      let v27 = ip[0][0];
      let v28 = (v26 >= v27);
      if v28 {
        break;
      }
      let v29 = ip[0][3];
      let v30 = v29 + v26;
      let v31 = ip[2][0];
      let v32 = ip[2][1];
      let v33 = v30 * 8u;
      let v34 = v33 >> 2u;
      IO[(v34 * 4u) >> 2u] = v31;
      let v35 = v33 + 4u;
      let v36 = v35 >> 2u;
      IO[(v36 * 4u) >> 2u] = v32;
      break;
    }
    let v37 = 4u / p3;
    let v38 = ip[1][2];
    let v39 = v10[1];
    let v40 = v39 * v38;
    let v41 = v10[0];
    let v42 = v40 + v41;
    let v43 = v42 * 256u;
    let v44 = v11[0];
    let v45 = v43 + v44;
    let v46 = ip[0][3];
    let v47 = v46 / v37;
    let v48 = v45 + v47;
    let v49 = v48 * v37;
    let v50 = ip[0][0];
    let v51 = v46 + v50;
    let v52 = (v49 >= v51);
    if v52 {
      break;
    }
    let v53 = (v37 > 1u);
    if v53 {
      let v54 = v48 * 4u;
      let v55 = v54 >> 2u;
      let v56 = IO[(v55 * 4u) >> 2u];
      p4 = v56;
    } else {
      p4 = 0u;
    }
    p5 = p4;
    p6 = 0u;
    loop {
      let v57 = (p6 < v37);
      if !(v57) {
        break;
      }
      let v58 = v49 + p6;
      let v59 = i32(v58);
      let v60 = i32(v46);
      let v61 = v59 - v60;
      let v62 = (v61 < 0i);
      if v62 {
        p7 = v62;
      } else {
        let v63 = i32(v50);
        let v64 = (v61 >= v63);
        p7 = v64;
      }
      if p7 {
        p10 = p5;
        continue;
      }
      if v53 {
        let v65 = ip[2][0];
        let v66 = p3 * 8u;
        let v67 = p6 * v66;
        let v68 = (p3 == 2u);
        if v68 {
          p8 = 65535u;
        } else {
          p8 = 255u;
        }
        let v69 = v67 & 31u;
        let v70 = p8 << v69;
        let v71 = ~v70;
        let v72 = p5 & v71;
        let v73 = v65 << v69;
        let v74 = v73 & v70;
        let v75 = v72 | v74;
        p9 = v75;
      } else {
        let v76 = ip[2][0];
        p9 = v76;
      }
      p10 = p9;
      continuing {
        v77 = p6 + 1u;
        p5 = p10;
        p6 = v77;
      }
    }
    let v78 = v48 * 4u;
    let v79 = v78 >> 2u;
    IO[(v79 * 4u) >> 2u] = p5;
    break;
  }
  return;
}

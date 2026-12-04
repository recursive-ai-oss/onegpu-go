@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(1) var<storage, read_write> IB: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntLogic(@builtin(workgroup_id) a_IntLogic_gid: vec3<u32>, @builtin(local_invocation_id) a_IntLogic_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: i32;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: bool;
  var p10: bool;
  var p11: bool;
  var p12: u32;
  var p13: u32;
  var v62: u32;
  var v72: u32;
  var v86: u32;
  let v13 = a_IntLogic_gid;
  let v14 = a_IntLogic_tid;
  loop {
    let v15 = ip[1][2];
    let v16 = v13[1];
    let v17 = v16 * v15;
    let v18 = v13[0];
    let v19 = v17 + v18;
    let v20 = v19 * 256u;
    let v21 = v14[0];
    let v22 = v20 + v21;
    let v23 = ip[0][3];
    let v24 = v23 / 4u;
    let v25 = v22 + v24;
    let v26 = v25 * 4u;
    let v27 = ip[0][0];
    let v28 = v23 + v27;
    let v29 = (v26 >= v28);
    if v29 {
      break;
    }
    let v30 = v26 >> 2u;
    let v31 = IO[(v30 * 4u) >> 2u];
    p1 = v31;
    p2 = 0u;
    loop {
      let v32 = (p2 < 4u);
      if !(v32) {
        break;
      }
      let v33 = v26 + p2;
      let v34 = i32(v33);
      let v35 = i32(v23);
      let v36 = v34 - v35;
      let v37 = (v36 < 0i);
      if v37 {
        p3 = v37;
      } else {
        let v38 = i32(v27);
        let v39 = (v36 >= v38);
        p3 = v39;
      }
      if p3 {
        p13 = p1;
        continue;
      }
      let v40 = u32(v36);
      let v41 = ip[0][1];
      let v42 = ip[0][2];
      p4 = v40;
      p5 = 5i;
      p6 = v41;
      p7 = v42;
      loop {
        let v43 = (p5 >= 0i);
        if !(v43) {
          break;
        }
        let v44 = ip[((u32(p5)) * 4u + 48u) >> 4u][(((u32(p5)) * 4u + 48u) >> 2u) & 3u];
        let v45 = p4 % v44;
        let v46 = p4 / v44;
        let v47 = ip[((u32(p5)) * 4u + 72u) >> 4u][(((u32(p5)) * 4u + 72u) >> 2u) & 3u];
        let v48 = v45 * v47;
        let v49 = p6 + v48;
        let v50 = ip[((u32(p5)) * 4u + 96u) >> 4u][(((u32(p5)) * 4u + 96u) >> 2u) & 3u];
        let v51 = v45 * v50;
        let v52 = p7 + v51;
        continuing {
          let v53 = p5 - 1i;
          p4 = v46;
          p5 = v53;
          p6 = v49;
          p7 = v52;
        }
      }
      loop {
        let v54 = p6 >> 2u;
        let v55 = v54 * 4u;
        let v56 = v55 >> 2u;
        let v57 = IA[(v56 * 4u) >> 2u];
        let v58 = p6 & 3u;
        let v59 = v58 * 8u;
        let v60 = v59 & 31u;
        let v61 = v57 >> v60;
        v62 = v61 & 255u;
        break;
      }
      let v63 = (v62 != 0u);
      loop {
        let v64 = p7 >> 2u;
        let v65 = v64 * 4u;
        let v66 = v65 >> 2u;
        let v67 = IB[(v66 * 4u) >> 2u];
        let v68 = p7 & 3u;
        let v69 = v68 * 8u;
        let v70 = v69 & 31u;
        let v71 = v67 >> v70;
        v72 = v71 & 255u;
        break;
      }
      let v73 = (v72 != 0u);
      let v74 = ip[1][0];
      let v75 = (v74 == 0u);
      if v75 {
        if v63 {
          p10 = v73;
        } else {
          p10 = v63;
        }
        p11 = p10;
      } else {
        let v76 = (v74 == 1u);
        if v76 {
          if v63 {
            p8 = v63;
          } else {
            p8 = v73;
          }
          p9 = p8;
        } else {
          let v77 = (v63 != v73);
          p9 = v77;
        }
        p11 = p9;
      }
      if p11 {
        p12 = 1u;
      } else {
        p12 = 0u;
      }
      let v78 = p2 * 8u;
      let v79 = v78 & 31u;
      let v80 = 255u << v79;
      let v81 = ~v80;
      let v82 = p1 & v81;
      let v83 = p12 << v79;
      let v84 = v83 & v80;
      let v85 = v82 | v84;
      p13 = v85;
      continuing {
        v86 = p2 + 1u;
        p1 = p13;
        p2 = v86;
      }
    }
    IO[(v30 * 4u) >> 2u] = p1;
    break;
  }
  return;
}

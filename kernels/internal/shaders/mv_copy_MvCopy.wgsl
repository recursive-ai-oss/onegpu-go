@group(0) @binding(3) var<uniform> cp: array<vec4<u32>, 5>;
@group(0) @binding(0) var<storage, read_write> CX: array<u32>;
@group(0) @binding(2) var<storage, read_write> CO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn MvCopy(@builtin(workgroup_id) a_MvCopy_gid: vec3<u32>, @builtin(local_invocation_id) a_MvCopy_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: u32;
  var p4: bool;
  var p5: u32;
  var p6: i32;
  var p7: i32;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var p11: u32;
  var p12: u32;
  var p13: i32;
  var p14: i32;
  var v126: u32;
  let v14 = a_MvCopy_gid;
  let v15 = a_MvCopy_tid;
  loop {
    let v16 = cp[0][3];
    let v17 = (v16 == 8u);
    if v17 {
      let v18 = cp[1][0];
      let v19 = v14[1];
      let v20 = v19 * v18;
      let v21 = v14[0];
      let v22 = v20 + v21;
      let v23 = v22 * 256u;
      let v24 = v15[0];
      let v25 = v23 + v24;
      let v26 = cp[0][0];
      let v27 = (v25 >= v26);
      if v27 {
        break;
      }
      let v28 = cp[0][2];
      let v29 = v28 + v25;
      let v30 = cp[0][1];
      let v31 = i32(v30);
      p12 = v25;
      p13 = v31;
      p14 = 5i;
      loop {
        let v32 = (p14 >= 0i);
        if !(v32) {
          break;
        }
        let v33 = cp[((u32(p14)) * 4u + 32u) >> 4u][(((u32(p14)) * 4u + 32u) >> 2u) & 3u];
        let v34 = p12 % v33;
        let v35 = p12 / v33;
        let v36 = i32(v34);
        let v37 = bitcast<i32>(cp[((u32(p14)) * 4u + 56u) >> 4u][(((u32(p14)) * 4u + 56u) >> 2u) & 3u]);
        let v38 = v36 * v37;
        let v39 = p13 + v38;
        continuing {
          let v40 = p14 - 1i;
          p12 = v35;
          p13 = v39;
          p14 = v40;
        }
      }
      let v41 = u32(p13);
      let v42 = v41 * 8u;
      let v43 = v42 >> 2u;
      let v44 = CX[(v43 * 4u) >> 2u];
      let v45 = v42 + 4u;
      let v46 = v45 >> 2u;
      let v47 = CX[(v46 * 4u) >> 2u];
      let v48 = v29 * 8u;
      let v49 = v48 >> 2u;
      CO[(v49 * 4u) >> 2u] = v44;
      let v50 = v48 + 4u;
      let v51 = v50 >> 2u;
      CO[(v51 * 4u) >> 2u] = v47;
      break;
    }
    let v52 = 4u / v16;
    let v53 = cp[1][0];
    let v54 = v14[1];
    let v55 = v54 * v53;
    let v56 = v14[0];
    let v57 = v55 + v56;
    let v58 = v57 * 256u;
    let v59 = v15[0];
    let v60 = v58 + v59;
    let v61 = cp[0][2];
    let v62 = v61 / v52;
    let v63 = v60 + v62;
    let v64 = v63 * v52;
    let v65 = cp[0][0];
    let v66 = v61 + v65;
    let v67 = (v64 >= v66);
    if v67 {
      break;
    }
    let v68 = (v52 > 1u);
    if v68 {
      let v69 = v63 * 4u;
      let v70 = v69 >> 2u;
      let v71 = CO[(v70 * 4u) >> 2u];
      p1 = v71;
    } else {
      p1 = 0u;
    }
    p2 = p1;
    p3 = 0u;
    loop {
      let v72 = (p3 < v52);
      if !(v72) {
        break;
      }
      let v73 = v64 + p3;
      let v74 = i32(v73);
      let v75 = i32(v61);
      let v76 = v74 - v75;
      let v77 = (v76 < 0i);
      if v77 {
        p4 = v77;
      } else {
        let v78 = i32(v65);
        let v79 = (v76 >= v78);
        p4 = v79;
      }
      if p4 {
        p11 = p2;
        continue;
      }
      let v80 = u32(v76);
      let v81 = cp[0][1];
      let v82 = i32(v81);
      p5 = v80;
      p6 = v82;
      p7 = 5i;
      loop {
        let v83 = (p7 >= 0i);
        if !(v83) {
          break;
        }
        let v84 = cp[((u32(p7)) * 4u + 32u) >> 4u][(((u32(p7)) * 4u + 32u) >> 2u) & 3u];
        let v85 = p5 % v84;
        let v86 = p5 / v84;
        let v87 = i32(v85);
        let v88 = bitcast<i32>(cp[((u32(p7)) * 4u + 56u) >> 4u][(((u32(p7)) * 4u + 56u) >> 2u) & 3u]);
        let v89 = v87 * v88;
        let v90 = p6 + v89;
        continuing {
          let v91 = p7 - 1i;
          p5 = v86;
          p6 = v90;
          p7 = v91;
        }
      }
      let v92 = u32(p6);
      loop {
        let v93 = (v16 == 4u);
        if v93 {
          let v94 = v92 * 4u;
          let v95 = v94 >> 2u;
          let v96 = CX[(v95 * 4u) >> 2u];
          p8 = v96;
          break;
        }
        let v97 = (v16 == 2u);
        if v97 {
          let v98 = v92 >> 1u;
          let v99 = v98 * 4u;
          let v100 = v99 >> 2u;
          let v101 = CX[(v100 * 4u) >> 2u];
          let v102 = v92 & 1u;
          let v103 = v102 * 16u;
          let v104 = v103 & 31u;
          let v105 = v101 >> v104;
          let v106 = v105 & 65535u;
          p8 = v106;
          break;
        }
        let v107 = v92 >> 2u;
        let v108 = v107 * 4u;
        let v109 = v108 >> 2u;
        let v110 = CX[(v109 * 4u) >> 2u];
        let v111 = v92 & 3u;
        let v112 = v111 * 8u;
        let v113 = v112 & 31u;
        let v114 = v110 >> v113;
        let v115 = v114 & 255u;
        p8 = v115;
        break;
      }
      if v68 {
        let v116 = v16 * 8u;
        let v117 = p3 * v116;
        let v118 = (v16 == 2u);
        if v118 {
          p9 = 65535u;
        } else {
          p9 = 255u;
        }
        let v119 = v117 & 31u;
        let v120 = p9 << v119;
        let v121 = ~v120;
        let v122 = p2 & v121;
        let v123 = p8 << v119;
        let v124 = v123 & v120;
        let v125 = v122 | v124;
        p10 = v125;
      } else {
        p10 = p8;
      }
      p11 = p10;
      continuing {
        v126 = p3 + 1u;
        p2 = p11;
        p3 = v126;
      }
    }
    let v127 = v63 * 4u;
    let v128 = v127 >> 2u;
    CO[(v128 * 4u) >> 2u] = p2;
    break;
  }
  return;
}

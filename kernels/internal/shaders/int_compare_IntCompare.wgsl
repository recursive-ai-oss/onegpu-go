@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(1) var<storage, read_write> IB: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntCompare(@builtin(workgroup_id) a_IntCompare_gid: vec3<u32>, @builtin(local_invocation_id) a_IntCompare_tid: vec3<u32>) {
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
  var p12: bool;
  var p13: bool;
  var p14: bool;
  var p15: bool;
  var p16: bool;
  var p17: bool;
  var p18: bool;
  var p19: u32;
  var p20: u32;
  var v94: u32;
  var v103: u32;
  var v128: u32;
  let v20 = a_IntCompare_gid;
  let v21 = a_IntCompare_tid;
  loop {
    let v22 = ip[1][2];
    let v23 = v20[1];
    let v24 = v23 * v22;
    let v25 = v20[0];
    let v26 = v24 + v25;
    let v27 = v26 * 256u;
    let v28 = v21[0];
    let v29 = v27 + v28;
    let v30 = ip[0][3];
    let v31 = v30 / 4u;
    let v32 = v29 + v31;
    let v33 = v32 * 4u;
    let v34 = ip[0][0];
    let v35 = v30 + v34;
    let v36 = (v33 >= v35);
    if v36 {
      break;
    }
    let v37 = v33 >> 2u;
    let v38 = IO[(v37 * 4u) >> 2u];
    p1 = v38;
    p2 = 0u;
    loop {
      let v39 = (p2 < 4u);
      if !(v39) {
        break;
      }
      let v40 = v33 + p2;
      let v41 = i32(v40);
      let v42 = i32(v30);
      let v43 = v41 - v42;
      let v44 = (v43 < 0i);
      if v44 {
        p3 = v44;
      } else {
        let v45 = i32(v34);
        let v46 = (v43 >= v45);
        p3 = v46;
      }
      if p3 {
        p20 = p1;
        continue;
      }
      let v47 = u32(v43);
      let v48 = ip[0][1];
      let v49 = ip[0][2];
      p4 = v47;
      p5 = 5i;
      p6 = v48;
      p7 = v49;
      loop {
        let v50 = (p5 >= 0i);
        if !(v50) {
          break;
        }
        let v51 = ip[((u32(p5)) * 4u + 48u) >> 4u][(((u32(p5)) * 4u + 48u) >> 2u) & 3u];
        let v52 = p4 % v51;
        let v53 = p4 / v51;
        let v54 = ip[((u32(p5)) * 4u + 72u) >> 4u][(((u32(p5)) * 4u + 72u) >> 2u) & 3u];
        let v55 = v52 * v54;
        let v56 = p6 + v55;
        let v57 = ip[((u32(p5)) * 4u + 96u) >> 4u][(((u32(p5)) * 4u + 96u) >> 2u) & 3u];
        let v58 = v52 * v57;
        let v59 = p7 + v58;
        continuing {
          let v60 = p5 - 1i;
          p4 = v53;
          p5 = v60;
          p6 = v56;
          p7 = v59;
        }
      }
      let v61 = ip[1][1];
      let v62 = (v61 == 5u);
      if v62 {
        let v63 = p6 * 8u;
        let v64 = v63 >> 2u;
        let v65 = IA[(v64 * 4u) >> 2u];
        let v66 = v63 + 4u;
        let v67 = v66 >> 2u;
        let v68 = IA[(v67 * 4u) >> 2u];
        let v69 = p7 * 8u;
        let v70 = v69 >> 2u;
        let v71 = IB[(v70 * 4u) >> 2u];
        let v72 = v69 + 4u;
        let v73 = v72 >> 2u;
        let v74 = IB[(v73 * 4u) >> 2u];
        loop {
          let v75 = v68 & 2147483648u;
          let v76 = (v75 != 0u);
          let v77 = v74 & 2147483648u;
          let v78 = (v77 != 0u);
          let v79 = (v76 != v78);
          if v79 {
            p12 = v76;
            break;
          }
          let v80 = (v68 < v74);
          if v80 {
            p11 = v80;
          } else {
            let v81 = (v68 == v74);
            if v81 {
              let v82 = (v65 < v71);
              p10 = v82;
            } else {
              p10 = v81;
            }
            p11 = p10;
          }
          p12 = p11;
          break;
        }
        let v83 = (v65 == v71);
        if v83 {
          let v84 = (v68 == v74);
          p13 = v84;
        } else {
          p13 = v83;
        }
        p14 = p12;
        p15 = p13;
      } else {
        let v85 = (v61 == 6u);
        if v85 {
          loop {
            let v86 = p6 >> 2u;
            let v87 = v86 * 4u;
            let v88 = v87 >> 2u;
            let v89 = IA[(v88 * 4u) >> 2u];
            let v90 = p6 & 3u;
            let v91 = v90 * 8u;
            let v92 = v91 & 31u;
            let v93 = v89 >> v92;
            v94 = v93 & 255u;
            break;
          }
          loop {
            let v95 = p7 >> 2u;
            let v96 = v95 * 4u;
            let v97 = v96 >> 2u;
            let v98 = IB[(v97 * 4u) >> 2u];
            let v99 = p7 & 3u;
            let v100 = v99 * 8u;
            let v101 = v100 & 31u;
            let v102 = v98 >> v101;
            v103 = v102 & 255u;
            break;
          }
          let v104 = (v94 < v103);
          let v105 = (v94 == v103);
          p8 = v104;
          p9 = v105;
        } else {
          let v106 = p6 * 4u;
          let v107 = v106 >> 2u;
          let v108 = IA[(v107 * 4u) >> 2u];
          let v109 = i32(v108);
          let v110 = p7 * 4u;
          let v111 = v110 >> 2u;
          let v112 = IB[(v111 * 4u) >> 2u];
          let v113 = i32(v112);
          let v114 = (v109 < v113);
          let v115 = (v109 == v113);
          p8 = v114;
          p9 = v115;
        }
        p14 = p8;
        p15 = p9;
      }
      let v116 = ip[1][0];
      switch v116 {
        case 0u: {
          p18 = p15;
        }
        case 1u: {
          p18 = p14;
        }
        case 2u: {
          let v117 = !p14;
          if v117 {
            let v118 = !p15;
            p17 = v118;
          } else {
            p17 = v117;
          }
          p18 = p17;
        }
        case 3u: {
          if p14 {
            p16 = p14;
          } else {
            p16 = p15;
          }
          p18 = p16;
        }
        default: {
          let v119 = !p14;
          p18 = v119;
        }
      }
      if p18 {
        p19 = 1u;
      } else {
        p19 = 0u;
      }
      let v120 = p2 * 8u;
      let v121 = v120 & 31u;
      let v122 = 255u << v121;
      let v123 = ~v122;
      let v124 = p1 & v123;
      let v125 = p19 << v121;
      let v126 = v125 & v122;
      let v127 = v124 | v126;
      p20 = v127;
      continuing {
        v128 = p2 + 1u;
        p1 = p20;
        p2 = v128;
      }
    }
    IO[(v37 * 4u) >> 2u] = p1;
    break;
  }
  return;
}

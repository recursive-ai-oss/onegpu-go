@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntRange(@builtin(workgroup_id) a_IntRange_gid: vec3<u32>, @builtin(local_invocation_id) a_IntRange_tid: vec3<u32>) {
  var p1: u32;
  let v1 = a_IntRange_gid;
  let v2 = a_IntRange_tid;
  loop {
    let v3 = ip[1][2];
    let v4 = v1[1];
    let v5 = v4 * v3;
    let v6 = v1[0];
    let v7 = v5 + v6;
    let v8 = v7 * 256u;
    let v9 = v2[0];
    let v10 = v8 + v9;
    let v11 = ip[0][0];
    let v12 = (v10 >= v11);
    if v12 {
      break;
    }
    let v13 = ip[1][1];
    let v14 = (v13 == 0u);
    if v14 {
      let v15 = f32(v10);
      let v16 = ip[2][2];
      let v17 = bitcast<f32>(v16);
      let v18 = v15 * v17;
      let v19 = ip[2][0];
      let v20 = bitcast<f32>(v19);
      let v21 = v18 + v20;
      let v22 = ip[0][3];
      let v23 = v22 + v10;
      let v24 = v23 * 4u;
      let v25 = v24 >> 2u;
      let v26 = bitcast<u32>(v21);
      IO[(v25 * 4u) >> 2u] = v26;
    } else {
      let v27 = (v13 == 5u);
      if v27 {
        let v28 = ip[2][0];
        let v29 = ip[2][1];
        let v30 = ip[2][2];
        let v31 = ip[2][3];
        let v32 = v30 & 65535u;
        let v33 = v30 >> 16u;
        let v34 = v10 & 65535u;
        let v35 = v10 >> 16u;
        let v36 = v32 * v34;
        let v37 = v32 * v35;
        let v38 = v33 * v34;
        let v39 = v33 * v35;
        let v40 = v36 >> 16u;
        let v41 = v37 & 65535u;
        let v42 = v40 + v41;
        let v43 = v38 & 65535u;
        let v44 = v42 + v43;
        let v45 = v36 & 65535u;
        let v46 = v44 << 16u;
        let v47 = v45 | v46;
        let v48 = v37 >> 16u;
        let v49 = v39 + v48;
        let v50 = v38 >> 16u;
        let v51 = v49 + v50;
        let v52 = v44 >> 16u;
        let v53 = v51 + v52;
        let v54 = v31 * v10;
        let v55 = v53 + v54;
        let v56 = v28 + v47;
        let v57 = v29 + v55;
        let v58 = (v56 < v28);
        if v58 {
          p1 = 1u;
        } else {
          p1 = 0u;
        }
        let v59 = v57 + p1;
        let v60 = ip[0][3];
        let v61 = v60 + v10;
        let v62 = v61 * 8u;
        let v63 = v62 >> 2u;
        IO[(v63 * 4u) >> 2u] = v56;
        let v64 = v62 + 4u;
        let v65 = v64 >> 2u;
        IO[(v65 * 4u) >> 2u] = v59;
      } else {
        let v66 = ip[0][3];
        let v67 = v66 + v10;
        let v68 = v67 * 4u;
        let v69 = v68 >> 2u;
        let v70 = ip[2][0];
        let v71 = ip[2][2];
        let v72 = v71 * v10;
        let v73 = v70 + v72;
        IO[(v69 * 4u) >> 2u] = v73;
      }
    }
    break;
  }
  return;
}

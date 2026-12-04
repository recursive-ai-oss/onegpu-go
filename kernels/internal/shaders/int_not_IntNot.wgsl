@group(0) @binding(3) var<uniform> ip: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> IA: array<u32>;
@group(0) @binding(2) var<storage, read_write> IO: array<u32>;

@compute @workgroup_size(256, 1, 1)
fn IntNot(@builtin(workgroup_id) a_IntNot_gid: vec3<u32>, @builtin(local_invocation_id) a_IntNot_tid: vec3<u32>) {
  var p1: u32;
  var p2: u32;
  var p3: bool;
  var p4: u32;
  var p5: u32;
  var v43: u32;
  var v53: u32;
  let v5 = a_IntNot_gid;
  let v6 = a_IntNot_tid;
  loop {
    let v7 = ip[1][2];
    let v8 = v5[1];
    let v9 = v8 * v7;
    let v10 = v5[0];
    let v11 = v9 + v10;
    let v12 = v11 * 256u;
    let v13 = v6[0];
    let v14 = v12 + v13;
    let v15 = ip[0][3];
    let v16 = v15 / 4u;
    let v17 = v14 + v16;
    let v18 = v17 * 4u;
    let v19 = ip[0][0];
    let v20 = v15 + v19;
    let v21 = (v18 >= v20);
    if v21 {
      break;
    }
    let v22 = v18 >> 2u;
    let v23 = IO[(v22 * 4u) >> 2u];
    p1 = v23;
    p2 = 0u;
    loop {
      let v24 = (p2 < 4u);
      if !(v24) {
        break;
      }
      let v25 = v18 + p2;
      let v26 = i32(v25);
      let v27 = i32(v15);
      let v28 = v26 - v27;
      let v29 = (v28 < 0i);
      if v29 {
        p3 = v29;
      } else {
        let v30 = i32(v19);
        let v31 = (v28 >= v30);
        p3 = v31;
      }
      if p3 {
        p5 = p1;
        continue;
      }
      let v32 = ip[0][1];
      let v33 = u32(v28);
      let v34 = v32 + v33;
      loop {
        let v35 = v34 >> 2u;
        let v36 = v35 * 4u;
        let v37 = v36 >> 2u;
        let v38 = IA[(v37 * 4u) >> 2u];
        let v39 = v34 & 3u;
        let v40 = v39 * 8u;
        let v41 = v40 & 31u;
        let v42 = v38 >> v41;
        v43 = v42 & 255u;
        break;
      }
      let v44 = (v43 == 0u);
      if v44 {
        p4 = 1u;
      } else {
        p4 = 0u;
      }
      let v45 = p2 * 8u;
      let v46 = v45 & 31u;
      let v47 = 255u << v46;
      let v48 = ~v47;
      let v49 = p1 & v48;
      let v50 = p4 << v46;
      let v51 = v50 & v47;
      let v52 = v49 | v51;
      p5 = v52;
      continuing {
        v53 = p2 + 1u;
        p1 = p5;
        p2 = v53;
      }
    }
    IO[(v22 * 4u) >> 2u] = p1;
    break;
  }
  return;
}

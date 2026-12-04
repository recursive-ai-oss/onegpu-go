var<private> kErfInv: array<f32, 80>;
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
  var p5: bool;
  var p6: bool;
  var p7: bool;
  var p8: u32;
  var p9: u32;
  var p10: u32;
  var p11: i32;
  var p12: u32;
  var p13: bool;
  var p14: bool;
  var p15: bool;
  var p16: u32;
  var p17: i32;
  var p18: u32;
  var p19: bool;
  var p20: u32;
  var p21: u32;
  var p22: f32;
  var p23: bool;
  var p24: bool;
  var p25: bool;
  var p26: u32;
  var p27: u32;
  var p28: u32;
  var p29: i32;
  var p30: u32;
  var p31: bool;
  var p32: bool;
  var p33: bool;
  var p34: u32;
  var p35: i32;
  var p36: u32;
  var p37: bool;
  var p38: u32;
  var p39: u32;
  var p40: f32;
  var p41: f32;
  var p42: f32;
  var p43: bool;
  var p44: f32;
  var p45: f32;
  let v45 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v45;
  let v46 = a_QtDynStats_tid;
  loop {
    let v47 = v46[0];
    p1 = 0.0f;
    p2 = 0.0f;
    p3 = v47;
    loop {
      let v48 = ds[0][0];
      let v49 = (p3 < v48);
      if !(v49) {
        break;
      }
      let v50 = ds[0][1];
      let v51 = v50 + p3;
      let v52 = v51 * 4u;
      let v53 = v52 >> 2u;
      let v54 = SX[(v53 * 4u) >> 2u];
      let v55 = bitcast<f32>(v54);
      let v56 = v54 & 2139095040u;
      let v57 = (v56 == 2139095040u);
      if v57 {
        let v58 = v54 & 8388607u;
        let v59 = (v58 != 0u);
        p43 = v59;
      } else {
        p43 = v57;
      }
      let v60 = !p43;
      if v60 {
        let v61 = min(p1, v55);
        let v62 = max(p2, v55);
        p44 = v61;
        p45 = v62;
      } else {
        p44 = p1;
        p45 = p2;
      }
      continuing {
        let v63 = p3 + 256u;
        p1 = p44;
        p2 = p45;
        p3 = v63;
      }
    }
    smin[v47] = p1;
    smax[v47] = p2;
    workgroupBarrier();
    p4 = 128u;
    loop {
      let v64 = (p4 > 0u);
      if !(v64) {
        break;
      }
      let v65 = (v47 < p4);
      if v65 {
        let v66 = smin[v47];
        let v67 = v47 + p4;
        let v68 = smin[v67];
        let v69 = min(v66, v68);
        smin[v47] = v69;
        let v70 = smax[v47];
        let v71 = smax[v67];
        let v72 = max(v70, v71);
        smax[v47] = v72;
      }
      workgroupBarrier();
      continuing {
        let v73 = p4 >> 1u;
        p4 = v73;
      }
    }
    let v74 = (v47 != 0u);
    if v74 {
      break;
    }
    let v75 = smin[0];
    let v76 = smax[0];
    let v77 = v76 - v75;
    loop {
      let v78 = bitcast<u32>(v77);
      let v79 = v78 >> 23u;
      let v80 = v79 & 255u;
      let v81 = (v80 == 0u);
      if v81 {
        p5 = v81;
      } else {
        let v82 = (v80 == 255u);
        p5 = v82;
      }
      if p5 {
        p6 = p5;
      } else {
        p6 = false;
      }
      if p6 {
        p7 = p6;
      } else {
        p7 = false;
      }
      if p7 {
        let v83 = v77 / 255.0f;
        p22 = v83;
        break;
      }
      let v84 = v78 & 8388607u;
      let v85 = v84 | 8388608u;
      p8 = 0u;
      p9 = v85;
      p10 = 0u;
      loop {
        let v86 = (p10 < 27u);
        if !(v86) {
          break;
        }
        let v87 = p8 << 1u;
        let v88 = (p9 >= 16711680u);
        if v88 {
          let v89 = v87 | 1u;
          let v90 = p9 - 16711680u;
          p20 = v89;
          p21 = v90;
        } else {
          p20 = v87;
          p21 = p9;
        }
        let v91 = p21 << 1u;
        continuing {
          let v92 = p10 + 1u;
          p8 = p20;
          p9 = v91;
          p10 = v92;
        }
      }
      let v93 = i32(v80);
      let v94 = v93 - 134i;
      let v95 = v94 + 127i;
      let v96 = (p8 >= 67108864u);
      if v96 {
        p11 = v95;
        p12 = 3u;
      } else {
        let v97 = v95 - 1i;
        p11 = v97;
        p12 = 2u;
      }
      let v98 = p12 & 31u;
      let v99 = p8 >> v98;
      let v100 = 1u << v98;
      let v101 = v100 - 1u;
      let v102 = p8 & v101;
      let v103 = p12 - 1u;
      let v104 = v103 & 31u;
      let v105 = 1u << v104;
      let v106 = (v102 > v105);
      if v106 {
        p15 = v106;
      } else {
        let v107 = (v102 == v105);
        if v107 {
          let v108 = (p9 != 0u);
          if v108 {
            p13 = v108;
          } else {
            let v109 = v99 & 1u;
            let v110 = (v109 != 0u);
            p13 = v110;
          }
          p14 = p13;
        } else {
          p14 = v107;
        }
        p15 = p14;
      }
      if p15 {
        let v111 = v99 + 1u;
        p16 = v111;
      } else {
        p16 = v99;
      }
      let v112 = (p16 == 16777216u);
      if v112 {
        let v113 = p11 + 1i;
        p17 = v113;
        p18 = 8388608u;
      } else {
        p17 = p11;
        p18 = p16;
      }
      let v114 = (p17 <= 0i);
      if v114 {
        p19 = v114;
      } else {
        let v115 = (p17 >= 255i);
        p19 = v115;
      }
      if p19 {
        let v116 = v77 / 255.0f;
        p22 = v116;
        break;
      }
      let v117 = v78 ^ 1132396544u;
      let v118 = v117 & 2147483648u;
      let v119 = u32(p17);
      let v120 = v119 << 23u;
      let v121 = v118 | v120;
      let v122 = p18 & 8388607u;
      let v123 = v121 | v122;
      let v124 = bitcast<f32>(v123);
      p22 = v124;
      break;
    }
    let v125 = (p22 == 0.0f);
    if v125 {
      p41 = 1.0f;
      p42 = 0.0f;
    } else {
      loop {
        let v126 = bitcast<u32>(v75);
        let v127 = bitcast<u32>(p22);
        let v128 = v126 >> 23u;
        let v129 = v128 & 255u;
        let v130 = v127 >> 23u;
        let v131 = v130 & 255u;
        let v132 = (v129 == 0u);
        if v132 {
          p23 = v132;
        } else {
          let v133 = (v129 == 255u);
          p23 = v133;
        }
        if p23 {
          p24 = p23;
        } else {
          let v134 = (v131 == 0u);
          p24 = v134;
        }
        if p24 {
          p25 = p24;
        } else {
          let v135 = (v131 == 255u);
          p25 = v135;
        }
        if p25 {
          let v136 = v75 / p22;
          p40 = v136;
          break;
        }
        let v137 = v126 & 8388607u;
        let v138 = v137 | 8388608u;
        let v139 = v127 & 8388607u;
        let v140 = v139 | 8388608u;
        p26 = 0u;
        p27 = v138;
        p28 = 0u;
        loop {
          let v141 = (p28 < 27u);
          if !(v141) {
            break;
          }
          let v142 = p26 << 1u;
          let v143 = (p27 >= v140);
          if v143 {
            let v144 = v142 | 1u;
            let v145 = p27 - v140;
            p38 = v144;
            p39 = v145;
          } else {
            p38 = v142;
            p39 = p27;
          }
          let v146 = p39 << 1u;
          continuing {
            let v147 = p28 + 1u;
            p26 = p38;
            p27 = v146;
            p28 = v147;
          }
        }
        let v148 = i32(v129);
        let v149 = i32(v131);
        let v150 = v148 - v149;
        let v151 = v150 + 127i;
        let v152 = (p26 >= 67108864u);
        if v152 {
          p29 = v151;
          p30 = 3u;
        } else {
          let v153 = v151 - 1i;
          p29 = v153;
          p30 = 2u;
        }
        let v154 = p30 & 31u;
        let v155 = p26 >> v154;
        let v156 = 1u << v154;
        let v157 = v156 - 1u;
        let v158 = p26 & v157;
        let v159 = p30 - 1u;
        let v160 = v159 & 31u;
        let v161 = 1u << v160;
        let v162 = (v158 > v161);
        if v162 {
          p33 = v162;
        } else {
          let v163 = (v158 == v161);
          if v163 {
            let v164 = (p27 != 0u);
            if v164 {
              p31 = v164;
            } else {
              let v165 = v155 & 1u;
              let v166 = (v165 != 0u);
              p31 = v166;
            }
            p32 = p31;
          } else {
            p32 = v163;
          }
          p33 = p32;
        }
        if p33 {
          let v167 = v155 + 1u;
          p34 = v167;
        } else {
          p34 = v155;
        }
        let v168 = (p34 == 16777216u);
        if v168 {
          let v169 = p29 + 1i;
          p35 = v169;
          p36 = 8388608u;
        } else {
          p35 = p29;
          p36 = p34;
        }
        let v170 = (p35 <= 0i);
        if v170 {
          p37 = v170;
        } else {
          let v171 = (p35 >= 255i);
          p37 = v171;
        }
        if p37 {
          let v172 = v75 / p22;
          p40 = v172;
          break;
        }
        let v173 = v126 ^ v127;
        let v174 = v173 & 2147483648u;
        let v175 = u32(p35);
        let v176 = v175 << 23u;
        let v177 = v174 | v176;
        let v178 = p36 & 8388607u;
        let v179 = v177 | v178;
        let v180 = bitcast<f32>(v179);
        p40 = v180;
        break;
      }
      let v181 = -p40;
      let v182 = round(v181);
      let v183 = max(v182, 0.0f);
      let v184 = min(v183, 255.0f);
      p41 = p22;
      p42 = v184;
    }
    let v185 = ds[0][2];
    let v186 = v185 * 4u;
    let v187 = v186 >> 2u;
    let v188 = bitcast<u32>(p41);
    SS[(v187 * 4u) >> 2u] = v188;
    let v189 = ds[0][3];
    let v190 = v189 / 4u;
    let v191 = v190 * 4u;
    let v192 = v189 & 3u;
    let v193 = v191 >> 2u;
    let v194 = SZ[(v193 * 4u) >> 2u];
    let v195 = u32(p42);
    let v196 = v192 * 8u;
    let v197 = v196 & 31u;
    let v198 = 255u << v197;
    let v199 = ~v198;
    let v200 = v194 & v199;
    let v201 = v195 << v197;
    let v202 = v201 & v198;
    let v203 = v200 | v202;
    SZ[(v193 * 4u) >> 2u] = v203;
    break;
  }
  return;
}

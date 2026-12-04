var<private> kErfInv: array<f32, 80>;
@group(0) @binding(5) var<uniform> cp: array<vec4<u32>, 8>;
@group(0) @binding(0) var<storage, read_write> CX: array<u32>;
@group(0) @binding(1) var<storage, read_write> CW: array<u32>;
@group(0) @binding(2) var<storage, read_write> CB: array<u32>;
@group(0) @binding(3) var<storage, read_write> CR: array<u32>;
@group(0) @binding(4) var<storage, read_write> CO: array<u32>;

fn CvDirect_2(l0_gid: vec3<u32>, l1_tid: vec3<u32>) {
  var p3: f32;
  var p4: u32;
  var p5: u32;
  var p6: bool;
  var p7: f32;
  var p8: f32;
  var p9: u32;
  var p10: u32;
  var p11: f32;
  var p12: f32;
  var p13: u32;
  var p14: u32;
  var p15: bool;
  var p16: f32;
  var p17: f32;
  var p18: u32;
  var p19: u32;
  var p20: bool;
  var p21: bool;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var p25: f32;
  var p26: f32;
  var p27: bool;
  var p28: bool;
  var p29: u32;
  var p30: u32;
  var p31: f32;
  var p32: f32;
  var p33: f32;
  var p34: f32;
  var p35: u32;
  var p36: f32;
  var p37: f32;
  var p38: u32;
  var p39: f32;
  var p40: f32;
  var p41: u32;
  var p42: f32;
  var p43: f32;
  var p44: u32;
  var p45: u32;
  var p46: f32;
  var p47: f32;
  var p48: bool;
  var p49: bool;
  var p50: u32;
  var p51: u32;
  var p52: f32;
  var p53: f32;
  var p54: f32;
  var p55: bool;
  var p56: bool;
  var p57: u32;
  var p58: u32;
  var p59: f32;
  var p60: f32;
  var p61: f32;
  var p62: f32;
  var p63: bool;
  var p64: f32;
  var p65: f32;
  var p66: f32;
  var p67: f32;
  var p68: u32;
  var p69: f32;
  var p70: f32;
  var p71: f32;
  var p72: f32;
  var p73: bool;
  var p74: f32;
  var p75: f32;
  var p76: f32;
  var p77: u32;
  var p78: f32;
  var p79: f32;
  var p80: f32;
  var p81: f32;
  var p82: bool;
  var p83: f32;
  var p84: f32;
  var p85: f32;
  var p86: bool;
  var p87: f32;
  var p88: f32;
  var p89: f32;
  var p90: u32;
  var p91: u32;
  var p92: bool;
  var p93: f32;
  var p94: f32;
  var p95: u32;
  var p96: u32;
  var p97: bool;
  var p98: bool;
  var p99: bool;
  var p100: u32;
  var p101: u32;
  var p102: f32;
  var p103: f32;
  var p104: bool;
  var p105: bool;
  var p106: u32;
  var p107: u32;
  var p108: f32;
  var p109: f32;
  var p110: f32;
  var p111: f32;
  var p112: u32;
  var p113: f32;
  var p114: f32;
  var p115: u32;
  var p116: f32;
  var p117: f32;
  var p118: u32;
  var p119: bool;
  var p120: bool;
  var p121: u32;
  var p122: bool;
  var p123: bool;
  var p124: u32;
  var p125: u32;
  var p126: f32;
  var p127: u32;
  var p128: f32;
  var p129: f32;
  var p130: u32;
  var p131: u32;
  var p132: f32;
  var p133: f32;
  var p134: u32;
  var p135: u32;
  var p136: bool;
  var p137: f32;
  var p138: f32;
  var p139: u32;
  var p140: u32;
  var p141: bool;
  var p142: bool;
  var p143: bool;
  var p144: u32;
  var p145: u32;
  var p146: f32;
  var p147: f32;
  var p148: bool;
  var p149: bool;
  var p150: u32;
  var p151: u32;
  var p152: f32;
  var p153: f32;
  var p154: f32;
  var p155: f32;
  var p156: u32;
  var p157: f32;
  var p158: f32;
  var p159: u32;
  var p160: f32;
  var p161: f32;
  var p162: u32;
  var p163: f32;
  var p164: f32;
  var p165: u32;
  var p166: u32;
  var p167: f32;
  var p168: f32;
  var p169: bool;
  var p170: bool;
  var p171: u32;
  var p172: u32;
  var p173: f32;
  var p174: f32;
  var p175: f32;
  var p176: bool;
  var p177: bool;
  var p178: u32;
  var p179: u32;
  var p180: f32;
  var p181: f32;
  var p182: f32;
  var p183: f32;
  var p184: bool;
  var p185: f32;
  var p186: f32;
  var p187: f32;
  var p188: f32;
  var p189: u32;
  var p190: f32;
  var p191: f32;
  var p192: f32;
  var p193: f32;
  var p194: bool;
  var p195: f32;
  var p196: f32;
  var p197: f32;
  var p198: u32;
  var p199: f32;
  var p200: f32;
  var p201: f32;
  var p202: f32;
  var p203: bool;
  var p204: f32;
  var p205: f32;
  var p206: f32;
  var p207: bool;
  var p208: f32;
  var p209: f32;
  var p210: f32;
  var p211: u32;
  var p212: u32;
  var p213: bool;
  var p214: f32;
  var p215: f32;
  var p216: u32;
  var p217: u32;
  var p218: bool;
  var p219: bool;
  var p220: bool;
  var p221: u32;
  var p222: u32;
  var p223: f32;
  var p224: f32;
  var p225: bool;
  var p226: bool;
  var p227: u32;
  var p228: u32;
  var p229: f32;
  var p230: f32;
  var p231: f32;
  var p232: f32;
  var p233: u32;
  var p234: f32;
  var p235: f32;
  var p236: u32;
  var p237: f32;
  var p238: f32;
  var p239: u32;
  var v321: bool;
  var v440: u32;
  var v441: u32;
  var v505: bool;
  var v624: u32;
  var v625: u32;
  var v633: bool;
  var v694: bool;
  var v955: bool;
  var v1074: u32;
  var v1075: u32;
  var v1139: bool;
  var v1258: u32;
  var v1259: u32;
  var v1267: bool;
  var v1328: bool;
  var v1551: u32;
  let v239 = cp[0][3];
  let v240 = l0_gid[1];
  let v241 = v240 * v239;
  let v242 = l0_gid[0];
  let v243 = v241 + v242;
  let v244 = v243 * 256u;
  let v245 = l1_tid[0];
  let v246 = v244 + v245;
  let v247 = cp[0][1];
  let v248 = (v247 == 0u);
  if v248 {
    let v249 = cp[0][0];
    let v250 = (v246 >= v249);
    if v250 {
      return;
    }
    let v251 = cp[6][0];
    let v252 = v251 + v246;
    let v253 = v252 * 4u;
    let v254 = v253 >> 2u;
    let v255 = cp[4][2];
    let v256 = v246 % v255;
    let v257 = v246 / v255;
    let v258 = cp[4][1];
    let v259 = v257 % v258;
    let v260 = v257 / v258;
    let v261 = cp[1][3];
    let v262 = v260 % v261;
    let v263 = v260 / v261;
    let v264 = cp[0][2];
    let v265 = (v264 == 0u);
    if v265 {
      let v266 = cp[1][0];
      let v267 = cp[4][0];
      let v268 = v266 / v267;
      let v269 = v261 / v267;
      let v270 = v262 / v269;
      p163 = 0.0f;
      p164 = 0.0f;
      p165 = 0u;
      p166 = 0u;
      loop {
        let v271 = (p166 < v268);
        if !(v271) {
          break;
        }
        let v272 = cp[5][0];
        let v273 = v263 * v266;
        let v274 = v270 * v268;
        let v275 = v273 + v274;
        let v276 = v275 + p166;
        let v277 = cp[1][1];
        let v278 = v276 * v277;
        let v279 = cp[1][2];
        let v280 = v278 * v279;
        let v281 = v272 + v280;
        let v282 = cp[5][1];
        let v283 = v262 * v268;
        let v284 = v283 + p166;
        let v285 = cp[2][0];
        let v286 = v284 * v285;
        let v287 = cp[2][1];
        let v288 = v286 * v287;
        let v289 = v282 + v288;
        p209 = p163;
        p210 = p164;
        p211 = p165;
        p212 = 0u;
        loop {
          let v290 = (p212 < v285);
          if !(v290) {
            break;
          }
          let v291 = cp[2][2];
          let v292 = v259 * v291;
          let v293 = cp[3][0];
          let v294 = p212 * v293;
          let v295 = v292 + v294;
          let v296 = i32(v295);
          let v297 = cp[3][2];
          let v298 = i32(v297);
          let v299 = v296 - v298;
          let v300 = (v299 < 0i);
          if v300 {
            p213 = v300;
          } else {
            let v301 = i32(v277);
            let v302 = (v299 >= v301);
            p213 = v302;
          }
          if p213 {
            p237 = p209;
            p238 = p210;
            p239 = p211;
            continue;
          }
          p214 = p209;
          p215 = p210;
          p216 = p211;
          p217 = 0u;
          loop {
            let v303 = (p217 < v287);
            if !(v303) {
              break;
            }
            let v304 = cp[2][3];
            let v305 = v256 * v304;
            let v306 = cp[3][1];
            let v307 = p217 * v306;
            let v308 = v305 + v307;
            let v309 = i32(v308);
            let v310 = cp[3][3];
            let v311 = i32(v310);
            let v312 = v309 - v311;
            let v313 = (v312 < 0i);
            if v313 {
              p218 = v313;
            } else {
              let v314 = i32(v279);
              let v315 = (v312 >= v314);
              p218 = v315;
            }
            if p218 {
              p234 = p214;
              p235 = p215;
              p236 = p216;
              continue;
            }
            let v316 = u32(v299);
            let v317 = v316 * v279;
            let v318 = v281 + v317;
            let v319 = u32(v312);
            let v320 = v318 + v319;
            loop {
              v321 = (v247 == 1u);
              if v321 {
                p219 = v321;
              } else {
                let v322 = (v247 == 2u);
                p219 = v322;
              }
              if p219 {
                p221 = 2u;
                break;
              }
              let v323 = (v247 == 6u);
              if v323 {
                p220 = v323;
              } else {
                let v324 = (v247 == 7u);
                p220 = v324;
              }
              if p220 {
                p221 = 1u;
                break;
              }
              let v325 = (v247 == 5u);
              if v325 {
                p221 = 8u;
                break;
              }
              p221 = 4u;
              break;
            }
            loop {
              let v326 = (p221 == 4u);
              if v326 {
                let v327 = v320 * 4u;
                let v328 = v327 >> 2u;
                let v329 = CX[(v328 * 4u) >> 2u];
                p222 = v329;
                break;
              }
              let v330 = (p221 == 2u);
              if v330 {
                let v331 = v320 >> 1u;
                let v332 = v331 * 4u;
                let v333 = v332 >> 2u;
                let v334 = CX[(v333 * 4u) >> 2u];
                let v335 = v320 & 1u;
                let v336 = v335 * 16u;
                let v337 = v336 & 31u;
                let v338 = v334 >> v337;
                let v339 = v338 & 65535u;
                p222 = v339;
                break;
              }
              let v340 = v320 >> 2u;
              let v341 = v340 * 4u;
              let v342 = v341 >> 2u;
              let v343 = CX[(v342 * 4u) >> 2u];
              let v344 = v320 & 3u;
              let v345 = v344 * 8u;
              let v346 = v345 & 31u;
              let v347 = v343 >> v346;
              let v348 = v347 & 255u;
              p222 = v348;
              break;
            }
            loop {
              if v321 {
                loop {
                  let v349 = p222 & 32768u;
                  let v350 = v349 << 16u;
                  let v351 = p222 >> 10u;
                  let v352 = v351 & 31u;
                  let v353 = p222 & 1023u;
                  let v354 = (v352 == 31u);
                  if v354 {
                    let v355 = v350 | 2139095040u;
                    let v356 = v353 << 13u;
                    let v357 = v355 | v356;
                    let v358 = bitcast<f32>(v357);
                    p223 = v358;
                    break;
                  }
                  let v359 = (v352 == 0u);
                  if v359 {
                    let v360 = (v353 == 0u);
                    if v360 {
                      let v361 = bitcast<f32>(v350);
                      p223 = v361;
                      break;
                    }
                    let v362 = f32(v353);
                    let v363 = v362 * 5.9604645E-8f;
                    let v364 = bitcast<u32>(v363);
                    let v365 = v364 | v350;
                    let v366 = bitcast<f32>(v365);
                    p223 = v366;
                    break;
                  }
                  let v367 = v352 + 112u;
                  let v368 = v367 << 23u;
                  let v369 = v350 | v368;
                  let v370 = v353 << 13u;
                  let v371 = v369 | v370;
                  let v372 = bitcast<f32>(v371);
                  p223 = v372;
                  break;
                }
                p224 = p223;
                break;
              }
              let v373 = (v247 == 2u);
              if v373 {
                let v374 = p222 << 16u;
                let v375 = bitcast<f32>(v374);
                p224 = v375;
                break;
              }
              let v376 = bitcast<f32>(p222);
              p224 = v376;
              break;
            }
            let v377 = p212 * v287;
            let v378 = v289 + v377;
            let v379 = v378 + p217;
            loop {
              if v321 {
                p225 = v321;
              } else {
                let v380 = (v247 == 2u);
                p225 = v380;
              }
              if p225 {
                p227 = 2u;
                break;
              }
              let v381 = (v247 == 6u);
              if v381 {
                p226 = v381;
              } else {
                let v382 = (v247 == 7u);
                p226 = v382;
              }
              if p226 {
                p227 = 1u;
                break;
              }
              let v383 = (v247 == 5u);
              if v383 {
                p227 = 8u;
                break;
              }
              p227 = 4u;
              break;
            }
            loop {
              let v384 = (p227 == 4u);
              if v384 {
                let v385 = v379 * 4u;
                let v386 = v385 >> 2u;
                let v387 = CW[(v386 * 4u) >> 2u];
                p228 = v387;
                break;
              }
              let v388 = (p227 == 2u);
              if v388 {
                let v389 = v379 >> 1u;
                let v390 = v389 * 4u;
                let v391 = v390 >> 2u;
                let v392 = CW[(v391 * 4u) >> 2u];
                let v393 = v379 & 1u;
                let v394 = v393 * 16u;
                let v395 = v394 & 31u;
                let v396 = v392 >> v395;
                let v397 = v396 & 65535u;
                p228 = v397;
                break;
              }
              let v398 = v379 >> 2u;
              let v399 = v398 * 4u;
              let v400 = v399 >> 2u;
              let v401 = CW[(v400 * 4u) >> 2u];
              let v402 = v379 & 3u;
              let v403 = v402 * 8u;
              let v404 = v403 & 31u;
              let v405 = v401 >> v404;
              let v406 = v405 & 255u;
              p228 = v406;
              break;
            }
            loop {
              if v321 {
                loop {
                  let v407 = p228 & 32768u;
                  let v408 = v407 << 16u;
                  let v409 = p228 >> 10u;
                  let v410 = v409 & 31u;
                  let v411 = p228 & 1023u;
                  let v412 = (v410 == 31u);
                  if v412 {
                    let v413 = v408 | 2139095040u;
                    let v414 = v411 << 13u;
                    let v415 = v413 | v414;
                    let v416 = bitcast<f32>(v415);
                    p229 = v416;
                    break;
                  }
                  let v417 = (v410 == 0u);
                  if v417 {
                    let v418 = (v411 == 0u);
                    if v418 {
                      let v419 = bitcast<f32>(v408);
                      p229 = v419;
                      break;
                    }
                    let v420 = f32(v411);
                    let v421 = v420 * 5.9604645E-8f;
                    let v422 = bitcast<u32>(v421);
                    let v423 = v422 | v408;
                    let v424 = bitcast<f32>(v423);
                    p229 = v424;
                    break;
                  }
                  let v425 = v410 + 112u;
                  let v426 = v425 << 23u;
                  let v427 = v408 | v426;
                  let v428 = v411 << 13u;
                  let v429 = v427 | v428;
                  let v430 = bitcast<f32>(v429);
                  p229 = v430;
                  break;
                }
                p230 = p229;
                break;
              }
              let v431 = (v247 == 2u);
              if v431 {
                let v432 = p228 << 16u;
                let v433 = bitcast<f32>(v432);
                p230 = v433;
                break;
              }
              let v434 = bitcast<f32>(p228);
              p230 = v434;
              break;
            }
            let v435 = p224 * p230;
            let v436 = p215 + v435;
            let v437 = p216 + 1u;
            let v438 = (v437 == 32u);
            if v438 {
              let v439 = p214 + v436;
              p231 = v439;
              p232 = 0.0f;
              p233 = 0u;
            } else {
              p231 = p214;
              p232 = v436;
              p233 = v437;
            }
            p234 = p231;
            p235 = p232;
            p236 = p233;
            continuing {
              v440 = p217 + 1u;
              p214 = p234;
              p215 = p235;
              p216 = p236;
              p217 = v440;
            }
          }
          p237 = p214;
          p238 = p215;
          p239 = p216;
          continuing {
            v441 = p212 + 1u;
            p209 = p237;
            p210 = p238;
            p211 = p239;
            p212 = v441;
          }
        }
        continuing {
          let v442 = p166 + 1u;
          p163 = p209;
          p164 = p210;
          p165 = p211;
          p166 = v442;
        }
      }
      p167 = p163;
      p168 = p164;
    } else {
      let v443 = cp[1][0];
      let v444 = cp[4][0];
      let v445 = v443 / v444;
      let v446 = v261 / v444;
      let v447 = v262 / v446;
      let v448 = v262 % v446;
      p128 = 0.0f;
      p129 = 0.0f;
      p130 = 0u;
      p131 = 0u;
      loop {
        let v449 = (p131 < v445);
        if !(v449) {
          break;
        }
        let v450 = v447 * v445;
        let v451 = v450 + p131;
        let v452 = cp[5][0];
        let v453 = v263 * v443;
        let v454 = v453 + v451;
        let v455 = cp[1][1];
        let v456 = v454 * v455;
        let v457 = cp[1][2];
        let v458 = v456 * v457;
        let v459 = v452 + v458;
        let v460 = cp[5][1];
        let v461 = v451 * v446;
        let v462 = v461 + v448;
        let v463 = cp[2][0];
        let v464 = v462 * v463;
        let v465 = cp[2][1];
        let v466 = v464 * v465;
        let v467 = v460 + v466;
        p132 = p128;
        p133 = p129;
        p134 = p130;
        p135 = 0u;
        loop {
          let v468 = (p135 < v463);
          if !(v468) {
            break;
          }
          let v469 = cp[3][2];
          let v470 = v259 + v469;
          let v471 = i32(v470);
          let v472 = cp[3][0];
          let v473 = p135 * v472;
          let v474 = i32(v473);
          let v475 = v471 - v474;
          let v476 = (v475 < 0i);
          if v476 {
            p136 = v476;
          } else {
            let v477 = u32(v475);
            let v478 = cp[2][2];
            let v479 = v477 % v478;
            let v480 = (v479 != 0u);
            p136 = v480;
          }
          if p136 {
            p160 = p132;
            p161 = p133;
            p162 = p134;
            continue;
          }
          let v481 = u32(v475);
          let v482 = cp[2][2];
          let v483 = v481 / v482;
          let v484 = (v483 >= v455);
          if v484 {
            p160 = p132;
            p161 = p133;
            p162 = p134;
            continue;
          }
          p137 = p132;
          p138 = p133;
          p139 = p134;
          p140 = 0u;
          loop {
            let v485 = (p140 < v465);
            if !(v485) {
              break;
            }
            let v486 = cp[3][3];
            let v487 = v256 + v486;
            let v488 = i32(v487);
            let v489 = cp[3][1];
            let v490 = p140 * v489;
            let v491 = i32(v490);
            let v492 = v488 - v491;
            let v493 = (v492 < 0i);
            if v493 {
              p141 = v493;
            } else {
              let v494 = u32(v492);
              let v495 = cp[2][3];
              let v496 = v494 % v495;
              let v497 = (v496 != 0u);
              p141 = v497;
            }
            if p141 {
              p157 = p137;
              p158 = p138;
              p159 = p139;
              continue;
            }
            let v498 = u32(v492);
            let v499 = cp[2][3];
            let v500 = v498 / v499;
            let v501 = (v500 >= v457);
            if v501 {
              p157 = p137;
              p158 = p138;
              p159 = p139;
              continue;
            }
            let v502 = v483 * v457;
            let v503 = v459 + v502;
            let v504 = v503 + v500;
            loop {
              v505 = (v247 == 1u);
              if v505 {
                p142 = v505;
              } else {
                let v506 = (v247 == 2u);
                p142 = v506;
              }
              if p142 {
                p144 = 2u;
                break;
              }
              let v507 = (v247 == 6u);
              if v507 {
                p143 = v507;
              } else {
                let v508 = (v247 == 7u);
                p143 = v508;
              }
              if p143 {
                p144 = 1u;
                break;
              }
              let v509 = (v247 == 5u);
              if v509 {
                p144 = 8u;
                break;
              }
              p144 = 4u;
              break;
            }
            loop {
              let v510 = (p144 == 4u);
              if v510 {
                let v511 = v504 * 4u;
                let v512 = v511 >> 2u;
                let v513 = CX[(v512 * 4u) >> 2u];
                p145 = v513;
                break;
              }
              let v514 = (p144 == 2u);
              if v514 {
                let v515 = v504 >> 1u;
                let v516 = v515 * 4u;
                let v517 = v516 >> 2u;
                let v518 = CX[(v517 * 4u) >> 2u];
                let v519 = v504 & 1u;
                let v520 = v519 * 16u;
                let v521 = v520 & 31u;
                let v522 = v518 >> v521;
                let v523 = v522 & 65535u;
                p145 = v523;
                break;
              }
              let v524 = v504 >> 2u;
              let v525 = v524 * 4u;
              let v526 = v525 >> 2u;
              let v527 = CX[(v526 * 4u) >> 2u];
              let v528 = v504 & 3u;
              let v529 = v528 * 8u;
              let v530 = v529 & 31u;
              let v531 = v527 >> v530;
              let v532 = v531 & 255u;
              p145 = v532;
              break;
            }
            loop {
              if v505 {
                loop {
                  let v533 = p145 & 32768u;
                  let v534 = v533 << 16u;
                  let v535 = p145 >> 10u;
                  let v536 = v535 & 31u;
                  let v537 = p145 & 1023u;
                  let v538 = (v536 == 31u);
                  if v538 {
                    let v539 = v534 | 2139095040u;
                    let v540 = v537 << 13u;
                    let v541 = v539 | v540;
                    let v542 = bitcast<f32>(v541);
                    p146 = v542;
                    break;
                  }
                  let v543 = (v536 == 0u);
                  if v543 {
                    let v544 = (v537 == 0u);
                    if v544 {
                      let v545 = bitcast<f32>(v534);
                      p146 = v545;
                      break;
                    }
                    let v546 = f32(v537);
                    let v547 = v546 * 5.9604645E-8f;
                    let v548 = bitcast<u32>(v547);
                    let v549 = v548 | v534;
                    let v550 = bitcast<f32>(v549);
                    p146 = v550;
                    break;
                  }
                  let v551 = v536 + 112u;
                  let v552 = v551 << 23u;
                  let v553 = v534 | v552;
                  let v554 = v537 << 13u;
                  let v555 = v553 | v554;
                  let v556 = bitcast<f32>(v555);
                  p146 = v556;
                  break;
                }
                p147 = p146;
                break;
              }
              let v557 = (v247 == 2u);
              if v557 {
                let v558 = p145 << 16u;
                let v559 = bitcast<f32>(v558);
                p147 = v559;
                break;
              }
              let v560 = bitcast<f32>(p145);
              p147 = v560;
              break;
            }
            let v561 = p135 * v465;
            let v562 = v467 + v561;
            let v563 = v562 + p140;
            loop {
              if v505 {
                p148 = v505;
              } else {
                let v564 = (v247 == 2u);
                p148 = v564;
              }
              if p148 {
                p150 = 2u;
                break;
              }
              let v565 = (v247 == 6u);
              if v565 {
                p149 = v565;
              } else {
                let v566 = (v247 == 7u);
                p149 = v566;
              }
              if p149 {
                p150 = 1u;
                break;
              }
              let v567 = (v247 == 5u);
              if v567 {
                p150 = 8u;
                break;
              }
              p150 = 4u;
              break;
            }
            loop {
              let v568 = (p150 == 4u);
              if v568 {
                let v569 = v563 * 4u;
                let v570 = v569 >> 2u;
                let v571 = CW[(v570 * 4u) >> 2u];
                p151 = v571;
                break;
              }
              let v572 = (p150 == 2u);
              if v572 {
                let v573 = v563 >> 1u;
                let v574 = v573 * 4u;
                let v575 = v574 >> 2u;
                let v576 = CW[(v575 * 4u) >> 2u];
                let v577 = v563 & 1u;
                let v578 = v577 * 16u;
                let v579 = v578 & 31u;
                let v580 = v576 >> v579;
                let v581 = v580 & 65535u;
                p151 = v581;
                break;
              }
              let v582 = v563 >> 2u;
              let v583 = v582 * 4u;
              let v584 = v583 >> 2u;
              let v585 = CW[(v584 * 4u) >> 2u];
              let v586 = v563 & 3u;
              let v587 = v586 * 8u;
              let v588 = v587 & 31u;
              let v589 = v585 >> v588;
              let v590 = v589 & 255u;
              p151 = v590;
              break;
            }
            loop {
              if v505 {
                loop {
                  let v591 = p151 & 32768u;
                  let v592 = v591 << 16u;
                  let v593 = p151 >> 10u;
                  let v594 = v593 & 31u;
                  let v595 = p151 & 1023u;
                  let v596 = (v594 == 31u);
                  if v596 {
                    let v597 = v592 | 2139095040u;
                    let v598 = v595 << 13u;
                    let v599 = v597 | v598;
                    let v600 = bitcast<f32>(v599);
                    p152 = v600;
                    break;
                  }
                  let v601 = (v594 == 0u);
                  if v601 {
                    let v602 = (v595 == 0u);
                    if v602 {
                      let v603 = bitcast<f32>(v592);
                      p152 = v603;
                      break;
                    }
                    let v604 = f32(v595);
                    let v605 = v604 * 5.9604645E-8f;
                    let v606 = bitcast<u32>(v605);
                    let v607 = v606 | v592;
                    let v608 = bitcast<f32>(v607);
                    p152 = v608;
                    break;
                  }
                  let v609 = v594 + 112u;
                  let v610 = v609 << 23u;
                  let v611 = v592 | v610;
                  let v612 = v595 << 13u;
                  let v613 = v611 | v612;
                  let v614 = bitcast<f32>(v613);
                  p152 = v614;
                  break;
                }
                p153 = p152;
                break;
              }
              let v615 = (v247 == 2u);
              if v615 {
                let v616 = p151 << 16u;
                let v617 = bitcast<f32>(v616);
                p153 = v617;
                break;
              }
              let v618 = bitcast<f32>(p151);
              p153 = v618;
              break;
            }
            let v619 = p147 * p153;
            let v620 = p138 + v619;
            let v621 = p139 + 1u;
            let v622 = (v621 == 32u);
            if v622 {
              let v623 = p137 + v620;
              p154 = v623;
              p155 = 0.0f;
              p156 = 0u;
            } else {
              p154 = p137;
              p155 = v620;
              p156 = v621;
            }
            p157 = p154;
            p158 = p155;
            p159 = p156;
            continuing {
              v624 = p140 + 1u;
              p137 = p157;
              p138 = p158;
              p139 = p159;
              p140 = v624;
            }
          }
          p160 = p137;
          p161 = p138;
          p162 = p139;
          continuing {
            v625 = p135 + 1u;
            p132 = p160;
            p133 = p161;
            p134 = p162;
            p135 = v625;
          }
        }
        continuing {
          let v626 = p131 + 1u;
          p128 = p132;
          p129 = p133;
          p130 = p134;
          p131 = v626;
        }
      }
      p167 = p128;
      p168 = p129;
    }
    let v627 = p167 + p168;
    let v628 = cp[7][0];
    let v629 = v628 & 1u;
    let v630 = (v629 != 0u);
    if v630 {
      let v631 = cp[5][2];
      let v632 = v631 + v262;
      loop {
        v633 = (v247 == 1u);
        if v633 {
          p169 = v633;
        } else {
          let v634 = (v247 == 2u);
          p169 = v634;
        }
        if p169 {
          p171 = 2u;
          break;
        }
        let v635 = (v247 == 6u);
        if v635 {
          p170 = v635;
        } else {
          let v636 = (v247 == 7u);
          p170 = v636;
        }
        if p170 {
          p171 = 1u;
          break;
        }
        let v637 = (v247 == 5u);
        if v637 {
          p171 = 8u;
          break;
        }
        p171 = 4u;
        break;
      }
      loop {
        let v638 = (p171 == 4u);
        if v638 {
          let v639 = v632 * 4u;
          let v640 = v639 >> 2u;
          let v641 = CB[(v640 * 4u) >> 2u];
          p172 = v641;
          break;
        }
        let v642 = (p171 == 2u);
        if v642 {
          let v643 = v632 >> 1u;
          let v644 = v643 * 4u;
          let v645 = v644 >> 2u;
          let v646 = CB[(v645 * 4u) >> 2u];
          let v647 = v632 & 1u;
          let v648 = v647 * 16u;
          let v649 = v648 & 31u;
          let v650 = v646 >> v649;
          let v651 = v650 & 65535u;
          p172 = v651;
          break;
        }
        let v652 = v632 >> 2u;
        let v653 = v652 * 4u;
        let v654 = v653 >> 2u;
        let v655 = CB[(v654 * 4u) >> 2u];
        let v656 = v632 & 3u;
        let v657 = v656 * 8u;
        let v658 = v657 & 31u;
        let v659 = v655 >> v658;
        let v660 = v659 & 255u;
        p172 = v660;
        break;
      }
      loop {
        if v633 {
          loop {
            let v661 = p172 & 32768u;
            let v662 = v661 << 16u;
            let v663 = p172 >> 10u;
            let v664 = v663 & 31u;
            let v665 = p172 & 1023u;
            let v666 = (v664 == 31u);
            if v666 {
              let v667 = v662 | 2139095040u;
              let v668 = v665 << 13u;
              let v669 = v667 | v668;
              let v670 = bitcast<f32>(v669);
              p173 = v670;
              break;
            }
            let v671 = (v664 == 0u);
            if v671 {
              let v672 = (v665 == 0u);
              if v672 {
                let v673 = bitcast<f32>(v662);
                p173 = v673;
                break;
              }
              let v674 = f32(v665);
              let v675 = v674 * 5.9604645E-8f;
              let v676 = bitcast<u32>(v675);
              let v677 = v676 | v662;
              let v678 = bitcast<f32>(v677);
              p173 = v678;
              break;
            }
            let v679 = v664 + 112u;
            let v680 = v679 << 23u;
            let v681 = v662 | v680;
            let v682 = v665 << 13u;
            let v683 = v681 | v682;
            let v684 = bitcast<f32>(v683);
            p173 = v684;
            break;
          }
          p174 = p173;
          break;
        }
        let v685 = (v247 == 2u);
        if v685 {
          let v686 = p172 << 16u;
          let v687 = bitcast<f32>(v686);
          p174 = v687;
          break;
        }
        let v688 = bitcast<f32>(p172);
        p174 = v688;
        break;
      }
      let v689 = v627 + p174;
      p175 = v689;
    } else {
      p175 = v627;
    }
    let v690 = v628 & 2u;
    let v691 = (v690 != 0u);
    if v691 {
      let v692 = cp[5][3];
      let v693 = v692 + v246;
      loop {
        v694 = (v247 == 1u);
        if v694 {
          p176 = v694;
        } else {
          let v695 = (v247 == 2u);
          p176 = v695;
        }
        if p176 {
          p178 = 2u;
          break;
        }
        let v696 = (v247 == 6u);
        if v696 {
          p177 = v696;
        } else {
          let v697 = (v247 == 7u);
          p177 = v697;
        }
        if p177 {
          p178 = 1u;
          break;
        }
        let v698 = (v247 == 5u);
        if v698 {
          p178 = 8u;
          break;
        }
        p178 = 4u;
        break;
      }
      loop {
        let v699 = (p178 == 4u);
        if v699 {
          let v700 = v693 * 4u;
          let v701 = v700 >> 2u;
          let v702 = CR[(v701 * 4u) >> 2u];
          p179 = v702;
          break;
        }
        let v703 = (p178 == 2u);
        if v703 {
          let v704 = v693 >> 1u;
          let v705 = v704 * 4u;
          let v706 = v705 >> 2u;
          let v707 = CR[(v706 * 4u) >> 2u];
          let v708 = v693 & 1u;
          let v709 = v708 * 16u;
          let v710 = v709 & 31u;
          let v711 = v707 >> v710;
          let v712 = v711 & 65535u;
          p179 = v712;
          break;
        }
        let v713 = v693 >> 2u;
        let v714 = v713 * 4u;
        let v715 = v714 >> 2u;
        let v716 = CR[(v715 * 4u) >> 2u];
        let v717 = v693 & 3u;
        let v718 = v717 * 8u;
        let v719 = v718 & 31u;
        let v720 = v716 >> v719;
        let v721 = v720 & 255u;
        p179 = v721;
        break;
      }
      loop {
        if v694 {
          loop {
            let v722 = p179 & 32768u;
            let v723 = v722 << 16u;
            let v724 = p179 >> 10u;
            let v725 = v724 & 31u;
            let v726 = p179 & 1023u;
            let v727 = (v725 == 31u);
            if v727 {
              let v728 = v723 | 2139095040u;
              let v729 = v726 << 13u;
              let v730 = v728 | v729;
              let v731 = bitcast<f32>(v730);
              p180 = v731;
              break;
            }
            let v732 = (v725 == 0u);
            if v732 {
              let v733 = (v726 == 0u);
              if v733 {
                let v734 = bitcast<f32>(v723);
                p180 = v734;
                break;
              }
              let v735 = f32(v726);
              let v736 = v735 * 5.9604645E-8f;
              let v737 = bitcast<u32>(v736);
              let v738 = v737 | v723;
              let v739 = bitcast<f32>(v738);
              p180 = v739;
              break;
            }
            let v740 = v725 + 112u;
            let v741 = v740 << 23u;
            let v742 = v723 | v741;
            let v743 = v726 << 13u;
            let v744 = v742 | v743;
            let v745 = bitcast<f32>(v744);
            p180 = v745;
            break;
          }
          p181 = p180;
          break;
        }
        let v746 = (v247 == 2u);
        if v746 {
          let v747 = p179 << 16u;
          let v748 = bitcast<f32>(v747);
          p181 = v748;
          break;
        }
        let v749 = bitcast<f32>(p179);
        p181 = v749;
        break;
      }
      let v750 = p175 + p181;
      p182 = v750;
    } else {
      p182 = p175;
    }
    let v751 = cp[6][1];
    let v752 = bitcast<f32>(cp[6][2]);
    let v753 = bitcast<f32>(cp[6][3]);
    loop {
      switch v751 {
        case 1u: {
          let v754 = bitcast<u32>(p182);
          let v755 = v754 ^ 2147483648u;
          let v756 = bitcast<f32>(v755);
          p206 = v756;
          p207 = true;
        }
        case 2u: {
          let v757 = bitcast<u32>(p182);
          let v758 = v757 & 2147483647u;
          let v759 = bitcast<f32>(v758);
          p206 = v759;
          p207 = true;
        }
        case 3u: {
          let v760 = sqrt(p182);
          p206 = v760;
          p207 = true;
        }
        case 4u: {
          let v761 = 1.0f / p182;
          p206 = v761;
          p207 = true;
        }
        case 5u: {
          let v762 = exp(p182);
          p206 = v762;
          p207 = true;
        }
        case 6u: {
          let v763 = log(p182);
          p206 = v763;
          p207 = true;
        }
        case 7u: {
          let v764 = abs(p182);
          let v765 = min(v764, 20.0f);
          let v766 = -2.0f * v765;
          let v767 = exp(v766);
          let v768 = 1.0f - v767;
          let v769 = 1.0f + v767;
          let v770 = v768 / v769;
          let v771 = (p182 < 0.0f);
          if v771 {
            let v772 = -v770;
            p205 = v772;
          } else {
            let v773 = bitcast<u32>(p182);
            let v774 = v773 & 2139095040u;
            let v775 = (v774 == 2139095040u);
            if v775 {
              let v776 = v773 & 8388607u;
              let v777 = (v776 != 0u);
              p203 = v777;
            } else {
              p203 = v775;
            }
            if p203 {
              p204 = p182;
            } else {
              p204 = v770;
            }
            p205 = p204;
          }
          p206 = p205;
          p207 = true;
        }
        case 8u: {
          loop {
            let v778 = abs(p182);
            let v779 = (v778 >= 3.9f);
            if v779 {
              let v780 = (p182 < 0.0f);
              if v780 {
                p201 = -1.0f;
              } else {
                p201 = 1.0f;
              }
              p202 = p201;
              break;
            }
            let v781 = v778 * v778;
            let v782 = 2.0f * v781;
            p196 = v778;
            p197 = v778;
            p198 = 0u;
            loop {
              let v783 = (p198 < 80u);
              if !(v783) {
                p199 = p197;
                break;
              }
              let v784 = p196 * v782;
              let v785 = kErfInv[p198];
              let v786 = v784 * v785;
              let v787 = p197 + v786;
              let v788 = v787 * 1E-8f;
              let v789 = (v786 < v788);
              if v789 {
                p199 = v787;
                break;
              }
              continuing {
                let v790 = p198 + 1u;
                p196 = v786;
                p197 = v787;
                p198 = v790;
              }
            }
            let v791 = -v781;
            let v792 = exp(v791);
            let v793 = 1.1283792f * v792;
            let v794 = v793 * p199;
            let v795 = (p182 < 0.0f);
            if v795 {
              let v796 = -v794;
              p200 = v796;
            } else {
              p200 = v794;
            }
            p202 = p200;
            break;
          }
          p206 = p202;
          p207 = true;
        }
        case 9u: {
          let v797 = -p182;
          let v798 = exp(v797);
          let v799 = 1.0f + v798;
          let v800 = 1.0f / v799;
          p206 = v800;
          p207 = true;
        }
        case 10u: {
          let v801 = bitcast<u32>(p182);
          let v802 = v801 & 2139095040u;
          let v803 = (v802 == 2139095040u);
          if v803 {
            let v804 = v801 & 8388607u;
            let v805 = (v804 != 0u);
            p194 = v805;
          } else {
            p194 = v803;
          }
          if p194 {
            p195 = p182;
          } else {
            let v806 = max(p182, 0.0f);
            p195 = v806;
          }
          p206 = p195;
          p207 = true;
        }
        case 11u: {
          let v807 = p182 * 0.70710677f;
          loop {
            let v808 = abs(v807);
            let v809 = (v808 >= 3.9f);
            if v809 {
              let v810 = (v807 < 0.0f);
              if v810 {
                p192 = -1.0f;
              } else {
                p192 = 1.0f;
              }
              p193 = p192;
              break;
            }
            let v811 = v808 * v808;
            let v812 = 2.0f * v811;
            p187 = v808;
            p188 = v808;
            p189 = 0u;
            loop {
              let v813 = (p189 < 80u);
              if !(v813) {
                p190 = p188;
                break;
              }
              let v814 = p187 * v812;
              let v815 = kErfInv[p189];
              let v816 = v814 * v815;
              let v817 = p188 + v816;
              let v818 = v817 * 1E-8f;
              let v819 = (v816 < v818);
              if v819 {
                p190 = v817;
                break;
              }
              continuing {
                let v820 = p189 + 1u;
                p187 = v816;
                p188 = v817;
                p189 = v820;
              }
            }
            let v821 = -v811;
            let v822 = exp(v821);
            let v823 = 1.1283792f * v822;
            let v824 = v823 * p190;
            let v825 = (v807 < 0.0f);
            if v825 {
              let v826 = -v824;
              p191 = v826;
            } else {
              p191 = v824;
            }
            p193 = p191;
            break;
          }
          let v827 = 1.0f + p193;
          let v828 = p182 * 0.5f;
          let v829 = v828 * v827;
          p206 = v829;
          p207 = true;
        }
        case 12u: {
          let v830 = p182 * p182;
          let v831 = v830 * p182;
          let v832 = 0.044715f * v831;
          let v833 = p182 + v832;
          let v834 = 0.7978846f * v833;
          let v835 = abs(v834);
          let v836 = min(v835, 20.0f);
          let v837 = -2.0f * v836;
          let v838 = exp(v837);
          let v839 = 1.0f - v838;
          let v840 = 1.0f + v838;
          let v841 = v839 / v840;
          let v842 = (v834 < 0.0f);
          if v842 {
            let v843 = -v841;
            p186 = v843;
          } else {
            let v844 = bitcast<u32>(v834);
            let v845 = v844 & 2139095040u;
            let v846 = (v845 == 2139095040u);
            if v846 {
              let v847 = v844 & 8388607u;
              let v848 = (v847 != 0u);
              p184 = v848;
            } else {
              p184 = v846;
            }
            if p184 {
              p185 = v834;
            } else {
              p185 = v841;
            }
            p186 = p185;
          }
          let v849 = 1.0f + p186;
          let v850 = 0.5f * p182;
          let v851 = v850 * v849;
          p206 = v851;
          p207 = true;
        }
        case 13u: {
          let v852 = -p182;
          let v853 = exp(v852);
          let v854 = 1.0f + v853;
          let v855 = p182 / v854;
          p206 = v855;
          p207 = true;
        }
        case 14u: {
          let v856 = v752 * p182;
          let v857 = v856 + v753;
          let v858 = min(1.0f, v857);
          let v859 = max(0.0f, v858);
          p206 = v859;
          p207 = true;
        }
        case 15u: {
          let v860 = p182 / 6.0f;
          let v861 = v860 + 0.5f;
          let v862 = min(1.0f, v861);
          let v863 = max(0.0f, v862);
          let v864 = p182 * v863;
          p206 = v864;
          p207 = true;
        }
        case 16u: {
          let v865 = max(p182, v752);
          let v866 = min(v865, v753);
          p206 = v866;
          p207 = true;
        }
        case 17u: {
          let v867 = (p182 >= 0.0f);
          if v867 {
            p183 = p182;
          } else {
            let v868 = v752 * p182;
            p183 = v868;
          }
          p206 = p183;
          p207 = true;
        }
        default: {
          p206 = f32();
          p207 = false;
        }
      }
      if p207 {
        p208 = p206;
        break;
      }
      p208 = p182;
      break;
    }
    let v869 = bitcast<u32>(p208);
    CO[(v254 * 4u) >> 2u] = v869;
    return;
  }
  let v870 = cp[6][0];
  let v871 = v870 / 2u;
  let v872 = v246 + v871;
  let v873 = v872 * 2u;
  let v874 = cp[0][0];
  let v875 = v870 + v874;
  let v876 = (v873 >= v875);
  if v876 {
    return;
  }
  let v877 = v872 * 4u;
  let v878 = v877 >> 2u;
  let v879 = CO[(v878 * 4u) >> 2u];
  p3 = f32();
  p4 = v879;
  p5 = 0u;
  loop {
    let v880 = (p5 < 2u);
    if !(v880) {
      break;
    }
    let v881 = v873 + p5;
    let v882 = i32(v881);
    let v883 = i32(v870);
    let v884 = v882 - v883;
    let v885 = (v884 < 0i);
    if v885 {
      p6 = v885;
    } else {
      let v886 = i32(v874);
      let v887 = (v884 >= v886);
      p6 = v887;
    }
    if p6 {
      p126 = p3;
      p127 = p4;
      continue;
    }
    let v888 = u32(v884);
    let v889 = cp[4][2];
    let v890 = v888 % v889;
    let v891 = v888 / v889;
    let v892 = cp[4][1];
    let v893 = v891 % v892;
    let v894 = v891 / v892;
    let v895 = cp[1][3];
    let v896 = v894 % v895;
    let v897 = v894 / v895;
    let v898 = cp[0][2];
    let v899 = (v898 == 0u);
    if v899 {
      let v900 = cp[1][0];
      let v901 = cp[4][0];
      let v902 = v900 / v901;
      let v903 = v895 / v901;
      let v904 = v896 / v903;
      p42 = 0.0f;
      p43 = 0.0f;
      p44 = 0u;
      p45 = 0u;
      loop {
        let v905 = (p45 < v902);
        if !(v905) {
          break;
        }
        let v906 = cp[5][0];
        let v907 = v897 * v900;
        let v908 = v904 * v902;
        let v909 = v907 + v908;
        let v910 = v909 + p45;
        let v911 = cp[1][1];
        let v912 = v910 * v911;
        let v913 = cp[1][2];
        let v914 = v912 * v913;
        let v915 = v906 + v914;
        let v916 = cp[5][1];
        let v917 = v896 * v902;
        let v918 = v917 + p45;
        let v919 = cp[2][0];
        let v920 = v918 * v919;
        let v921 = cp[2][1];
        let v922 = v920 * v921;
        let v923 = v916 + v922;
        p88 = p42;
        p89 = p43;
        p90 = p44;
        p91 = 0u;
        loop {
          let v924 = (p91 < v919);
          if !(v924) {
            break;
          }
          let v925 = cp[2][2];
          let v926 = v893 * v925;
          let v927 = cp[3][0];
          let v928 = p91 * v927;
          let v929 = v926 + v928;
          let v930 = i32(v929);
          let v931 = cp[3][2];
          let v932 = i32(v931);
          let v933 = v930 - v932;
          let v934 = (v933 < 0i);
          if v934 {
            p92 = v934;
          } else {
            let v935 = i32(v911);
            let v936 = (v933 >= v935);
            p92 = v936;
          }
          if p92 {
            p116 = p88;
            p117 = p89;
            p118 = p90;
            continue;
          }
          p93 = p88;
          p94 = p89;
          p95 = p90;
          p96 = 0u;
          loop {
            let v937 = (p96 < v921);
            if !(v937) {
              break;
            }
            let v938 = cp[2][3];
            let v939 = v890 * v938;
            let v940 = cp[3][1];
            let v941 = p96 * v940;
            let v942 = v939 + v941;
            let v943 = i32(v942);
            let v944 = cp[3][3];
            let v945 = i32(v944);
            let v946 = v943 - v945;
            let v947 = (v946 < 0i);
            if v947 {
              p97 = v947;
            } else {
              let v948 = i32(v913);
              let v949 = (v946 >= v948);
              p97 = v949;
            }
            if p97 {
              p113 = p93;
              p114 = p94;
              p115 = p95;
              continue;
            }
            let v950 = u32(v933);
            let v951 = v950 * v913;
            let v952 = v915 + v951;
            let v953 = u32(v946);
            let v954 = v952 + v953;
            loop {
              v955 = (v247 == 1u);
              if v955 {
                p98 = v955;
              } else {
                let v956 = (v247 == 2u);
                p98 = v956;
              }
              if p98 {
                p100 = 2u;
                break;
              }
              let v957 = (v247 == 6u);
              if v957 {
                p99 = v957;
              } else {
                let v958 = (v247 == 7u);
                p99 = v958;
              }
              if p99 {
                p100 = 1u;
                break;
              }
              let v959 = (v247 == 5u);
              if v959 {
                p100 = 8u;
                break;
              }
              p100 = 4u;
              break;
            }
            loop {
              let v960 = (p100 == 4u);
              if v960 {
                let v961 = v954 * 4u;
                let v962 = v961 >> 2u;
                let v963 = CX[(v962 * 4u) >> 2u];
                p101 = v963;
                break;
              }
              let v964 = (p100 == 2u);
              if v964 {
                let v965 = v954 >> 1u;
                let v966 = v965 * 4u;
                let v967 = v966 >> 2u;
                let v968 = CX[(v967 * 4u) >> 2u];
                let v969 = v954 & 1u;
                let v970 = v969 * 16u;
                let v971 = v970 & 31u;
                let v972 = v968 >> v971;
                let v973 = v972 & 65535u;
                p101 = v973;
                break;
              }
              let v974 = v954 >> 2u;
              let v975 = v974 * 4u;
              let v976 = v975 >> 2u;
              let v977 = CX[(v976 * 4u) >> 2u];
              let v978 = v954 & 3u;
              let v979 = v978 * 8u;
              let v980 = v979 & 31u;
              let v981 = v977 >> v980;
              let v982 = v981 & 255u;
              p101 = v982;
              break;
            }
            loop {
              if v955 {
                loop {
                  let v983 = p101 & 32768u;
                  let v984 = v983 << 16u;
                  let v985 = p101 >> 10u;
                  let v986 = v985 & 31u;
                  let v987 = p101 & 1023u;
                  let v988 = (v986 == 31u);
                  if v988 {
                    let v989 = v984 | 2139095040u;
                    let v990 = v987 << 13u;
                    let v991 = v989 | v990;
                    let v992 = bitcast<f32>(v991);
                    p102 = v992;
                    break;
                  }
                  let v993 = (v986 == 0u);
                  if v993 {
                    let v994 = (v987 == 0u);
                    if v994 {
                      let v995 = bitcast<f32>(v984);
                      p102 = v995;
                      break;
                    }
                    let v996 = f32(v987);
                    let v997 = v996 * 5.9604645E-8f;
                    let v998 = bitcast<u32>(v997);
                    let v999 = v998 | v984;
                    let v1000 = bitcast<f32>(v999);
                    p102 = v1000;
                    break;
                  }
                  let v1001 = v986 + 112u;
                  let v1002 = v1001 << 23u;
                  let v1003 = v984 | v1002;
                  let v1004 = v987 << 13u;
                  let v1005 = v1003 | v1004;
                  let v1006 = bitcast<f32>(v1005);
                  p102 = v1006;
                  break;
                }
                p103 = p102;
                break;
              }
              let v1007 = (v247 == 2u);
              if v1007 {
                let v1008 = p101 << 16u;
                let v1009 = bitcast<f32>(v1008);
                p103 = v1009;
                break;
              }
              let v1010 = bitcast<f32>(p101);
              p103 = v1010;
              break;
            }
            let v1011 = p91 * v921;
            let v1012 = v923 + v1011;
            let v1013 = v1012 + p96;
            loop {
              if v955 {
                p104 = v955;
              } else {
                let v1014 = (v247 == 2u);
                p104 = v1014;
              }
              if p104 {
                p106 = 2u;
                break;
              }
              let v1015 = (v247 == 6u);
              if v1015 {
                p105 = v1015;
              } else {
                let v1016 = (v247 == 7u);
                p105 = v1016;
              }
              if p105 {
                p106 = 1u;
                break;
              }
              let v1017 = (v247 == 5u);
              if v1017 {
                p106 = 8u;
                break;
              }
              p106 = 4u;
              break;
            }
            loop {
              let v1018 = (p106 == 4u);
              if v1018 {
                let v1019 = v1013 * 4u;
                let v1020 = v1019 >> 2u;
                let v1021 = CW[(v1020 * 4u) >> 2u];
                p107 = v1021;
                break;
              }
              let v1022 = (p106 == 2u);
              if v1022 {
                let v1023 = v1013 >> 1u;
                let v1024 = v1023 * 4u;
                let v1025 = v1024 >> 2u;
                let v1026 = CW[(v1025 * 4u) >> 2u];
                let v1027 = v1013 & 1u;
                let v1028 = v1027 * 16u;
                let v1029 = v1028 & 31u;
                let v1030 = v1026 >> v1029;
                let v1031 = v1030 & 65535u;
                p107 = v1031;
                break;
              }
              let v1032 = v1013 >> 2u;
              let v1033 = v1032 * 4u;
              let v1034 = v1033 >> 2u;
              let v1035 = CW[(v1034 * 4u) >> 2u];
              let v1036 = v1013 & 3u;
              let v1037 = v1036 * 8u;
              let v1038 = v1037 & 31u;
              let v1039 = v1035 >> v1038;
              let v1040 = v1039 & 255u;
              p107 = v1040;
              break;
            }
            loop {
              if v955 {
                loop {
                  let v1041 = p107 & 32768u;
                  let v1042 = v1041 << 16u;
                  let v1043 = p107 >> 10u;
                  let v1044 = v1043 & 31u;
                  let v1045 = p107 & 1023u;
                  let v1046 = (v1044 == 31u);
                  if v1046 {
                    let v1047 = v1042 | 2139095040u;
                    let v1048 = v1045 << 13u;
                    let v1049 = v1047 | v1048;
                    let v1050 = bitcast<f32>(v1049);
                    p108 = v1050;
                    break;
                  }
                  let v1051 = (v1044 == 0u);
                  if v1051 {
                    let v1052 = (v1045 == 0u);
                    if v1052 {
                      let v1053 = bitcast<f32>(v1042);
                      p108 = v1053;
                      break;
                    }
                    let v1054 = f32(v1045);
                    let v1055 = v1054 * 5.9604645E-8f;
                    let v1056 = bitcast<u32>(v1055);
                    let v1057 = v1056 | v1042;
                    let v1058 = bitcast<f32>(v1057);
                    p108 = v1058;
                    break;
                  }
                  let v1059 = v1044 + 112u;
                  let v1060 = v1059 << 23u;
                  let v1061 = v1042 | v1060;
                  let v1062 = v1045 << 13u;
                  let v1063 = v1061 | v1062;
                  let v1064 = bitcast<f32>(v1063);
                  p108 = v1064;
                  break;
                }
                p109 = p108;
                break;
              }
              let v1065 = (v247 == 2u);
              if v1065 {
                let v1066 = p107 << 16u;
                let v1067 = bitcast<f32>(v1066);
                p109 = v1067;
                break;
              }
              let v1068 = bitcast<f32>(p107);
              p109 = v1068;
              break;
            }
            let v1069 = p103 * p109;
            let v1070 = p94 + v1069;
            let v1071 = p95 + 1u;
            let v1072 = (v1071 == 32u);
            if v1072 {
              let v1073 = p93 + v1070;
              p110 = v1073;
              p111 = 0.0f;
              p112 = 0u;
            } else {
              p110 = p93;
              p111 = v1070;
              p112 = v1071;
            }
            p113 = p110;
            p114 = p111;
            p115 = p112;
            continuing {
              v1074 = p96 + 1u;
              p93 = p113;
              p94 = p114;
              p95 = p115;
              p96 = v1074;
            }
          }
          p116 = p93;
          p117 = p94;
          p118 = p95;
          continuing {
            v1075 = p91 + 1u;
            p88 = p116;
            p89 = p117;
            p90 = p118;
            p91 = v1075;
          }
        }
        continuing {
          let v1076 = p45 + 1u;
          p42 = p88;
          p43 = p89;
          p44 = p90;
          p45 = v1076;
        }
      }
      p46 = p42;
      p47 = p43;
    } else {
      let v1077 = cp[1][0];
      let v1078 = cp[4][0];
      let v1079 = v1077 / v1078;
      let v1080 = v895 / v1078;
      let v1081 = v896 / v1080;
      let v1082 = v896 % v1080;
      p7 = 0.0f;
      p8 = 0.0f;
      p9 = 0u;
      p10 = 0u;
      loop {
        let v1083 = (p10 < v1079);
        if !(v1083) {
          break;
        }
        let v1084 = v1081 * v1079;
        let v1085 = v1084 + p10;
        let v1086 = cp[5][0];
        let v1087 = v897 * v1077;
        let v1088 = v1087 + v1085;
        let v1089 = cp[1][1];
        let v1090 = v1088 * v1089;
        let v1091 = cp[1][2];
        let v1092 = v1090 * v1091;
        let v1093 = v1086 + v1092;
        let v1094 = cp[5][1];
        let v1095 = v1085 * v1080;
        let v1096 = v1095 + v1082;
        let v1097 = cp[2][0];
        let v1098 = v1096 * v1097;
        let v1099 = cp[2][1];
        let v1100 = v1098 * v1099;
        let v1101 = v1094 + v1100;
        p11 = p7;
        p12 = p8;
        p13 = p9;
        p14 = 0u;
        loop {
          let v1102 = (p14 < v1097);
          if !(v1102) {
            break;
          }
          let v1103 = cp[3][2];
          let v1104 = v893 + v1103;
          let v1105 = i32(v1104);
          let v1106 = cp[3][0];
          let v1107 = p14 * v1106;
          let v1108 = i32(v1107);
          let v1109 = v1105 - v1108;
          let v1110 = (v1109 < 0i);
          if v1110 {
            p15 = v1110;
          } else {
            let v1111 = u32(v1109);
            let v1112 = cp[2][2];
            let v1113 = v1111 % v1112;
            let v1114 = (v1113 != 0u);
            p15 = v1114;
          }
          if p15 {
            p39 = p11;
            p40 = p12;
            p41 = p13;
            continue;
          }
          let v1115 = u32(v1109);
          let v1116 = cp[2][2];
          let v1117 = v1115 / v1116;
          let v1118 = (v1117 >= v1089);
          if v1118 {
            p39 = p11;
            p40 = p12;
            p41 = p13;
            continue;
          }
          p16 = p11;
          p17 = p12;
          p18 = p13;
          p19 = 0u;
          loop {
            let v1119 = (p19 < v1099);
            if !(v1119) {
              break;
            }
            let v1120 = cp[3][3];
            let v1121 = v890 + v1120;
            let v1122 = i32(v1121);
            let v1123 = cp[3][1];
            let v1124 = p19 * v1123;
            let v1125 = i32(v1124);
            let v1126 = v1122 - v1125;
            let v1127 = (v1126 < 0i);
            if v1127 {
              p20 = v1127;
            } else {
              let v1128 = u32(v1126);
              let v1129 = cp[2][3];
              let v1130 = v1128 % v1129;
              let v1131 = (v1130 != 0u);
              p20 = v1131;
            }
            if p20 {
              p36 = p16;
              p37 = p17;
              p38 = p18;
              continue;
            }
            let v1132 = u32(v1126);
            let v1133 = cp[2][3];
            let v1134 = v1132 / v1133;
            let v1135 = (v1134 >= v1091);
            if v1135 {
              p36 = p16;
              p37 = p17;
              p38 = p18;
              continue;
            }
            let v1136 = v1117 * v1091;
            let v1137 = v1093 + v1136;
            let v1138 = v1137 + v1134;
            loop {
              v1139 = (v247 == 1u);
              if v1139 {
                p21 = v1139;
              } else {
                let v1140 = (v247 == 2u);
                p21 = v1140;
              }
              if p21 {
                p23 = 2u;
                break;
              }
              let v1141 = (v247 == 6u);
              if v1141 {
                p22 = v1141;
              } else {
                let v1142 = (v247 == 7u);
                p22 = v1142;
              }
              if p22 {
                p23 = 1u;
                break;
              }
              let v1143 = (v247 == 5u);
              if v1143 {
                p23 = 8u;
                break;
              }
              p23 = 4u;
              break;
            }
            loop {
              let v1144 = (p23 == 4u);
              if v1144 {
                let v1145 = v1138 * 4u;
                let v1146 = v1145 >> 2u;
                let v1147 = CX[(v1146 * 4u) >> 2u];
                p24 = v1147;
                break;
              }
              let v1148 = (p23 == 2u);
              if v1148 {
                let v1149 = v1138 >> 1u;
                let v1150 = v1149 * 4u;
                let v1151 = v1150 >> 2u;
                let v1152 = CX[(v1151 * 4u) >> 2u];
                let v1153 = v1138 & 1u;
                let v1154 = v1153 * 16u;
                let v1155 = v1154 & 31u;
                let v1156 = v1152 >> v1155;
                let v1157 = v1156 & 65535u;
                p24 = v1157;
                break;
              }
              let v1158 = v1138 >> 2u;
              let v1159 = v1158 * 4u;
              let v1160 = v1159 >> 2u;
              let v1161 = CX[(v1160 * 4u) >> 2u];
              let v1162 = v1138 & 3u;
              let v1163 = v1162 * 8u;
              let v1164 = v1163 & 31u;
              let v1165 = v1161 >> v1164;
              let v1166 = v1165 & 255u;
              p24 = v1166;
              break;
            }
            loop {
              if v1139 {
                loop {
                  let v1167 = p24 & 32768u;
                  let v1168 = v1167 << 16u;
                  let v1169 = p24 >> 10u;
                  let v1170 = v1169 & 31u;
                  let v1171 = p24 & 1023u;
                  let v1172 = (v1170 == 31u);
                  if v1172 {
                    let v1173 = v1168 | 2139095040u;
                    let v1174 = v1171 << 13u;
                    let v1175 = v1173 | v1174;
                    let v1176 = bitcast<f32>(v1175);
                    p25 = v1176;
                    break;
                  }
                  let v1177 = (v1170 == 0u);
                  if v1177 {
                    let v1178 = (v1171 == 0u);
                    if v1178 {
                      let v1179 = bitcast<f32>(v1168);
                      p25 = v1179;
                      break;
                    }
                    let v1180 = f32(v1171);
                    let v1181 = v1180 * 5.9604645E-8f;
                    let v1182 = bitcast<u32>(v1181);
                    let v1183 = v1182 | v1168;
                    let v1184 = bitcast<f32>(v1183);
                    p25 = v1184;
                    break;
                  }
                  let v1185 = v1170 + 112u;
                  let v1186 = v1185 << 23u;
                  let v1187 = v1168 | v1186;
                  let v1188 = v1171 << 13u;
                  let v1189 = v1187 | v1188;
                  let v1190 = bitcast<f32>(v1189);
                  p25 = v1190;
                  break;
                }
                p26 = p25;
                break;
              }
              let v1191 = (v247 == 2u);
              if v1191 {
                let v1192 = p24 << 16u;
                let v1193 = bitcast<f32>(v1192);
                p26 = v1193;
                break;
              }
              let v1194 = bitcast<f32>(p24);
              p26 = v1194;
              break;
            }
            let v1195 = p14 * v1099;
            let v1196 = v1101 + v1195;
            let v1197 = v1196 + p19;
            loop {
              if v1139 {
                p27 = v1139;
              } else {
                let v1198 = (v247 == 2u);
                p27 = v1198;
              }
              if p27 {
                p29 = 2u;
                break;
              }
              let v1199 = (v247 == 6u);
              if v1199 {
                p28 = v1199;
              } else {
                let v1200 = (v247 == 7u);
                p28 = v1200;
              }
              if p28 {
                p29 = 1u;
                break;
              }
              let v1201 = (v247 == 5u);
              if v1201 {
                p29 = 8u;
                break;
              }
              p29 = 4u;
              break;
            }
            loop {
              let v1202 = (p29 == 4u);
              if v1202 {
                let v1203 = v1197 * 4u;
                let v1204 = v1203 >> 2u;
                let v1205 = CW[(v1204 * 4u) >> 2u];
                p30 = v1205;
                break;
              }
              let v1206 = (p29 == 2u);
              if v1206 {
                let v1207 = v1197 >> 1u;
                let v1208 = v1207 * 4u;
                let v1209 = v1208 >> 2u;
                let v1210 = CW[(v1209 * 4u) >> 2u];
                let v1211 = v1197 & 1u;
                let v1212 = v1211 * 16u;
                let v1213 = v1212 & 31u;
                let v1214 = v1210 >> v1213;
                let v1215 = v1214 & 65535u;
                p30 = v1215;
                break;
              }
              let v1216 = v1197 >> 2u;
              let v1217 = v1216 * 4u;
              let v1218 = v1217 >> 2u;
              let v1219 = CW[(v1218 * 4u) >> 2u];
              let v1220 = v1197 & 3u;
              let v1221 = v1220 * 8u;
              let v1222 = v1221 & 31u;
              let v1223 = v1219 >> v1222;
              let v1224 = v1223 & 255u;
              p30 = v1224;
              break;
            }
            loop {
              if v1139 {
                loop {
                  let v1225 = p30 & 32768u;
                  let v1226 = v1225 << 16u;
                  let v1227 = p30 >> 10u;
                  let v1228 = v1227 & 31u;
                  let v1229 = p30 & 1023u;
                  let v1230 = (v1228 == 31u);
                  if v1230 {
                    let v1231 = v1226 | 2139095040u;
                    let v1232 = v1229 << 13u;
                    let v1233 = v1231 | v1232;
                    let v1234 = bitcast<f32>(v1233);
                    p31 = v1234;
                    break;
                  }
                  let v1235 = (v1228 == 0u);
                  if v1235 {
                    let v1236 = (v1229 == 0u);
                    if v1236 {
                      let v1237 = bitcast<f32>(v1226);
                      p31 = v1237;
                      break;
                    }
                    let v1238 = f32(v1229);
                    let v1239 = v1238 * 5.9604645E-8f;
                    let v1240 = bitcast<u32>(v1239);
                    let v1241 = v1240 | v1226;
                    let v1242 = bitcast<f32>(v1241);
                    p31 = v1242;
                    break;
                  }
                  let v1243 = v1228 + 112u;
                  let v1244 = v1243 << 23u;
                  let v1245 = v1226 | v1244;
                  let v1246 = v1229 << 13u;
                  let v1247 = v1245 | v1246;
                  let v1248 = bitcast<f32>(v1247);
                  p31 = v1248;
                  break;
                }
                p32 = p31;
                break;
              }
              let v1249 = (v247 == 2u);
              if v1249 {
                let v1250 = p30 << 16u;
                let v1251 = bitcast<f32>(v1250);
                p32 = v1251;
                break;
              }
              let v1252 = bitcast<f32>(p30);
              p32 = v1252;
              break;
            }
            let v1253 = p26 * p32;
            let v1254 = p17 + v1253;
            let v1255 = p18 + 1u;
            let v1256 = (v1255 == 32u);
            if v1256 {
              let v1257 = p16 + v1254;
              p33 = v1257;
              p34 = 0.0f;
              p35 = 0u;
            } else {
              p33 = p16;
              p34 = v1254;
              p35 = v1255;
            }
            p36 = p33;
            p37 = p34;
            p38 = p35;
            continuing {
              v1258 = p19 + 1u;
              p16 = p36;
              p17 = p37;
              p18 = p38;
              p19 = v1258;
            }
          }
          p39 = p16;
          p40 = p17;
          p41 = p18;
          continuing {
            v1259 = p14 + 1u;
            p11 = p39;
            p12 = p40;
            p13 = p41;
            p14 = v1259;
          }
        }
        continuing {
          let v1260 = p10 + 1u;
          p7 = p11;
          p8 = p12;
          p9 = p13;
          p10 = v1260;
        }
      }
      p46 = p7;
      p47 = p8;
    }
    let v1261 = p46 + p47;
    let v1262 = cp[7][0];
    let v1263 = v1262 & 1u;
    let v1264 = (v1263 != 0u);
    if v1264 {
      let v1265 = cp[5][2];
      let v1266 = v1265 + v896;
      loop {
        v1267 = (v247 == 1u);
        if v1267 {
          p48 = v1267;
        } else {
          let v1268 = (v247 == 2u);
          p48 = v1268;
        }
        if p48 {
          p50 = 2u;
          break;
        }
        let v1269 = (v247 == 6u);
        if v1269 {
          p49 = v1269;
        } else {
          let v1270 = (v247 == 7u);
          p49 = v1270;
        }
        if p49 {
          p50 = 1u;
          break;
        }
        let v1271 = (v247 == 5u);
        if v1271 {
          p50 = 8u;
          break;
        }
        p50 = 4u;
        break;
      }
      loop {
        let v1272 = (p50 == 4u);
        if v1272 {
          let v1273 = v1266 * 4u;
          let v1274 = v1273 >> 2u;
          let v1275 = CB[(v1274 * 4u) >> 2u];
          p51 = v1275;
          break;
        }
        let v1276 = (p50 == 2u);
        if v1276 {
          let v1277 = v1266 >> 1u;
          let v1278 = v1277 * 4u;
          let v1279 = v1278 >> 2u;
          let v1280 = CB[(v1279 * 4u) >> 2u];
          let v1281 = v1266 & 1u;
          let v1282 = v1281 * 16u;
          let v1283 = v1282 & 31u;
          let v1284 = v1280 >> v1283;
          let v1285 = v1284 & 65535u;
          p51 = v1285;
          break;
        }
        let v1286 = v1266 >> 2u;
        let v1287 = v1286 * 4u;
        let v1288 = v1287 >> 2u;
        let v1289 = CB[(v1288 * 4u) >> 2u];
        let v1290 = v1266 & 3u;
        let v1291 = v1290 * 8u;
        let v1292 = v1291 & 31u;
        let v1293 = v1289 >> v1292;
        let v1294 = v1293 & 255u;
        p51 = v1294;
        break;
      }
      loop {
        if v1267 {
          loop {
            let v1295 = p51 & 32768u;
            let v1296 = v1295 << 16u;
            let v1297 = p51 >> 10u;
            let v1298 = v1297 & 31u;
            let v1299 = p51 & 1023u;
            let v1300 = (v1298 == 31u);
            if v1300 {
              let v1301 = v1296 | 2139095040u;
              let v1302 = v1299 << 13u;
              let v1303 = v1301 | v1302;
              let v1304 = bitcast<f32>(v1303);
              p52 = v1304;
              break;
            }
            let v1305 = (v1298 == 0u);
            if v1305 {
              let v1306 = (v1299 == 0u);
              if v1306 {
                let v1307 = bitcast<f32>(v1296);
                p52 = v1307;
                break;
              }
              let v1308 = f32(v1299);
              let v1309 = v1308 * 5.9604645E-8f;
              let v1310 = bitcast<u32>(v1309);
              let v1311 = v1310 | v1296;
              let v1312 = bitcast<f32>(v1311);
              p52 = v1312;
              break;
            }
            let v1313 = v1298 + 112u;
            let v1314 = v1313 << 23u;
            let v1315 = v1296 | v1314;
            let v1316 = v1299 << 13u;
            let v1317 = v1315 | v1316;
            let v1318 = bitcast<f32>(v1317);
            p52 = v1318;
            break;
          }
          p53 = p52;
          break;
        }
        let v1319 = (v247 == 2u);
        if v1319 {
          let v1320 = p51 << 16u;
          let v1321 = bitcast<f32>(v1320);
          p53 = v1321;
          break;
        }
        let v1322 = bitcast<f32>(p51);
        p53 = v1322;
        break;
      }
      let v1323 = v1261 + p53;
      p54 = v1323;
    } else {
      p54 = v1261;
    }
    let v1324 = v1262 & 2u;
    let v1325 = (v1324 != 0u);
    if v1325 {
      let v1326 = cp[5][3];
      let v1327 = v1326 + v888;
      loop {
        v1328 = (v247 == 1u);
        if v1328 {
          p55 = v1328;
        } else {
          let v1329 = (v247 == 2u);
          p55 = v1329;
        }
        if p55 {
          p57 = 2u;
          break;
        }
        let v1330 = (v247 == 6u);
        if v1330 {
          p56 = v1330;
        } else {
          let v1331 = (v247 == 7u);
          p56 = v1331;
        }
        if p56 {
          p57 = 1u;
          break;
        }
        let v1332 = (v247 == 5u);
        if v1332 {
          p57 = 8u;
          break;
        }
        p57 = 4u;
        break;
      }
      loop {
        let v1333 = (p57 == 4u);
        if v1333 {
          let v1334 = v1327 * 4u;
          let v1335 = v1334 >> 2u;
          let v1336 = CR[(v1335 * 4u) >> 2u];
          p58 = v1336;
          break;
        }
        let v1337 = (p57 == 2u);
        if v1337 {
          let v1338 = v1327 >> 1u;
          let v1339 = v1338 * 4u;
          let v1340 = v1339 >> 2u;
          let v1341 = CR[(v1340 * 4u) >> 2u];
          let v1342 = v1327 & 1u;
          let v1343 = v1342 * 16u;
          let v1344 = v1343 & 31u;
          let v1345 = v1341 >> v1344;
          let v1346 = v1345 & 65535u;
          p58 = v1346;
          break;
        }
        let v1347 = v1327 >> 2u;
        let v1348 = v1347 * 4u;
        let v1349 = v1348 >> 2u;
        let v1350 = CR[(v1349 * 4u) >> 2u];
        let v1351 = v1327 & 3u;
        let v1352 = v1351 * 8u;
        let v1353 = v1352 & 31u;
        let v1354 = v1350 >> v1353;
        let v1355 = v1354 & 255u;
        p58 = v1355;
        break;
      }
      loop {
        if v1328 {
          loop {
            let v1356 = p58 & 32768u;
            let v1357 = v1356 << 16u;
            let v1358 = p58 >> 10u;
            let v1359 = v1358 & 31u;
            let v1360 = p58 & 1023u;
            let v1361 = (v1359 == 31u);
            if v1361 {
              let v1362 = v1357 | 2139095040u;
              let v1363 = v1360 << 13u;
              let v1364 = v1362 | v1363;
              let v1365 = bitcast<f32>(v1364);
              p59 = v1365;
              break;
            }
            let v1366 = (v1359 == 0u);
            if v1366 {
              let v1367 = (v1360 == 0u);
              if v1367 {
                let v1368 = bitcast<f32>(v1357);
                p59 = v1368;
                break;
              }
              let v1369 = f32(v1360);
              let v1370 = v1369 * 5.9604645E-8f;
              let v1371 = bitcast<u32>(v1370);
              let v1372 = v1371 | v1357;
              let v1373 = bitcast<f32>(v1372);
              p59 = v1373;
              break;
            }
            let v1374 = v1359 + 112u;
            let v1375 = v1374 << 23u;
            let v1376 = v1357 | v1375;
            let v1377 = v1360 << 13u;
            let v1378 = v1376 | v1377;
            let v1379 = bitcast<f32>(v1378);
            p59 = v1379;
            break;
          }
          p60 = p59;
          break;
        }
        let v1380 = (v247 == 2u);
        if v1380 {
          let v1381 = p58 << 16u;
          let v1382 = bitcast<f32>(v1381);
          p60 = v1382;
          break;
        }
        let v1383 = bitcast<f32>(p58);
        p60 = v1383;
        break;
      }
      let v1384 = p54 + p60;
      p61 = v1384;
    } else {
      p61 = p54;
    }
    let v1385 = cp[6][1];
    let v1386 = bitcast<f32>(cp[6][2]);
    let v1387 = bitcast<f32>(cp[6][3]);
    loop {
      switch v1385 {
        case 1u: {
          let v1388 = bitcast<u32>(p61);
          let v1389 = v1388 ^ 2147483648u;
          let v1390 = bitcast<f32>(v1389);
          p85 = v1390;
          p86 = true;
        }
        case 2u: {
          let v1391 = bitcast<u32>(p61);
          let v1392 = v1391 & 2147483647u;
          let v1393 = bitcast<f32>(v1392);
          p85 = v1393;
          p86 = true;
        }
        case 3u: {
          let v1394 = sqrt(p61);
          p85 = v1394;
          p86 = true;
        }
        case 4u: {
          let v1395 = 1.0f / p61;
          p85 = v1395;
          p86 = true;
        }
        case 5u: {
          let v1396 = exp(p61);
          p85 = v1396;
          p86 = true;
        }
        case 6u: {
          let v1397 = log(p61);
          p85 = v1397;
          p86 = true;
        }
        case 7u: {
          let v1398 = abs(p61);
          let v1399 = min(v1398, 20.0f);
          let v1400 = -2.0f * v1399;
          let v1401 = exp(v1400);
          let v1402 = 1.0f - v1401;
          let v1403 = 1.0f + v1401;
          let v1404 = v1402 / v1403;
          let v1405 = (p61 < 0.0f);
          if v1405 {
            let v1406 = -v1404;
            p84 = v1406;
          } else {
            let v1407 = bitcast<u32>(p61);
            let v1408 = v1407 & 2139095040u;
            let v1409 = (v1408 == 2139095040u);
            if v1409 {
              let v1410 = v1407 & 8388607u;
              let v1411 = (v1410 != 0u);
              p82 = v1411;
            } else {
              p82 = v1409;
            }
            if p82 {
              p83 = p61;
            } else {
              p83 = v1404;
            }
            p84 = p83;
          }
          p85 = p84;
          p86 = true;
        }
        case 8u: {
          loop {
            let v1412 = abs(p61);
            let v1413 = (v1412 >= 3.9f);
            if v1413 {
              let v1414 = (p61 < 0.0f);
              if v1414 {
                p80 = -1.0f;
              } else {
                p80 = 1.0f;
              }
              p81 = p80;
              break;
            }
            let v1415 = v1412 * v1412;
            let v1416 = 2.0f * v1415;
            p75 = v1412;
            p76 = v1412;
            p77 = 0u;
            loop {
              let v1417 = (p77 < 80u);
              if !(v1417) {
                p78 = p76;
                break;
              }
              let v1418 = p75 * v1416;
              let v1419 = kErfInv[p77];
              let v1420 = v1418 * v1419;
              let v1421 = p76 + v1420;
              let v1422 = v1421 * 1E-8f;
              let v1423 = (v1420 < v1422);
              if v1423 {
                p78 = v1421;
                break;
              }
              continuing {
                let v1424 = p77 + 1u;
                p75 = v1420;
                p76 = v1421;
                p77 = v1424;
              }
            }
            let v1425 = -v1415;
            let v1426 = exp(v1425);
            let v1427 = 1.1283792f * v1426;
            let v1428 = v1427 * p78;
            let v1429 = (p61 < 0.0f);
            if v1429 {
              let v1430 = -v1428;
              p79 = v1430;
            } else {
              p79 = v1428;
            }
            p81 = p79;
            break;
          }
          p85 = p81;
          p86 = true;
        }
        case 9u: {
          let v1431 = -p61;
          let v1432 = exp(v1431);
          let v1433 = 1.0f + v1432;
          let v1434 = 1.0f / v1433;
          p85 = v1434;
          p86 = true;
        }
        case 10u: {
          let v1435 = bitcast<u32>(p61);
          let v1436 = v1435 & 2139095040u;
          let v1437 = (v1436 == 2139095040u);
          if v1437 {
            let v1438 = v1435 & 8388607u;
            let v1439 = (v1438 != 0u);
            p73 = v1439;
          } else {
            p73 = v1437;
          }
          if p73 {
            p74 = p61;
          } else {
            let v1440 = max(p61, 0.0f);
            p74 = v1440;
          }
          p85 = p74;
          p86 = true;
        }
        case 11u: {
          let v1441 = p61 * 0.70710677f;
          loop {
            let v1442 = abs(v1441);
            let v1443 = (v1442 >= 3.9f);
            if v1443 {
              let v1444 = (v1441 < 0.0f);
              if v1444 {
                p71 = -1.0f;
              } else {
                p71 = 1.0f;
              }
              p72 = p71;
              break;
            }
            let v1445 = v1442 * v1442;
            let v1446 = 2.0f * v1445;
            p66 = v1442;
            p67 = v1442;
            p68 = 0u;
            loop {
              let v1447 = (p68 < 80u);
              if !(v1447) {
                p69 = p67;
                break;
              }
              let v1448 = p66 * v1446;
              let v1449 = kErfInv[p68];
              let v1450 = v1448 * v1449;
              let v1451 = p67 + v1450;
              let v1452 = v1451 * 1E-8f;
              let v1453 = (v1450 < v1452);
              if v1453 {
                p69 = v1451;
                break;
              }
              continuing {
                let v1454 = p68 + 1u;
                p66 = v1450;
                p67 = v1451;
                p68 = v1454;
              }
            }
            let v1455 = -v1445;
            let v1456 = exp(v1455);
            let v1457 = 1.1283792f * v1456;
            let v1458 = v1457 * p69;
            let v1459 = (v1441 < 0.0f);
            if v1459 {
              let v1460 = -v1458;
              p70 = v1460;
            } else {
              p70 = v1458;
            }
            p72 = p70;
            break;
          }
          let v1461 = 1.0f + p72;
          let v1462 = p61 * 0.5f;
          let v1463 = v1462 * v1461;
          p85 = v1463;
          p86 = true;
        }
        case 12u: {
          let v1464 = p61 * p61;
          let v1465 = v1464 * p61;
          let v1466 = 0.044715f * v1465;
          let v1467 = p61 + v1466;
          let v1468 = 0.7978846f * v1467;
          let v1469 = abs(v1468);
          let v1470 = min(v1469, 20.0f);
          let v1471 = -2.0f * v1470;
          let v1472 = exp(v1471);
          let v1473 = 1.0f - v1472;
          let v1474 = 1.0f + v1472;
          let v1475 = v1473 / v1474;
          let v1476 = (v1468 < 0.0f);
          if v1476 {
            let v1477 = -v1475;
            p65 = v1477;
          } else {
            let v1478 = bitcast<u32>(v1468);
            let v1479 = v1478 & 2139095040u;
            let v1480 = (v1479 == 2139095040u);
            if v1480 {
              let v1481 = v1478 & 8388607u;
              let v1482 = (v1481 != 0u);
              p63 = v1482;
            } else {
              p63 = v1480;
            }
            if p63 {
              p64 = v1468;
            } else {
              p64 = v1475;
            }
            p65 = p64;
          }
          let v1483 = 1.0f + p65;
          let v1484 = 0.5f * p61;
          let v1485 = v1484 * v1483;
          p85 = v1485;
          p86 = true;
        }
        case 13u: {
          let v1486 = -p61;
          let v1487 = exp(v1486);
          let v1488 = 1.0f + v1487;
          let v1489 = p61 / v1488;
          p85 = v1489;
          p86 = true;
        }
        case 14u: {
          let v1490 = v1386 * p61;
          let v1491 = v1490 + v1387;
          let v1492 = min(1.0f, v1491);
          let v1493 = max(0.0f, v1492);
          p85 = v1493;
          p86 = true;
        }
        case 15u: {
          let v1494 = p61 / 6.0f;
          let v1495 = v1494 + 0.5f;
          let v1496 = min(1.0f, v1495);
          let v1497 = max(0.0f, v1496);
          let v1498 = p61 * v1497;
          p85 = v1498;
          p86 = true;
        }
        case 16u: {
          let v1499 = max(p61, v1386);
          let v1500 = min(v1499, v1387);
          p85 = v1500;
          p86 = true;
        }
        case 17u: {
          let v1501 = (p61 >= 0.0f);
          if v1501 {
            p62 = p61;
          } else {
            let v1502 = v1386 * p61;
            p62 = v1502;
          }
          p85 = p62;
          p86 = true;
        }
        default: {
          p85 = p3;
          p86 = false;
        }
      }
      if p86 {
        p87 = p85;
        break;
      }
      p87 = p61;
      break;
    }
    loop {
      let v1503 = bitcast<u32>(p87);
      let v1504 = v1503 >> 16u;
      let v1505 = v1504 & 32768u;
      let v1506 = v1503 & 2147483647u;
      let v1507 = (v1506 > 2139095040u);
      if v1507 {
        let v1508 = v1505 | 32256u;
        p125 = v1508;
        break;
      }
      let v1509 = (v1506 >= 1199566848u);
      if v1509 {
        let v1510 = v1505 | 31744u;
        p125 = v1510;
        break;
      }
      let v1511 = (v1506 < 855638017u);
      if v1511 {
        p125 = v1505;
        break;
      }
      let v1512 = v1506 >> 23u;
      let v1513 = (v1512 < 113u);
      if v1513 {
        let v1514 = v1506 & 8388607u;
        let v1515 = v1514 | 8388608u;
        let v1516 = 126u - v1512;
        let v1517 = v1516 & 31u;
        let v1518 = v1515 >> v1517;
        let v1519 = 1u << v1517;
        let v1520 = v1519 - 1u;
        let v1521 = v1515 & v1520;
        let v1522 = v1516 - 1u;
        let v1523 = v1522 & 31u;
        let v1524 = 1u << v1523;
        let v1525 = (v1521 > v1524);
        if v1525 {
          p123 = v1525;
        } else {
          let v1526 = (v1521 == v1524);
          if v1526 {
            let v1527 = v1518 & 1u;
            let v1528 = (v1527 != 0u);
            p122 = v1528;
          } else {
            p122 = v1526;
          }
          p123 = p122;
        }
        if p123 {
          let v1529 = v1518 + 1u;
          p124 = v1529;
        } else {
          p124 = v1518;
        }
        let v1530 = v1505 | p124;
        p125 = v1530;
        break;
      }
      let v1531 = v1506 & 8388607u;
      let v1532 = v1512 - 112u;
      let v1533 = v1532 << 10u;
      let v1534 = v1531 >> 13u;
      let v1535 = v1533 | v1534;
      let v1536 = v1531 & 8191u;
      let v1537 = (v1536 > 4096u);
      if v1537 {
        p120 = v1537;
      } else {
        let v1538 = (v1536 == 4096u);
        if v1538 {
          let v1539 = v1535 & 1u;
          let v1540 = (v1539 != 0u);
          p119 = v1540;
        } else {
          p119 = v1538;
        }
        p120 = p119;
      }
      if p120 {
        let v1541 = v1535 + 1u;
        p121 = v1541;
      } else {
        p121 = v1535;
      }
      let v1542 = v1505 | p121;
      p125 = v1542;
      break;
    }
    let v1543 = p5 * 16u;
    let v1544 = v1543 & 31u;
    let v1545 = 65535u << v1544;
    let v1546 = ~v1545;
    let v1547 = p4 & v1546;
    let v1548 = p125 << v1544;
    let v1549 = v1548 & v1545;
    let v1550 = v1547 | v1549;
    p126 = p87;
    p127 = v1550;
    continuing {
      v1551 = p5 + 1u;
      p3 = p126;
      p4 = p127;
      p5 = v1551;
    }
  }
  CO[(v878 * 4u) >> 2u] = p4;
  return;
}

@compute @workgroup_size(256, 1, 1)
fn CvDirect(@builtin(workgroup_id) a_CvDirect_gid: vec3<u32>, @builtin(local_invocation_id) a_CvDirect_tid: vec3<u32>) {
  let v1552 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v1552;
  let v1553 = a_CvDirect_gid;
  let v1554 = a_CvDirect_tid;
  CvDirect_2(v1553, v1554);
  return;
}

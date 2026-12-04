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
  var v959: bool;
  var v1078: u32;
  var v1079: u32;
  var v1143: bool;
  var v1262: u32;
  var v1263: u32;
  var v1271: bool;
  var v1332: bool;
  var v1559: u32;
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
            p196 = v778;
            p197 = v778;
            p198 = 0u;
            loop {
              let v782 = (p198 < 80u);
              if !(v782) {
                p199 = p197;
                break;
              }
              let v783 = 2.0f * v781;
              let v784 = p196 * v783;
              let v785 = 2u * p198;
              let v786 = v785 + 3u;
              let v787 = f32(v786);
              let v788 = v784 / v787;
              let v789 = p197 + v788;
              let v790 = v789 * 1E-8f;
              let v791 = (v788 < v790);
              if v791 {
                p199 = v789;
                break;
              }
              continuing {
                let v792 = p198 + 1u;
                p196 = v788;
                p197 = v789;
                p198 = v792;
              }
            }
            let v793 = -v781;
            let v794 = exp(v793);
            let v795 = 1.1283792f * v794;
            let v796 = v795 * p199;
            let v797 = (p182 < 0.0f);
            if v797 {
              let v798 = -v796;
              p200 = v798;
            } else {
              p200 = v796;
            }
            p202 = p200;
            break;
          }
          p206 = p202;
          p207 = true;
        }
        case 9u: {
          let v799 = -p182;
          let v800 = exp(v799);
          let v801 = 1.0f + v800;
          let v802 = 1.0f / v801;
          p206 = v802;
          p207 = true;
        }
        case 10u: {
          let v803 = bitcast<u32>(p182);
          let v804 = v803 & 2139095040u;
          let v805 = (v804 == 2139095040u);
          if v805 {
            let v806 = v803 & 8388607u;
            let v807 = (v806 != 0u);
            p194 = v807;
          } else {
            p194 = v805;
          }
          if p194 {
            p195 = p182;
          } else {
            let v808 = max(p182, 0.0f);
            p195 = v808;
          }
          p206 = p195;
          p207 = true;
        }
        case 11u: {
          let v809 = p182 * 0.70710677f;
          loop {
            let v810 = abs(v809);
            let v811 = (v810 >= 3.9f);
            if v811 {
              let v812 = (v809 < 0.0f);
              if v812 {
                p192 = -1.0f;
              } else {
                p192 = 1.0f;
              }
              p193 = p192;
              break;
            }
            let v813 = v810 * v810;
            p187 = v810;
            p188 = v810;
            p189 = 0u;
            loop {
              let v814 = (p189 < 80u);
              if !(v814) {
                p190 = p188;
                break;
              }
              let v815 = 2.0f * v813;
              let v816 = p187 * v815;
              let v817 = 2u * p189;
              let v818 = v817 + 3u;
              let v819 = f32(v818);
              let v820 = v816 / v819;
              let v821 = p188 + v820;
              let v822 = v821 * 1E-8f;
              let v823 = (v820 < v822);
              if v823 {
                p190 = v821;
                break;
              }
              continuing {
                let v824 = p189 + 1u;
                p187 = v820;
                p188 = v821;
                p189 = v824;
              }
            }
            let v825 = -v813;
            let v826 = exp(v825);
            let v827 = 1.1283792f * v826;
            let v828 = v827 * p190;
            let v829 = (v809 < 0.0f);
            if v829 {
              let v830 = -v828;
              p191 = v830;
            } else {
              p191 = v828;
            }
            p193 = p191;
            break;
          }
          let v831 = 1.0f + p193;
          let v832 = p182 * 0.5f;
          let v833 = v832 * v831;
          p206 = v833;
          p207 = true;
        }
        case 12u: {
          let v834 = p182 * p182;
          let v835 = v834 * p182;
          let v836 = 0.044715f * v835;
          let v837 = p182 + v836;
          let v838 = 0.7978846f * v837;
          let v839 = abs(v838);
          let v840 = min(v839, 20.0f);
          let v841 = -2.0f * v840;
          let v842 = exp(v841);
          let v843 = 1.0f - v842;
          let v844 = 1.0f + v842;
          let v845 = v843 / v844;
          let v846 = (v838 < 0.0f);
          if v846 {
            let v847 = -v845;
            p186 = v847;
          } else {
            let v848 = bitcast<u32>(v838);
            let v849 = v848 & 2139095040u;
            let v850 = (v849 == 2139095040u);
            if v850 {
              let v851 = v848 & 8388607u;
              let v852 = (v851 != 0u);
              p184 = v852;
            } else {
              p184 = v850;
            }
            if p184 {
              p185 = v838;
            } else {
              p185 = v845;
            }
            p186 = p185;
          }
          let v853 = 1.0f + p186;
          let v854 = 0.5f * p182;
          let v855 = v854 * v853;
          p206 = v855;
          p207 = true;
        }
        case 13u: {
          let v856 = -p182;
          let v857 = exp(v856);
          let v858 = 1.0f + v857;
          let v859 = p182 / v858;
          p206 = v859;
          p207 = true;
        }
        case 14u: {
          let v860 = v752 * p182;
          let v861 = v860 + v753;
          let v862 = min(1.0f, v861);
          let v863 = max(0.0f, v862);
          p206 = v863;
          p207 = true;
        }
        case 15u: {
          let v864 = p182 / 6.0f;
          let v865 = v864 + 0.5f;
          let v866 = min(1.0f, v865);
          let v867 = max(0.0f, v866);
          let v868 = p182 * v867;
          p206 = v868;
          p207 = true;
        }
        case 16u: {
          let v869 = max(p182, v752);
          let v870 = min(v869, v753);
          p206 = v870;
          p207 = true;
        }
        case 17u: {
          let v871 = (p182 >= 0.0f);
          if v871 {
            p183 = p182;
          } else {
            let v872 = v752 * p182;
            p183 = v872;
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
    let v873 = bitcast<u32>(p208);
    CO[(v254 * 4u) >> 2u] = v873;
    return;
  }
  let v874 = cp[6][0];
  let v875 = v874 / 2u;
  let v876 = v246 + v875;
  let v877 = v876 * 2u;
  let v878 = cp[0][0];
  let v879 = v874 + v878;
  let v880 = (v877 >= v879);
  if v880 {
    return;
  }
  let v881 = v876 * 4u;
  let v882 = v881 >> 2u;
  let v883 = CO[(v882 * 4u) >> 2u];
  p3 = f32();
  p4 = v883;
  p5 = 0u;
  loop {
    let v884 = (p5 < 2u);
    if !(v884) {
      break;
    }
    let v885 = v877 + p5;
    let v886 = i32(v885);
    let v887 = i32(v874);
    let v888 = v886 - v887;
    let v889 = (v888 < 0i);
    if v889 {
      p6 = v889;
    } else {
      let v890 = i32(v878);
      let v891 = (v888 >= v890);
      p6 = v891;
    }
    if p6 {
      p126 = p3;
      p127 = p4;
      continue;
    }
    let v892 = u32(v888);
    let v893 = cp[4][2];
    let v894 = v892 % v893;
    let v895 = v892 / v893;
    let v896 = cp[4][1];
    let v897 = v895 % v896;
    let v898 = v895 / v896;
    let v899 = cp[1][3];
    let v900 = v898 % v899;
    let v901 = v898 / v899;
    let v902 = cp[0][2];
    let v903 = (v902 == 0u);
    if v903 {
      let v904 = cp[1][0];
      let v905 = cp[4][0];
      let v906 = v904 / v905;
      let v907 = v899 / v905;
      let v908 = v900 / v907;
      p42 = 0.0f;
      p43 = 0.0f;
      p44 = 0u;
      p45 = 0u;
      loop {
        let v909 = (p45 < v906);
        if !(v909) {
          break;
        }
        let v910 = cp[5][0];
        let v911 = v901 * v904;
        let v912 = v908 * v906;
        let v913 = v911 + v912;
        let v914 = v913 + p45;
        let v915 = cp[1][1];
        let v916 = v914 * v915;
        let v917 = cp[1][2];
        let v918 = v916 * v917;
        let v919 = v910 + v918;
        let v920 = cp[5][1];
        let v921 = v900 * v906;
        let v922 = v921 + p45;
        let v923 = cp[2][0];
        let v924 = v922 * v923;
        let v925 = cp[2][1];
        let v926 = v924 * v925;
        let v927 = v920 + v926;
        p88 = p42;
        p89 = p43;
        p90 = p44;
        p91 = 0u;
        loop {
          let v928 = (p91 < v923);
          if !(v928) {
            break;
          }
          let v929 = cp[2][2];
          let v930 = v897 * v929;
          let v931 = cp[3][0];
          let v932 = p91 * v931;
          let v933 = v930 + v932;
          let v934 = i32(v933);
          let v935 = cp[3][2];
          let v936 = i32(v935);
          let v937 = v934 - v936;
          let v938 = (v937 < 0i);
          if v938 {
            p92 = v938;
          } else {
            let v939 = i32(v915);
            let v940 = (v937 >= v939);
            p92 = v940;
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
            let v941 = (p96 < v925);
            if !(v941) {
              break;
            }
            let v942 = cp[2][3];
            let v943 = v894 * v942;
            let v944 = cp[3][1];
            let v945 = p96 * v944;
            let v946 = v943 + v945;
            let v947 = i32(v946);
            let v948 = cp[3][3];
            let v949 = i32(v948);
            let v950 = v947 - v949;
            let v951 = (v950 < 0i);
            if v951 {
              p97 = v951;
            } else {
              let v952 = i32(v917);
              let v953 = (v950 >= v952);
              p97 = v953;
            }
            if p97 {
              p113 = p93;
              p114 = p94;
              p115 = p95;
              continue;
            }
            let v954 = u32(v937);
            let v955 = v954 * v917;
            let v956 = v919 + v955;
            let v957 = u32(v950);
            let v958 = v956 + v957;
            loop {
              v959 = (v247 == 1u);
              if v959 {
                p98 = v959;
              } else {
                let v960 = (v247 == 2u);
                p98 = v960;
              }
              if p98 {
                p100 = 2u;
                break;
              }
              let v961 = (v247 == 6u);
              if v961 {
                p99 = v961;
              } else {
                let v962 = (v247 == 7u);
                p99 = v962;
              }
              if p99 {
                p100 = 1u;
                break;
              }
              let v963 = (v247 == 5u);
              if v963 {
                p100 = 8u;
                break;
              }
              p100 = 4u;
              break;
            }
            loop {
              let v964 = (p100 == 4u);
              if v964 {
                let v965 = v958 * 4u;
                let v966 = v965 >> 2u;
                let v967 = CX[(v966 * 4u) >> 2u];
                p101 = v967;
                break;
              }
              let v968 = (p100 == 2u);
              if v968 {
                let v969 = v958 >> 1u;
                let v970 = v969 * 4u;
                let v971 = v970 >> 2u;
                let v972 = CX[(v971 * 4u) >> 2u];
                let v973 = v958 & 1u;
                let v974 = v973 * 16u;
                let v975 = v974 & 31u;
                let v976 = v972 >> v975;
                let v977 = v976 & 65535u;
                p101 = v977;
                break;
              }
              let v978 = v958 >> 2u;
              let v979 = v978 * 4u;
              let v980 = v979 >> 2u;
              let v981 = CX[(v980 * 4u) >> 2u];
              let v982 = v958 & 3u;
              let v983 = v982 * 8u;
              let v984 = v983 & 31u;
              let v985 = v981 >> v984;
              let v986 = v985 & 255u;
              p101 = v986;
              break;
            }
            loop {
              if v959 {
                loop {
                  let v987 = p101 & 32768u;
                  let v988 = v987 << 16u;
                  let v989 = p101 >> 10u;
                  let v990 = v989 & 31u;
                  let v991 = p101 & 1023u;
                  let v992 = (v990 == 31u);
                  if v992 {
                    let v993 = v988 | 2139095040u;
                    let v994 = v991 << 13u;
                    let v995 = v993 | v994;
                    let v996 = bitcast<f32>(v995);
                    p102 = v996;
                    break;
                  }
                  let v997 = (v990 == 0u);
                  if v997 {
                    let v998 = (v991 == 0u);
                    if v998 {
                      let v999 = bitcast<f32>(v988);
                      p102 = v999;
                      break;
                    }
                    let v1000 = f32(v991);
                    let v1001 = v1000 * 5.9604645E-8f;
                    let v1002 = bitcast<u32>(v1001);
                    let v1003 = v1002 | v988;
                    let v1004 = bitcast<f32>(v1003);
                    p102 = v1004;
                    break;
                  }
                  let v1005 = v990 + 112u;
                  let v1006 = v1005 << 23u;
                  let v1007 = v988 | v1006;
                  let v1008 = v991 << 13u;
                  let v1009 = v1007 | v1008;
                  let v1010 = bitcast<f32>(v1009);
                  p102 = v1010;
                  break;
                }
                p103 = p102;
                break;
              }
              let v1011 = (v247 == 2u);
              if v1011 {
                let v1012 = p101 << 16u;
                let v1013 = bitcast<f32>(v1012);
                p103 = v1013;
                break;
              }
              let v1014 = bitcast<f32>(p101);
              p103 = v1014;
              break;
            }
            let v1015 = p91 * v925;
            let v1016 = v927 + v1015;
            let v1017 = v1016 + p96;
            loop {
              if v959 {
                p104 = v959;
              } else {
                let v1018 = (v247 == 2u);
                p104 = v1018;
              }
              if p104 {
                p106 = 2u;
                break;
              }
              let v1019 = (v247 == 6u);
              if v1019 {
                p105 = v1019;
              } else {
                let v1020 = (v247 == 7u);
                p105 = v1020;
              }
              if p105 {
                p106 = 1u;
                break;
              }
              let v1021 = (v247 == 5u);
              if v1021 {
                p106 = 8u;
                break;
              }
              p106 = 4u;
              break;
            }
            loop {
              let v1022 = (p106 == 4u);
              if v1022 {
                let v1023 = v1017 * 4u;
                let v1024 = v1023 >> 2u;
                let v1025 = CW[(v1024 * 4u) >> 2u];
                p107 = v1025;
                break;
              }
              let v1026 = (p106 == 2u);
              if v1026 {
                let v1027 = v1017 >> 1u;
                let v1028 = v1027 * 4u;
                let v1029 = v1028 >> 2u;
                let v1030 = CW[(v1029 * 4u) >> 2u];
                let v1031 = v1017 & 1u;
                let v1032 = v1031 * 16u;
                let v1033 = v1032 & 31u;
                let v1034 = v1030 >> v1033;
                let v1035 = v1034 & 65535u;
                p107 = v1035;
                break;
              }
              let v1036 = v1017 >> 2u;
              let v1037 = v1036 * 4u;
              let v1038 = v1037 >> 2u;
              let v1039 = CW[(v1038 * 4u) >> 2u];
              let v1040 = v1017 & 3u;
              let v1041 = v1040 * 8u;
              let v1042 = v1041 & 31u;
              let v1043 = v1039 >> v1042;
              let v1044 = v1043 & 255u;
              p107 = v1044;
              break;
            }
            loop {
              if v959 {
                loop {
                  let v1045 = p107 & 32768u;
                  let v1046 = v1045 << 16u;
                  let v1047 = p107 >> 10u;
                  let v1048 = v1047 & 31u;
                  let v1049 = p107 & 1023u;
                  let v1050 = (v1048 == 31u);
                  if v1050 {
                    let v1051 = v1046 | 2139095040u;
                    let v1052 = v1049 << 13u;
                    let v1053 = v1051 | v1052;
                    let v1054 = bitcast<f32>(v1053);
                    p108 = v1054;
                    break;
                  }
                  let v1055 = (v1048 == 0u);
                  if v1055 {
                    let v1056 = (v1049 == 0u);
                    if v1056 {
                      let v1057 = bitcast<f32>(v1046);
                      p108 = v1057;
                      break;
                    }
                    let v1058 = f32(v1049);
                    let v1059 = v1058 * 5.9604645E-8f;
                    let v1060 = bitcast<u32>(v1059);
                    let v1061 = v1060 | v1046;
                    let v1062 = bitcast<f32>(v1061);
                    p108 = v1062;
                    break;
                  }
                  let v1063 = v1048 + 112u;
                  let v1064 = v1063 << 23u;
                  let v1065 = v1046 | v1064;
                  let v1066 = v1049 << 13u;
                  let v1067 = v1065 | v1066;
                  let v1068 = bitcast<f32>(v1067);
                  p108 = v1068;
                  break;
                }
                p109 = p108;
                break;
              }
              let v1069 = (v247 == 2u);
              if v1069 {
                let v1070 = p107 << 16u;
                let v1071 = bitcast<f32>(v1070);
                p109 = v1071;
                break;
              }
              let v1072 = bitcast<f32>(p107);
              p109 = v1072;
              break;
            }
            let v1073 = p103 * p109;
            let v1074 = p94 + v1073;
            let v1075 = p95 + 1u;
            let v1076 = (v1075 == 32u);
            if v1076 {
              let v1077 = p93 + v1074;
              p110 = v1077;
              p111 = 0.0f;
              p112 = 0u;
            } else {
              p110 = p93;
              p111 = v1074;
              p112 = v1075;
            }
            p113 = p110;
            p114 = p111;
            p115 = p112;
            continuing {
              v1078 = p96 + 1u;
              p93 = p113;
              p94 = p114;
              p95 = p115;
              p96 = v1078;
            }
          }
          p116 = p93;
          p117 = p94;
          p118 = p95;
          continuing {
            v1079 = p91 + 1u;
            p88 = p116;
            p89 = p117;
            p90 = p118;
            p91 = v1079;
          }
        }
        continuing {
          let v1080 = p45 + 1u;
          p42 = p88;
          p43 = p89;
          p44 = p90;
          p45 = v1080;
        }
      }
      p46 = p42;
      p47 = p43;
    } else {
      let v1081 = cp[1][0];
      let v1082 = cp[4][0];
      let v1083 = v1081 / v1082;
      let v1084 = v899 / v1082;
      let v1085 = v900 / v1084;
      let v1086 = v900 % v1084;
      p7 = 0.0f;
      p8 = 0.0f;
      p9 = 0u;
      p10 = 0u;
      loop {
        let v1087 = (p10 < v1083);
        if !(v1087) {
          break;
        }
        let v1088 = v1085 * v1083;
        let v1089 = v1088 + p10;
        let v1090 = cp[5][0];
        let v1091 = v901 * v1081;
        let v1092 = v1091 + v1089;
        let v1093 = cp[1][1];
        let v1094 = v1092 * v1093;
        let v1095 = cp[1][2];
        let v1096 = v1094 * v1095;
        let v1097 = v1090 + v1096;
        let v1098 = cp[5][1];
        let v1099 = v1089 * v1084;
        let v1100 = v1099 + v1086;
        let v1101 = cp[2][0];
        let v1102 = v1100 * v1101;
        let v1103 = cp[2][1];
        let v1104 = v1102 * v1103;
        let v1105 = v1098 + v1104;
        p11 = p7;
        p12 = p8;
        p13 = p9;
        p14 = 0u;
        loop {
          let v1106 = (p14 < v1101);
          if !(v1106) {
            break;
          }
          let v1107 = cp[3][2];
          let v1108 = v897 + v1107;
          let v1109 = i32(v1108);
          let v1110 = cp[3][0];
          let v1111 = p14 * v1110;
          let v1112 = i32(v1111);
          let v1113 = v1109 - v1112;
          let v1114 = (v1113 < 0i);
          if v1114 {
            p15 = v1114;
          } else {
            let v1115 = u32(v1113);
            let v1116 = cp[2][2];
            let v1117 = v1115 % v1116;
            let v1118 = (v1117 != 0u);
            p15 = v1118;
          }
          if p15 {
            p39 = p11;
            p40 = p12;
            p41 = p13;
            continue;
          }
          let v1119 = u32(v1113);
          let v1120 = cp[2][2];
          let v1121 = v1119 / v1120;
          let v1122 = (v1121 >= v1093);
          if v1122 {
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
            let v1123 = (p19 < v1103);
            if !(v1123) {
              break;
            }
            let v1124 = cp[3][3];
            let v1125 = v894 + v1124;
            let v1126 = i32(v1125);
            let v1127 = cp[3][1];
            let v1128 = p19 * v1127;
            let v1129 = i32(v1128);
            let v1130 = v1126 - v1129;
            let v1131 = (v1130 < 0i);
            if v1131 {
              p20 = v1131;
            } else {
              let v1132 = u32(v1130);
              let v1133 = cp[2][3];
              let v1134 = v1132 % v1133;
              let v1135 = (v1134 != 0u);
              p20 = v1135;
            }
            if p20 {
              p36 = p16;
              p37 = p17;
              p38 = p18;
              continue;
            }
            let v1136 = u32(v1130);
            let v1137 = cp[2][3];
            let v1138 = v1136 / v1137;
            let v1139 = (v1138 >= v1095);
            if v1139 {
              p36 = p16;
              p37 = p17;
              p38 = p18;
              continue;
            }
            let v1140 = v1121 * v1095;
            let v1141 = v1097 + v1140;
            let v1142 = v1141 + v1138;
            loop {
              v1143 = (v247 == 1u);
              if v1143 {
                p21 = v1143;
              } else {
                let v1144 = (v247 == 2u);
                p21 = v1144;
              }
              if p21 {
                p23 = 2u;
                break;
              }
              let v1145 = (v247 == 6u);
              if v1145 {
                p22 = v1145;
              } else {
                let v1146 = (v247 == 7u);
                p22 = v1146;
              }
              if p22 {
                p23 = 1u;
                break;
              }
              let v1147 = (v247 == 5u);
              if v1147 {
                p23 = 8u;
                break;
              }
              p23 = 4u;
              break;
            }
            loop {
              let v1148 = (p23 == 4u);
              if v1148 {
                let v1149 = v1142 * 4u;
                let v1150 = v1149 >> 2u;
                let v1151 = CX[(v1150 * 4u) >> 2u];
                p24 = v1151;
                break;
              }
              let v1152 = (p23 == 2u);
              if v1152 {
                let v1153 = v1142 >> 1u;
                let v1154 = v1153 * 4u;
                let v1155 = v1154 >> 2u;
                let v1156 = CX[(v1155 * 4u) >> 2u];
                let v1157 = v1142 & 1u;
                let v1158 = v1157 * 16u;
                let v1159 = v1158 & 31u;
                let v1160 = v1156 >> v1159;
                let v1161 = v1160 & 65535u;
                p24 = v1161;
                break;
              }
              let v1162 = v1142 >> 2u;
              let v1163 = v1162 * 4u;
              let v1164 = v1163 >> 2u;
              let v1165 = CX[(v1164 * 4u) >> 2u];
              let v1166 = v1142 & 3u;
              let v1167 = v1166 * 8u;
              let v1168 = v1167 & 31u;
              let v1169 = v1165 >> v1168;
              let v1170 = v1169 & 255u;
              p24 = v1170;
              break;
            }
            loop {
              if v1143 {
                loop {
                  let v1171 = p24 & 32768u;
                  let v1172 = v1171 << 16u;
                  let v1173 = p24 >> 10u;
                  let v1174 = v1173 & 31u;
                  let v1175 = p24 & 1023u;
                  let v1176 = (v1174 == 31u);
                  if v1176 {
                    let v1177 = v1172 | 2139095040u;
                    let v1178 = v1175 << 13u;
                    let v1179 = v1177 | v1178;
                    let v1180 = bitcast<f32>(v1179);
                    p25 = v1180;
                    break;
                  }
                  let v1181 = (v1174 == 0u);
                  if v1181 {
                    let v1182 = (v1175 == 0u);
                    if v1182 {
                      let v1183 = bitcast<f32>(v1172);
                      p25 = v1183;
                      break;
                    }
                    let v1184 = f32(v1175);
                    let v1185 = v1184 * 5.9604645E-8f;
                    let v1186 = bitcast<u32>(v1185);
                    let v1187 = v1186 | v1172;
                    let v1188 = bitcast<f32>(v1187);
                    p25 = v1188;
                    break;
                  }
                  let v1189 = v1174 + 112u;
                  let v1190 = v1189 << 23u;
                  let v1191 = v1172 | v1190;
                  let v1192 = v1175 << 13u;
                  let v1193 = v1191 | v1192;
                  let v1194 = bitcast<f32>(v1193);
                  p25 = v1194;
                  break;
                }
                p26 = p25;
                break;
              }
              let v1195 = (v247 == 2u);
              if v1195 {
                let v1196 = p24 << 16u;
                let v1197 = bitcast<f32>(v1196);
                p26 = v1197;
                break;
              }
              let v1198 = bitcast<f32>(p24);
              p26 = v1198;
              break;
            }
            let v1199 = p14 * v1103;
            let v1200 = v1105 + v1199;
            let v1201 = v1200 + p19;
            loop {
              if v1143 {
                p27 = v1143;
              } else {
                let v1202 = (v247 == 2u);
                p27 = v1202;
              }
              if p27 {
                p29 = 2u;
                break;
              }
              let v1203 = (v247 == 6u);
              if v1203 {
                p28 = v1203;
              } else {
                let v1204 = (v247 == 7u);
                p28 = v1204;
              }
              if p28 {
                p29 = 1u;
                break;
              }
              let v1205 = (v247 == 5u);
              if v1205 {
                p29 = 8u;
                break;
              }
              p29 = 4u;
              break;
            }
            loop {
              let v1206 = (p29 == 4u);
              if v1206 {
                let v1207 = v1201 * 4u;
                let v1208 = v1207 >> 2u;
                let v1209 = CW[(v1208 * 4u) >> 2u];
                p30 = v1209;
                break;
              }
              let v1210 = (p29 == 2u);
              if v1210 {
                let v1211 = v1201 >> 1u;
                let v1212 = v1211 * 4u;
                let v1213 = v1212 >> 2u;
                let v1214 = CW[(v1213 * 4u) >> 2u];
                let v1215 = v1201 & 1u;
                let v1216 = v1215 * 16u;
                let v1217 = v1216 & 31u;
                let v1218 = v1214 >> v1217;
                let v1219 = v1218 & 65535u;
                p30 = v1219;
                break;
              }
              let v1220 = v1201 >> 2u;
              let v1221 = v1220 * 4u;
              let v1222 = v1221 >> 2u;
              let v1223 = CW[(v1222 * 4u) >> 2u];
              let v1224 = v1201 & 3u;
              let v1225 = v1224 * 8u;
              let v1226 = v1225 & 31u;
              let v1227 = v1223 >> v1226;
              let v1228 = v1227 & 255u;
              p30 = v1228;
              break;
            }
            loop {
              if v1143 {
                loop {
                  let v1229 = p30 & 32768u;
                  let v1230 = v1229 << 16u;
                  let v1231 = p30 >> 10u;
                  let v1232 = v1231 & 31u;
                  let v1233 = p30 & 1023u;
                  let v1234 = (v1232 == 31u);
                  if v1234 {
                    let v1235 = v1230 | 2139095040u;
                    let v1236 = v1233 << 13u;
                    let v1237 = v1235 | v1236;
                    let v1238 = bitcast<f32>(v1237);
                    p31 = v1238;
                    break;
                  }
                  let v1239 = (v1232 == 0u);
                  if v1239 {
                    let v1240 = (v1233 == 0u);
                    if v1240 {
                      let v1241 = bitcast<f32>(v1230);
                      p31 = v1241;
                      break;
                    }
                    let v1242 = f32(v1233);
                    let v1243 = v1242 * 5.9604645E-8f;
                    let v1244 = bitcast<u32>(v1243);
                    let v1245 = v1244 | v1230;
                    let v1246 = bitcast<f32>(v1245);
                    p31 = v1246;
                    break;
                  }
                  let v1247 = v1232 + 112u;
                  let v1248 = v1247 << 23u;
                  let v1249 = v1230 | v1248;
                  let v1250 = v1233 << 13u;
                  let v1251 = v1249 | v1250;
                  let v1252 = bitcast<f32>(v1251);
                  p31 = v1252;
                  break;
                }
                p32 = p31;
                break;
              }
              let v1253 = (v247 == 2u);
              if v1253 {
                let v1254 = p30 << 16u;
                let v1255 = bitcast<f32>(v1254);
                p32 = v1255;
                break;
              }
              let v1256 = bitcast<f32>(p30);
              p32 = v1256;
              break;
            }
            let v1257 = p26 * p32;
            let v1258 = p17 + v1257;
            let v1259 = p18 + 1u;
            let v1260 = (v1259 == 32u);
            if v1260 {
              let v1261 = p16 + v1258;
              p33 = v1261;
              p34 = 0.0f;
              p35 = 0u;
            } else {
              p33 = p16;
              p34 = v1258;
              p35 = v1259;
            }
            p36 = p33;
            p37 = p34;
            p38 = p35;
            continuing {
              v1262 = p19 + 1u;
              p16 = p36;
              p17 = p37;
              p18 = p38;
              p19 = v1262;
            }
          }
          p39 = p16;
          p40 = p17;
          p41 = p18;
          continuing {
            v1263 = p14 + 1u;
            p11 = p39;
            p12 = p40;
            p13 = p41;
            p14 = v1263;
          }
        }
        continuing {
          let v1264 = p10 + 1u;
          p7 = p11;
          p8 = p12;
          p9 = p13;
          p10 = v1264;
        }
      }
      p46 = p7;
      p47 = p8;
    }
    let v1265 = p46 + p47;
    let v1266 = cp[7][0];
    let v1267 = v1266 & 1u;
    let v1268 = (v1267 != 0u);
    if v1268 {
      let v1269 = cp[5][2];
      let v1270 = v1269 + v900;
      loop {
        v1271 = (v247 == 1u);
        if v1271 {
          p48 = v1271;
        } else {
          let v1272 = (v247 == 2u);
          p48 = v1272;
        }
        if p48 {
          p50 = 2u;
          break;
        }
        let v1273 = (v247 == 6u);
        if v1273 {
          p49 = v1273;
        } else {
          let v1274 = (v247 == 7u);
          p49 = v1274;
        }
        if p49 {
          p50 = 1u;
          break;
        }
        let v1275 = (v247 == 5u);
        if v1275 {
          p50 = 8u;
          break;
        }
        p50 = 4u;
        break;
      }
      loop {
        let v1276 = (p50 == 4u);
        if v1276 {
          let v1277 = v1270 * 4u;
          let v1278 = v1277 >> 2u;
          let v1279 = CB[(v1278 * 4u) >> 2u];
          p51 = v1279;
          break;
        }
        let v1280 = (p50 == 2u);
        if v1280 {
          let v1281 = v1270 >> 1u;
          let v1282 = v1281 * 4u;
          let v1283 = v1282 >> 2u;
          let v1284 = CB[(v1283 * 4u) >> 2u];
          let v1285 = v1270 & 1u;
          let v1286 = v1285 * 16u;
          let v1287 = v1286 & 31u;
          let v1288 = v1284 >> v1287;
          let v1289 = v1288 & 65535u;
          p51 = v1289;
          break;
        }
        let v1290 = v1270 >> 2u;
        let v1291 = v1290 * 4u;
        let v1292 = v1291 >> 2u;
        let v1293 = CB[(v1292 * 4u) >> 2u];
        let v1294 = v1270 & 3u;
        let v1295 = v1294 * 8u;
        let v1296 = v1295 & 31u;
        let v1297 = v1293 >> v1296;
        let v1298 = v1297 & 255u;
        p51 = v1298;
        break;
      }
      loop {
        if v1271 {
          loop {
            let v1299 = p51 & 32768u;
            let v1300 = v1299 << 16u;
            let v1301 = p51 >> 10u;
            let v1302 = v1301 & 31u;
            let v1303 = p51 & 1023u;
            let v1304 = (v1302 == 31u);
            if v1304 {
              let v1305 = v1300 | 2139095040u;
              let v1306 = v1303 << 13u;
              let v1307 = v1305 | v1306;
              let v1308 = bitcast<f32>(v1307);
              p52 = v1308;
              break;
            }
            let v1309 = (v1302 == 0u);
            if v1309 {
              let v1310 = (v1303 == 0u);
              if v1310 {
                let v1311 = bitcast<f32>(v1300);
                p52 = v1311;
                break;
              }
              let v1312 = f32(v1303);
              let v1313 = v1312 * 5.9604645E-8f;
              let v1314 = bitcast<u32>(v1313);
              let v1315 = v1314 | v1300;
              let v1316 = bitcast<f32>(v1315);
              p52 = v1316;
              break;
            }
            let v1317 = v1302 + 112u;
            let v1318 = v1317 << 23u;
            let v1319 = v1300 | v1318;
            let v1320 = v1303 << 13u;
            let v1321 = v1319 | v1320;
            let v1322 = bitcast<f32>(v1321);
            p52 = v1322;
            break;
          }
          p53 = p52;
          break;
        }
        let v1323 = (v247 == 2u);
        if v1323 {
          let v1324 = p51 << 16u;
          let v1325 = bitcast<f32>(v1324);
          p53 = v1325;
          break;
        }
        let v1326 = bitcast<f32>(p51);
        p53 = v1326;
        break;
      }
      let v1327 = v1265 + p53;
      p54 = v1327;
    } else {
      p54 = v1265;
    }
    let v1328 = v1266 & 2u;
    let v1329 = (v1328 != 0u);
    if v1329 {
      let v1330 = cp[5][3];
      let v1331 = v1330 + v892;
      loop {
        v1332 = (v247 == 1u);
        if v1332 {
          p55 = v1332;
        } else {
          let v1333 = (v247 == 2u);
          p55 = v1333;
        }
        if p55 {
          p57 = 2u;
          break;
        }
        let v1334 = (v247 == 6u);
        if v1334 {
          p56 = v1334;
        } else {
          let v1335 = (v247 == 7u);
          p56 = v1335;
        }
        if p56 {
          p57 = 1u;
          break;
        }
        let v1336 = (v247 == 5u);
        if v1336 {
          p57 = 8u;
          break;
        }
        p57 = 4u;
        break;
      }
      loop {
        let v1337 = (p57 == 4u);
        if v1337 {
          let v1338 = v1331 * 4u;
          let v1339 = v1338 >> 2u;
          let v1340 = CR[(v1339 * 4u) >> 2u];
          p58 = v1340;
          break;
        }
        let v1341 = (p57 == 2u);
        if v1341 {
          let v1342 = v1331 >> 1u;
          let v1343 = v1342 * 4u;
          let v1344 = v1343 >> 2u;
          let v1345 = CR[(v1344 * 4u) >> 2u];
          let v1346 = v1331 & 1u;
          let v1347 = v1346 * 16u;
          let v1348 = v1347 & 31u;
          let v1349 = v1345 >> v1348;
          let v1350 = v1349 & 65535u;
          p58 = v1350;
          break;
        }
        let v1351 = v1331 >> 2u;
        let v1352 = v1351 * 4u;
        let v1353 = v1352 >> 2u;
        let v1354 = CR[(v1353 * 4u) >> 2u];
        let v1355 = v1331 & 3u;
        let v1356 = v1355 * 8u;
        let v1357 = v1356 & 31u;
        let v1358 = v1354 >> v1357;
        let v1359 = v1358 & 255u;
        p58 = v1359;
        break;
      }
      loop {
        if v1332 {
          loop {
            let v1360 = p58 & 32768u;
            let v1361 = v1360 << 16u;
            let v1362 = p58 >> 10u;
            let v1363 = v1362 & 31u;
            let v1364 = p58 & 1023u;
            let v1365 = (v1363 == 31u);
            if v1365 {
              let v1366 = v1361 | 2139095040u;
              let v1367 = v1364 << 13u;
              let v1368 = v1366 | v1367;
              let v1369 = bitcast<f32>(v1368);
              p59 = v1369;
              break;
            }
            let v1370 = (v1363 == 0u);
            if v1370 {
              let v1371 = (v1364 == 0u);
              if v1371 {
                let v1372 = bitcast<f32>(v1361);
                p59 = v1372;
                break;
              }
              let v1373 = f32(v1364);
              let v1374 = v1373 * 5.9604645E-8f;
              let v1375 = bitcast<u32>(v1374);
              let v1376 = v1375 | v1361;
              let v1377 = bitcast<f32>(v1376);
              p59 = v1377;
              break;
            }
            let v1378 = v1363 + 112u;
            let v1379 = v1378 << 23u;
            let v1380 = v1361 | v1379;
            let v1381 = v1364 << 13u;
            let v1382 = v1380 | v1381;
            let v1383 = bitcast<f32>(v1382);
            p59 = v1383;
            break;
          }
          p60 = p59;
          break;
        }
        let v1384 = (v247 == 2u);
        if v1384 {
          let v1385 = p58 << 16u;
          let v1386 = bitcast<f32>(v1385);
          p60 = v1386;
          break;
        }
        let v1387 = bitcast<f32>(p58);
        p60 = v1387;
        break;
      }
      let v1388 = p54 + p60;
      p61 = v1388;
    } else {
      p61 = p54;
    }
    let v1389 = cp[6][1];
    let v1390 = bitcast<f32>(cp[6][2]);
    let v1391 = bitcast<f32>(cp[6][3]);
    loop {
      switch v1389 {
        case 1u: {
          let v1392 = bitcast<u32>(p61);
          let v1393 = v1392 ^ 2147483648u;
          let v1394 = bitcast<f32>(v1393);
          p85 = v1394;
          p86 = true;
        }
        case 2u: {
          let v1395 = bitcast<u32>(p61);
          let v1396 = v1395 & 2147483647u;
          let v1397 = bitcast<f32>(v1396);
          p85 = v1397;
          p86 = true;
        }
        case 3u: {
          let v1398 = sqrt(p61);
          p85 = v1398;
          p86 = true;
        }
        case 4u: {
          let v1399 = 1.0f / p61;
          p85 = v1399;
          p86 = true;
        }
        case 5u: {
          let v1400 = exp(p61);
          p85 = v1400;
          p86 = true;
        }
        case 6u: {
          let v1401 = log(p61);
          p85 = v1401;
          p86 = true;
        }
        case 7u: {
          let v1402 = abs(p61);
          let v1403 = min(v1402, 20.0f);
          let v1404 = -2.0f * v1403;
          let v1405 = exp(v1404);
          let v1406 = 1.0f - v1405;
          let v1407 = 1.0f + v1405;
          let v1408 = v1406 / v1407;
          let v1409 = (p61 < 0.0f);
          if v1409 {
            let v1410 = -v1408;
            p84 = v1410;
          } else {
            let v1411 = bitcast<u32>(p61);
            let v1412 = v1411 & 2139095040u;
            let v1413 = (v1412 == 2139095040u);
            if v1413 {
              let v1414 = v1411 & 8388607u;
              let v1415 = (v1414 != 0u);
              p82 = v1415;
            } else {
              p82 = v1413;
            }
            if p82 {
              p83 = p61;
            } else {
              p83 = v1408;
            }
            p84 = p83;
          }
          p85 = p84;
          p86 = true;
        }
        case 8u: {
          loop {
            let v1416 = abs(p61);
            let v1417 = (v1416 >= 3.9f);
            if v1417 {
              let v1418 = (p61 < 0.0f);
              if v1418 {
                p80 = -1.0f;
              } else {
                p80 = 1.0f;
              }
              p81 = p80;
              break;
            }
            let v1419 = v1416 * v1416;
            p75 = v1416;
            p76 = v1416;
            p77 = 0u;
            loop {
              let v1420 = (p77 < 80u);
              if !(v1420) {
                p78 = p76;
                break;
              }
              let v1421 = 2.0f * v1419;
              let v1422 = p75 * v1421;
              let v1423 = 2u * p77;
              let v1424 = v1423 + 3u;
              let v1425 = f32(v1424);
              let v1426 = v1422 / v1425;
              let v1427 = p76 + v1426;
              let v1428 = v1427 * 1E-8f;
              let v1429 = (v1426 < v1428);
              if v1429 {
                p78 = v1427;
                break;
              }
              continuing {
                let v1430 = p77 + 1u;
                p75 = v1426;
                p76 = v1427;
                p77 = v1430;
              }
            }
            let v1431 = -v1419;
            let v1432 = exp(v1431);
            let v1433 = 1.1283792f * v1432;
            let v1434 = v1433 * p78;
            let v1435 = (p61 < 0.0f);
            if v1435 {
              let v1436 = -v1434;
              p79 = v1436;
            } else {
              p79 = v1434;
            }
            p81 = p79;
            break;
          }
          p85 = p81;
          p86 = true;
        }
        case 9u: {
          let v1437 = -p61;
          let v1438 = exp(v1437);
          let v1439 = 1.0f + v1438;
          let v1440 = 1.0f / v1439;
          p85 = v1440;
          p86 = true;
        }
        case 10u: {
          let v1441 = bitcast<u32>(p61);
          let v1442 = v1441 & 2139095040u;
          let v1443 = (v1442 == 2139095040u);
          if v1443 {
            let v1444 = v1441 & 8388607u;
            let v1445 = (v1444 != 0u);
            p73 = v1445;
          } else {
            p73 = v1443;
          }
          if p73 {
            p74 = p61;
          } else {
            let v1446 = max(p61, 0.0f);
            p74 = v1446;
          }
          p85 = p74;
          p86 = true;
        }
        case 11u: {
          let v1447 = p61 * 0.70710677f;
          loop {
            let v1448 = abs(v1447);
            let v1449 = (v1448 >= 3.9f);
            if v1449 {
              let v1450 = (v1447 < 0.0f);
              if v1450 {
                p71 = -1.0f;
              } else {
                p71 = 1.0f;
              }
              p72 = p71;
              break;
            }
            let v1451 = v1448 * v1448;
            p66 = v1448;
            p67 = v1448;
            p68 = 0u;
            loop {
              let v1452 = (p68 < 80u);
              if !(v1452) {
                p69 = p67;
                break;
              }
              let v1453 = 2.0f * v1451;
              let v1454 = p66 * v1453;
              let v1455 = 2u * p68;
              let v1456 = v1455 + 3u;
              let v1457 = f32(v1456);
              let v1458 = v1454 / v1457;
              let v1459 = p67 + v1458;
              let v1460 = v1459 * 1E-8f;
              let v1461 = (v1458 < v1460);
              if v1461 {
                p69 = v1459;
                break;
              }
              continuing {
                let v1462 = p68 + 1u;
                p66 = v1458;
                p67 = v1459;
                p68 = v1462;
              }
            }
            let v1463 = -v1451;
            let v1464 = exp(v1463);
            let v1465 = 1.1283792f * v1464;
            let v1466 = v1465 * p69;
            let v1467 = (v1447 < 0.0f);
            if v1467 {
              let v1468 = -v1466;
              p70 = v1468;
            } else {
              p70 = v1466;
            }
            p72 = p70;
            break;
          }
          let v1469 = 1.0f + p72;
          let v1470 = p61 * 0.5f;
          let v1471 = v1470 * v1469;
          p85 = v1471;
          p86 = true;
        }
        case 12u: {
          let v1472 = p61 * p61;
          let v1473 = v1472 * p61;
          let v1474 = 0.044715f * v1473;
          let v1475 = p61 + v1474;
          let v1476 = 0.7978846f * v1475;
          let v1477 = abs(v1476);
          let v1478 = min(v1477, 20.0f);
          let v1479 = -2.0f * v1478;
          let v1480 = exp(v1479);
          let v1481 = 1.0f - v1480;
          let v1482 = 1.0f + v1480;
          let v1483 = v1481 / v1482;
          let v1484 = (v1476 < 0.0f);
          if v1484 {
            let v1485 = -v1483;
            p65 = v1485;
          } else {
            let v1486 = bitcast<u32>(v1476);
            let v1487 = v1486 & 2139095040u;
            let v1488 = (v1487 == 2139095040u);
            if v1488 {
              let v1489 = v1486 & 8388607u;
              let v1490 = (v1489 != 0u);
              p63 = v1490;
            } else {
              p63 = v1488;
            }
            if p63 {
              p64 = v1476;
            } else {
              p64 = v1483;
            }
            p65 = p64;
          }
          let v1491 = 1.0f + p65;
          let v1492 = 0.5f * p61;
          let v1493 = v1492 * v1491;
          p85 = v1493;
          p86 = true;
        }
        case 13u: {
          let v1494 = -p61;
          let v1495 = exp(v1494);
          let v1496 = 1.0f + v1495;
          let v1497 = p61 / v1496;
          p85 = v1497;
          p86 = true;
        }
        case 14u: {
          let v1498 = v1390 * p61;
          let v1499 = v1498 + v1391;
          let v1500 = min(1.0f, v1499);
          let v1501 = max(0.0f, v1500);
          p85 = v1501;
          p86 = true;
        }
        case 15u: {
          let v1502 = p61 / 6.0f;
          let v1503 = v1502 + 0.5f;
          let v1504 = min(1.0f, v1503);
          let v1505 = max(0.0f, v1504);
          let v1506 = p61 * v1505;
          p85 = v1506;
          p86 = true;
        }
        case 16u: {
          let v1507 = max(p61, v1390);
          let v1508 = min(v1507, v1391);
          p85 = v1508;
          p86 = true;
        }
        case 17u: {
          let v1509 = (p61 >= 0.0f);
          if v1509 {
            p62 = p61;
          } else {
            let v1510 = v1390 * p61;
            p62 = v1510;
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
      let v1511 = bitcast<u32>(p87);
      let v1512 = v1511 >> 16u;
      let v1513 = v1512 & 32768u;
      let v1514 = v1511 & 2147483647u;
      let v1515 = (v1514 > 2139095040u);
      if v1515 {
        let v1516 = v1513 | 32256u;
        p125 = v1516;
        break;
      }
      let v1517 = (v1514 >= 1199566848u);
      if v1517 {
        let v1518 = v1513 | 31744u;
        p125 = v1518;
        break;
      }
      let v1519 = (v1514 < 855638017u);
      if v1519 {
        p125 = v1513;
        break;
      }
      let v1520 = v1514 >> 23u;
      let v1521 = (v1520 < 113u);
      if v1521 {
        let v1522 = v1514 & 8388607u;
        let v1523 = v1522 | 8388608u;
        let v1524 = 126u - v1520;
        let v1525 = v1524 & 31u;
        let v1526 = v1523 >> v1525;
        let v1527 = 1u << v1525;
        let v1528 = v1527 - 1u;
        let v1529 = v1523 & v1528;
        let v1530 = v1524 - 1u;
        let v1531 = v1530 & 31u;
        let v1532 = 1u << v1531;
        let v1533 = (v1529 > v1532);
        if v1533 {
          p123 = v1533;
        } else {
          let v1534 = (v1529 == v1532);
          if v1534 {
            let v1535 = v1526 & 1u;
            let v1536 = (v1535 != 0u);
            p122 = v1536;
          } else {
            p122 = v1534;
          }
          p123 = p122;
        }
        if p123 {
          let v1537 = v1526 + 1u;
          p124 = v1537;
        } else {
          p124 = v1526;
        }
        let v1538 = v1513 | p124;
        p125 = v1538;
        break;
      }
      let v1539 = v1514 & 8388607u;
      let v1540 = v1520 - 112u;
      let v1541 = v1540 << 10u;
      let v1542 = v1539 >> 13u;
      let v1543 = v1541 | v1542;
      let v1544 = v1539 & 8191u;
      let v1545 = (v1544 > 4096u);
      if v1545 {
        p120 = v1545;
      } else {
        let v1546 = (v1544 == 4096u);
        if v1546 {
          let v1547 = v1543 & 1u;
          let v1548 = (v1547 != 0u);
          p119 = v1548;
        } else {
          p119 = v1546;
        }
        p120 = p119;
      }
      if p120 {
        let v1549 = v1543 + 1u;
        p121 = v1549;
      } else {
        p121 = v1543;
      }
      let v1550 = v1513 | p121;
      p125 = v1550;
      break;
    }
    let v1551 = p5 * 16u;
    let v1552 = v1551 & 31u;
    let v1553 = 65535u << v1552;
    let v1554 = ~v1553;
    let v1555 = p4 & v1554;
    let v1556 = p125 << v1552;
    let v1557 = v1556 & v1553;
    let v1558 = v1555 | v1557;
    p126 = p87;
    p127 = v1558;
    continuing {
      v1559 = p5 + 1u;
      p3 = p126;
      p4 = p127;
      p5 = v1559;
    }
  }
  CO[(v882 * 4u) >> 2u] = p4;
  return;
}

@compute @workgroup_size(256, 1, 1)
fn CvDirect(@builtin(workgroup_id) a_CvDirect_gid: vec3<u32>, @builtin(local_invocation_id) a_CvDirect_tid: vec3<u32>) {
  let v1560 = a_CvDirect_gid;
  let v1561 = a_CvDirect_tid;
  CvDirect_2(v1560, v1561);
  return;
}

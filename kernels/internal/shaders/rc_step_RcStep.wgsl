var<private> kErfInv: array<f32, 80>;
@group(0) @binding(6) var<uniform> rp: array<vec4<u32>, 7>;
@group(0) @binding(0) var<storage, read_write> RR: array<u32>;
@group(0) @binding(1) var<storage, read_write> RB: array<u32>;
@group(0) @binding(2) var<storage, read_write> RP: array<u32>;
@group(0) @binding(3) var<storage, read_write> RL: array<u32>;
@group(0) @binding(4) var<storage, read_write> RX: array<u32>;
@group(0) @binding(5) var<storage, read_write> RS: array<u32>;
var<workgroup> sums: array<f32, 2048>;

fn RcStep_2(l0_gid: vec3<u32>, l1_tid: vec3<u32>) {
  var l2_rec: array<f32, 4>;
  var l3_pre: array<f32, 4>;
  var p5: u32;
  var p6: u32;
  var p7: u32;
  var p8: bool;
  var p9: u32;
  var p10: bool;
  var p11: u32;
  var p12: u32;
  var p13: bool;
  var p14: u32;
  var p15: u32;
  var p16: u32;
  var p17: u32;
  var p18: f32;
  var p19: f32;
  var p20: f32;
  var p21: f32;
  var p22: f32;
  var p23: f32;
  var p24: f32;
  var p25: f32;
  var p26: u32;
  var p27: f32;
  var p28: f32;
  var p29: f32;
  var p30: f32;
  var p31: f32;
  var p32: f32;
  var p33: f32;
  var p34: f32;
  var p35: bool;
  var p36: u32;
  var p37: u32;
  var p38: bool;
  var p39: bool;
  var p40: u32;
  var p41: u32;
  var p42: u32;
  var p43: bool;
  var p44: u32;
  var p45: f32;
  var p46: f32;
  var p47: f32;
  var p48: f32;
  var p49: f32;
  var p50: f32;
  var p51: u32;
  var p52: bool;
  var p53: bool;
  var p54: f32;
  var p55: f32;
  var p56: bool;
  var p57: f32;
  var p58: f32;
  var p59: f32;
  var p60: f32;
  var p61: bool;
  var p62: f32;
  var p63: bool;
  var p64: f32;
  var p65: f32;
  var p66: f32;
  var p67: bool;
  var p68: bool;
  var p69: f32;
  var p70: f32;
  var p71: bool;
  var p72: f32;
  var p73: f32;
  var p74: f32;
  var p75: f32;
  var p76: bool;
  var p77: f32;
  var p78: bool;
  var p79: f32;
  var p80: f32;
  var p81: f32;
  var p82: bool;
  var p83: bool;
  var p84: u32;
  var p85: u32;
  var p86: f32;
  var p87: f32;
  var p88: bool;
  var p89: bool;
  var p90: u32;
  var p91: u32;
  var p92: f32;
  var p93: f32;
  var p94: f32;
  var p95: f32;
  var p96: f32;
  var p97: f32;
  var p98: bool;
  var p99: bool;
  var p100: f32;
  var p101: f32;
  var p102: bool;
  var p103: f32;
  var p104: f32;
  var p105: f32;
  var p106: f32;
  var p107: bool;
  var p108: f32;
  var p109: bool;
  var p110: f32;
  var p111: f32;
  var p112: f32;
  var p113: bool;
  var p114: bool;
  var p115: f32;
  var p116: f32;
  var p117: bool;
  var p118: f32;
  var p119: f32;
  var p120: f32;
  var p121: f32;
  var p122: bool;
  var p123: f32;
  var p124: bool;
  var p125: f32;
  var p126: f32;
  var p127: f32;
  var p128: bool;
  var p129: bool;
  var p130: f32;
  var p131: f32;
  var p132: bool;
  var p133: f32;
  var p134: f32;
  var p135: f32;
  var p136: f32;
  var p137: bool;
  var p138: f32;
  var p139: bool;
  var p140: f32;
  var p141: f32;
  var p142: f32;
  var p143: bool;
  var p144: bool;
  var p145: u32;
  var p146: u32;
  var p147: f32;
  var p148: f32;
  var p149: bool;
  var p150: bool;
  var p151: u32;
  var p152: u32;
  var p153: f32;
  var p154: f32;
  var p155: bool;
  var p156: bool;
  var p157: u32;
  var p158: u32;
  var p159: f32;
  var p160: f32;
  var p161: f32;
  var p162: f32;
  var p163: f32;
  var p164: bool;
  var p165: bool;
  var p166: f32;
  var p167: f32;
  var p168: bool;
  var p169: f32;
  var p170: f32;
  var p171: f32;
  var p172: f32;
  var p173: bool;
  var p174: f32;
  var p175: bool;
  var p176: f32;
  var p177: f32;
  var p178: f32;
  var p179: bool;
  var p180: bool;
  var p181: f32;
  var p182: f32;
  var p183: bool;
  var p184: f32;
  var p185: f32;
  var p186: f32;
  var p187: f32;
  var p188: bool;
  var p189: f32;
  var p190: bool;
  var p191: f32;
  var p192: f32;
  var p193: f32;
  var p194: f32;
  var p195: bool;
  var p196: bool;
  var p197: f32;
  var p198: f32;
  var p199: bool;
  var p200: f32;
  var p201: f32;
  var p202: f32;
  var p203: f32;
  var p204: bool;
  var p205: f32;
  var p206: bool;
  var p207: f32;
  var p208: f32;
  var p209: f32;
  var p210: bool;
  var p211: bool;
  var p212: f32;
  var p213: f32;
  var p214: bool;
  var p215: f32;
  var p216: f32;
  var p217: f32;
  var p218: f32;
  var p219: bool;
  var p220: f32;
  var p221: bool;
  var p222: f32;
  var p223: f32;
  var p224: f32;
  var p225: f32;
  var p226: bool;
  var p227: f32;
  var p228: f32;
  var p229: f32;
  var p230: f32;
  var p231: bool;
  var p232: f32;
  var p233: bool;
  var p234: f32;
  var p235: f32;
  var p236: f32;
  var p237: bool;
  var p238: bool;
  var p239: f32;
  var p240: f32;
  var p241: bool;
  var p242: f32;
  var p243: f32;
  var p244: f32;
  var p245: f32;
  var p246: bool;
  var p247: f32;
  var p248: bool;
  var p249: f32;
  var p250: f32;
  var p251: f32;
  var p252: bool;
  var p253: bool;
  var p254: u32;
  var p255: u32;
  var p256: f32;
  var p257: f32;
  var p258: bool;
  var p259: bool;
  var p260: u32;
  var p261: u32;
  var p262: f32;
  var p263: f32;
  var p264: f32;
  var p265: f32;
  var p266: f32;
  var p267: f32;
  var p268: bool;
  var p269: bool;
  var p270: u32;
  var p271: u32;
  var p272: f32;
  var p273: f32;
  var p274: f32;
  var p275: f32;
  var p276: f32;
  var p277: f32;
  var p278: f32;
  var p279: f32;
  var p280: f32;
  var p281: f32;
  var v341: bool;
  var v629: bool;
  var v650: bool;
  var v671: bool;
  var v704: bool;
  var v924: bool;
  var v1099: bool;
  var v1109: bool;
  var v1520: bool;
  var v1530: bool;
  var v1699: bool;
  var v1709: bool;
  var v1873: bool;
  let v281 = rp[0][0];
  let v282 = v281 & 3u;
  let v283 = v281 >> 12u;
  let v284 = v283 & 3u;
  let v285 = v281 >> 8u;
  let v286 = v285 & 3u;
  let v287 = v281 & 1024u;
  let v288 = (v287 != 0u);
  if v288 {
    p5 = 2u;
  } else {
    p5 = 1u;
  }
  let v289 = (v282 == 2u);
  if v289 {
    p7 = 4u;
  } else {
    let v290 = (v282 == 1u);
    if v290 {
      p6 = 3u;
    } else {
      p6 = 1u;
    }
    p7 = p6;
  }
  let v291 = (v282 == 1u);
  if v291 {
    let v292 = (v284 == 1u);
    p8 = v292;
  } else {
    p8 = v291;
  }
  if p8 {
    p9 = 2u;
  } else {
    p9 = p7;
  }
  if v291 {
    let v293 = (v284 == 2u);
    p10 = v293;
  } else {
    p10 = v291;
  }
  if p10 {
    p11 = 1u;
    p12 = 2u;
  } else {
    p11 = p9;
    p12 = 0u;
  }
  let v294 = 32u / p11;
  let v295 = rp[0][3];
  let v296 = v295 + v294;
  let v297 = v296 - 1u;
  let v298 = v297 / v294;
  let v299 = rp[0][2];
  let v300 = v299 + 7u;
  let v301 = v300 / 8u;
  let v302 = l0_gid[1];
  let v303 = rp[6][1];
  let v304 = v302 * v303;
  let v305 = l0_gid[0];
  let v306 = v304 + v305;
  let v307 = v306 % v298;
  let v308 = v306 / v298;
  let v309 = v308 % v301;
  let v310 = v308 / v301;
  let v311 = (v310 >= p5);
  if v311 {
    return;
  }
  let v312 = l1_tid[0];
  let v313 = p5 * v299;
  let v314 = v313 * v295;
  let v315 = v312 >> 3u;
  let v316 = v312 & 7u;
  let v317 = v315 / p11;
  let v318 = v315 % p11;
  let v319 = v307 * v294;
  let v320 = v319 + v317;
  let v321 = p11 * v294;
  let v322 = (v315 < v321);
  if v322 {
    let v323 = (v320 < v295);
    p13 = v323;
  } else {
    p13 = v322;
  }
  let v324 = p12 + v318;
  let v325 = v324 * v295;
  let v326 = v325 + v320;
  if v289 {
    p15 = 4u;
  } else {
    if v291 {
      p14 = 3u;
    } else {
      p14 = 1u;
    }
    p15 = p14;
  }
  let v327 = rp[4][3];
  let v328 = v310 * p15;
  let v329 = v328 * v295;
  let v330 = v329 * v295;
  let v331 = v327 + v330;
  let v332 = v326 * v295;
  let v333 = v331 + v332;
  let v334 = (v284 == 2u);
  if v334 {
    p17 = 3u;
  } else {
    let v335 = rp[1][0];
    let v336 = (v335 == 0u);
    if v336 {
      p16 = 0u;
    } else {
      let v337 = 5u + v335;
      let v338 = v337 - 1u;
      p16 = v338;
    }
    p17 = p16;
  }
  if p13 {
    p18 = 0.0f;
    p19 = 0.0f;
    p20 = 0.0f;
    p21 = 0.0f;
    p22 = 0.0f;
    p23 = 0.0f;
    p24 = 0.0f;
    p25 = 0.0f;
    p26 = v316;
    loop {
      let v339 = (p26 < v295);
      if !(v339) {
        break;
      }
      let v340 = v333 + p26;
      loop {
        v341 = (v286 == 1u);
        if v341 {
          p268 = v341;
        } else {
          let v342 = (v286 == 2u);
          p268 = v342;
        }
        if p268 {
          p270 = 2u;
          break;
        }
        let v343 = (v286 == 6u);
        if v343 {
          p269 = v343;
        } else {
          let v344 = (v286 == 7u);
          p269 = v344;
        }
        if p269 {
          p270 = 1u;
          break;
        }
        let v345 = (v286 == 5u);
        if v345 {
          p270 = 8u;
          break;
        }
        p270 = 4u;
        break;
      }
      loop {
        let v346 = (p270 == 4u);
        if v346 {
          let v347 = v340 * 4u;
          let v348 = v347 >> 2u;
          let v349 = RR[(v348 * 4u) >> 2u];
          p271 = v349;
          break;
        }
        let v350 = (p270 == 2u);
        if v350 {
          let v351 = v340 >> 1u;
          let v352 = v351 * 4u;
          let v353 = v352 >> 2u;
          let v354 = RR[(v353 * 4u) >> 2u];
          let v355 = v340 & 1u;
          let v356 = v355 * 16u;
          let v357 = v356 & 31u;
          let v358 = v354 >> v357;
          let v359 = v358 & 65535u;
          p271 = v359;
          break;
        }
        let v360 = v340 >> 2u;
        let v361 = v360 * 4u;
        let v362 = v361 >> 2u;
        let v363 = RR[(v362 * 4u) >> 2u];
        let v364 = v340 & 3u;
        let v365 = v364 * 8u;
        let v366 = v365 & 31u;
        let v367 = v363 >> v366;
        let v368 = v367 & 255u;
        p271 = v368;
        break;
      }
      loop {
        if v341 {
          loop {
            let v369 = p271 & 32768u;
            let v370 = v369 << 16u;
            let v371 = p271 >> 10u;
            let v372 = v371 & 31u;
            let v373 = p271 & 1023u;
            let v374 = (v372 == 31u);
            if v374 {
              let v375 = v370 | 2139095040u;
              let v376 = v373 << 13u;
              let v377 = v375 | v376;
              let v378 = bitcast<f32>(v377);
              p272 = v378;
              break;
            }
            let v379 = (v372 == 0u);
            if v379 {
              let v380 = (v373 == 0u);
              if v380 {
                let v381 = bitcast<f32>(v370);
                p272 = v381;
                break;
              }
              let v382 = f32(v373);
              let v383 = v382 * 5.9604645E-8f;
              let v384 = bitcast<u32>(v383);
              let v385 = v384 | v370;
              let v386 = bitcast<f32>(v385);
              p272 = v386;
              break;
            }
            let v387 = v372 + 112u;
            let v388 = v387 << 23u;
            let v389 = v370 | v388;
            let v390 = v373 << 13u;
            let v391 = v389 | v390;
            let v392 = bitcast<f32>(v391);
            p272 = v392;
            break;
          }
          p273 = p272;
          break;
        }
        let v393 = (v286 == 2u);
        if v393 {
          let v394 = p271 << 16u;
          let v395 = bitcast<f32>(v394);
          p273 = v395;
          break;
        }
        let v396 = bitcast<f32>(p271);
        p273 = v396;
        break;
      }
      let v397 = rp[6][0];
      let v398 = p17 * v314;
      let v399 = v397 + v398;
      let v400 = v310 * v299;
      let v401 = v400 * v295;
      let v402 = v399 + v401;
      let v403 = v402 + p26;
      let v404 = v309 * 8u;
      let v405 = (v404 < v299);
      if v405 {
        let v406 = v404 + 0u;
        let v407 = v406 * v295;
        let v408 = v403 + v407;
        let v409 = v408 * 4u;
        let v410 = v409 >> 2u;
        let v411 = RS[(v410 * 4u) >> 2u];
        let v412 = bitcast<f32>(v411);
        let v413 = p273 * v412;
        let v414 = p18 + v413;
        p274 = v414;
      } else {
        p274 = p18;
      }
      let v415 = v404 + 1u;
      let v416 = (v415 < v299);
      if v416 {
        let v417 = v404 + 1u;
        let v418 = v417 * v295;
        let v419 = v403 + v418;
        let v420 = v419 * 4u;
        let v421 = v420 >> 2u;
        let v422 = RS[(v421 * 4u) >> 2u];
        let v423 = bitcast<f32>(v422);
        let v424 = p273 * v423;
        let v425 = p19 + v424;
        p275 = v425;
      } else {
        p275 = p19;
      }
      let v426 = v404 + 2u;
      let v427 = (v426 < v299);
      if v427 {
        let v428 = v404 + 2u;
        let v429 = v428 * v295;
        let v430 = v403 + v429;
        let v431 = v430 * 4u;
        let v432 = v431 >> 2u;
        let v433 = RS[(v432 * 4u) >> 2u];
        let v434 = bitcast<f32>(v433);
        let v435 = p273 * v434;
        let v436 = p20 + v435;
        p276 = v436;
      } else {
        p276 = p20;
      }
      let v437 = v404 + 3u;
      let v438 = (v437 < v299);
      if v438 {
        let v439 = v404 + 3u;
        let v440 = v439 * v295;
        let v441 = v403 + v440;
        let v442 = v441 * 4u;
        let v443 = v442 >> 2u;
        let v444 = RS[(v443 * 4u) >> 2u];
        let v445 = bitcast<f32>(v444);
        let v446 = p273 * v445;
        let v447 = p21 + v446;
        p277 = v447;
      } else {
        p277 = p21;
      }
      let v448 = v404 + 4u;
      let v449 = (v448 < v299);
      if v449 {
        let v450 = v404 + 4u;
        let v451 = v450 * v295;
        let v452 = v403 + v451;
        let v453 = v452 * 4u;
        let v454 = v453 >> 2u;
        let v455 = RS[(v454 * 4u) >> 2u];
        let v456 = bitcast<f32>(v455);
        let v457 = p273 * v456;
        let v458 = p22 + v457;
        p278 = v458;
      } else {
        p278 = p22;
      }
      let v459 = v404 + 5u;
      let v460 = (v459 < v299);
      if v460 {
        let v461 = v404 + 5u;
        let v462 = v461 * v295;
        let v463 = v403 + v462;
        let v464 = v463 * 4u;
        let v465 = v464 >> 2u;
        let v466 = RS[(v465 * 4u) >> 2u];
        let v467 = bitcast<f32>(v466);
        let v468 = p273 * v467;
        let v469 = p23 + v468;
        p279 = v469;
      } else {
        p279 = p23;
      }
      let v470 = v404 + 6u;
      let v471 = (v470 < v299);
      if v471 {
        let v472 = v404 + 6u;
        let v473 = v472 * v295;
        let v474 = v403 + v473;
        let v475 = v474 * 4u;
        let v476 = v475 >> 2u;
        let v477 = RS[(v476 * 4u) >> 2u];
        let v478 = bitcast<f32>(v477);
        let v479 = p273 * v478;
        let v480 = p24 + v479;
        p280 = v480;
      } else {
        p280 = p24;
      }
      let v481 = v404 + 7u;
      let v482 = (v481 < v299);
      if v482 {
        let v483 = v404 + 7u;
        let v484 = v483 * v295;
        let v485 = v403 + v484;
        let v486 = v485 * 4u;
        let v487 = v486 >> 2u;
        let v488 = RS[(v487 * 4u) >> 2u];
        let v489 = bitcast<f32>(v488);
        let v490 = p273 * v489;
        let v491 = p25 + v490;
        p281 = v491;
      } else {
        p281 = p25;
      }
      continuing {
        let v492 = p26 + 8u;
        p18 = p274;
        p19 = p275;
        p20 = p276;
        p21 = p277;
        p22 = p278;
        p23 = p279;
        p24 = p280;
        p25 = p281;
        p26 = v492;
      }
    }
    p27 = p18;
    p28 = p19;
    p29 = p20;
    p30 = p21;
    p31 = p22;
    p32 = p23;
    p33 = p24;
    p34 = p25;
  } else {
    p27 = 0.0f;
    p28 = 0.0f;
    p29 = 0.0f;
    p30 = 0.0f;
    p31 = 0.0f;
    p32 = 0.0f;
    p33 = 0.0f;
    p34 = 0.0f;
  }
  let v493 = v315 * 8u;
  let v494 = v493 * 8u;
  let v495 = v494 + v316;
  sums[v495] = p27;
  let v496 = v495 + 8u;
  sums[v496] = p28;
  let v497 = v495 + 16u;
  sums[v497] = p29;
  let v498 = v495 + 24u;
  sums[v498] = p30;
  let v499 = v495 + 32u;
  sums[v499] = p31;
  let v500 = v495 + 40u;
  sums[v500] = p32;
  let v501 = v495 + 48u;
  sums[v501] = p33;
  let v502 = v495 + 56u;
  sums[v502] = p34;
  workgroupBarrier();
  let v503 = v294 * 8u;
  let v504 = (v312 >= v503);
  if v504 {
    return;
  }
  let v505 = v319 + v315;
  let v506 = v309 * 8u;
  let v507 = v506 + v316;
  let v508 = (v505 >= v295);
  if v508 {
    p35 = v508;
  } else {
    let v509 = (v507 >= v299);
    p35 = v509;
  }
  if p35 {
    return;
  }
  let v510 = rp[0][1];
  let v511 = v281 & 64u;
  let v512 = (v511 != 0u);
  if v512 {
    let v513 = rp[5][2];
    let v514 = v513 + v507;
    let v515 = v514 * 4u;
    let v516 = v515 >> 2u;
    let v517 = RL[(v516 * 4u) >> 2u];
    let v518 = bitcast<i32>(v517);
    let v519 = i32(v510);
    let v520 = clamp(v518, 0i, v519);
    let v521 = u32(v520);
    p36 = v521;
  } else {
    p36 = v510;
  }
  let v522 = rp[6][0];
  let v523 = rp[1][0];
  let v524 = (v523 == 0u);
  if v524 {
    p37 = 0u;
  } else {
    let v525 = 5u + v523;
    let v526 = v525 - 1u;
    p37 = v526;
  }
  let v527 = p37 * v314;
  let v528 = v522 + v527;
  let v529 = v310 * v299;
  let v530 = v529 + v507;
  let v531 = v530 * v295;
  let v532 = v528 + v531;
  let v533 = v532 + v505;
  let v534 = 5u + v523;
  let v535 = v534 * v314;
  let v536 = v522 + v535;
  let v537 = v536 + v531;
  let v538 = v537 + v505;
  let v539 = v522 + v314;
  let v540 = v539 + v531;
  let v541 = v540 + v505;
  let v542 = 2u * v314;
  let v543 = v522 + v542;
  let v544 = v543 + v531;
  let v545 = v544 + v505;
  let v546 = 3u * v314;
  let v547 = v522 + v546;
  let v548 = v547 + v531;
  let v549 = v548 + v505;
  let v550 = v533 * 4u;
  let v551 = v550 >> 2u;
  let v552 = RS[(v551 * 4u) >> 2u];
  let v553 = bitcast<f32>(v552);
  let v554 = (v523 < p36);
  let v555 = !v554;
  if v555 {
    let v556 = (v284 != 1u);
    if v556 {
      let v557 = v538 * 4u;
      let v558 = v557 >> 2u;
      RS[(v558 * 4u) >> 2u] = v552;
    }
    return;
  }
  let v559 = v281 & 2048u;
  let v560 = (v559 != 0u);
  if v560 {
    p39 = v560;
  } else {
    if v288 {
      let v561 = (v310 == 1u);
      p38 = v561;
    } else {
      p38 = v288;
    }
    p39 = p38;
  }
  if p39 {
    let v562 = p36 - 1u;
    let v563 = v562 - v523;
    p40 = v563;
  } else {
    p40 = v523;
  }
  let v564 = v281 & 128u;
  let v565 = (v564 != 0u);
  if v565 {
    let v566 = v507 * v510;
    let v567 = v566 + p40;
    p41 = v567;
  } else {
    let v568 = p40 * v299;
    let v569 = v568 + v507;
    p41 = v569;
  }
  let v570 = rp[5][3];
  let v571 = v310 * v510;
  let v572 = v571 * v299;
  let v573 = v572 + p41;
  let v574 = v573 * p15;
  let v575 = v574 * v295;
  let v576 = v570 + v575;
  let v577 = v281 & 16u;
  let v578 = (v577 != 0u);
  let v579 = rp[5][0];
  let v580 = v310 * 2u;
  let v581 = v580 * p15;
  let v582 = v581 * v295;
  let v583 = v579 + v582;
  l2_rec = array<f32, 4>();
  p42 = 0u;
  loop {
    let v584 = (p42 < 4u);
    if !(v584) {
      break;
    }
    let v585 = (p42 < p11);
    if v585 {
      let v586 = v315 * p11;
      let v587 = v586 + p42;
      let v588 = v587 * 8u;
      let v589 = v588 + v316;
      let v590 = v589 * 8u;
      let v591 = sums[v590];
      let v592 = v590 + 1u;
      let v593 = sums[v592];
      let v594 = v590 + 2u;
      let v595 = sums[v594];
      let v596 = v590 + 3u;
      let v597 = sums[v596];
      let v598 = v590 + 4u;
      let v599 = sums[v598];
      let v600 = v590 + 5u;
      let v601 = sums[v600];
      let v602 = v590 + 6u;
      let v603 = sums[v602];
      let v604 = v590 + 7u;
      let v605 = sums[v604];
      let v606 = v591 + v599;
      let v607 = v595 + v603;
      let v608 = v606 + v607;
      let v609 = v593 + v601;
      let v610 = v597 + v605;
      let v611 = v609 + v610;
      let v612 = v608 + v611;
      p267 = v612;
    } else {
      p267 = 0.0f;
    }
    l2_rec[p42] = p267;
    continuing {
      let v613 = p42 + 1u;
      p42 = v613;
    }
  }
  if p39 {
    p43 = v288;
  } else {
    p43 = p39;
  }
  if p43 {
    p44 = 3u;
  } else {
    p44 = 0u;
  }
  let v614 = rp[1][2];
  let v615 = 4u * p44;
  let v616 = v615 & 31u;
  let v617 = v614 >> v616;
  let v618 = v617 & 15u;
  let v619 = p44 + 1u;
  let v620 = 4u * v619;
  let v621 = v620 & 31u;
  let v622 = v614 >> v621;
  let v623 = v622 & 15u;
  let v624 = p44 + 2u;
  let v625 = 4u * v624;
  let v626 = v625 & 31u;
  let v627 = v614 >> v626;
  let v628 = v627 & 15u;
  loop {
    v629 = (p44 == 0u);
    if v629 {
      let v630 = bitcast<f32>(rp[1][3]);
      p45 = v630;
      break;
    }
    let v631 = (p44 == 1u);
    if v631 {
      let v632 = bitcast<f32>(rp[2][0]);
      p45 = v632;
      break;
    }
    let v633 = (p44 == 2u);
    if v633 {
      let v634 = bitcast<f32>(rp[2][1]);
      p45 = v634;
      break;
    }
    let v635 = (p44 == 3u);
    if v635 {
      let v636 = bitcast<f32>(rp[2][2]);
      p45 = v636;
      break;
    }
    let v637 = (p44 == 4u);
    if v637 {
      let v638 = bitcast<f32>(rp[2][3]);
      p45 = v638;
      break;
    }
    let v639 = bitcast<f32>(rp[3][0]);
    p45 = v639;
    break;
  }
  loop {
    if v629 {
      let v640 = bitcast<f32>(rp[3][1]);
      p46 = v640;
      break;
    }
    let v641 = (p44 == 1u);
    if v641 {
      let v642 = bitcast<f32>(rp[3][2]);
      p46 = v642;
      break;
    }
    let v643 = (p44 == 2u);
    if v643 {
      let v644 = bitcast<f32>(rp[3][3]);
      p46 = v644;
      break;
    }
    let v645 = (p44 == 3u);
    if v645 {
      let v646 = bitcast<f32>(rp[4][0]);
      p46 = v646;
      break;
    }
    let v647 = (p44 == 4u);
    if v647 {
      let v648 = bitcast<f32>(rp[4][1]);
      p46 = v648;
      break;
    }
    let v649 = bitcast<f32>(rp[4][2]);
    p46 = v649;
    break;
  }
  loop {
    v650 = (v619 == 0u);
    if v650 {
      let v651 = bitcast<f32>(rp[1][3]);
      p47 = v651;
      break;
    }
    let v652 = (v619 == 1u);
    if v652 {
      let v653 = bitcast<f32>(rp[2][0]);
      p47 = v653;
      break;
    }
    let v654 = (v619 == 2u);
    if v654 {
      let v655 = bitcast<f32>(rp[2][1]);
      p47 = v655;
      break;
    }
    let v656 = (v619 == 3u);
    if v656 {
      let v657 = bitcast<f32>(rp[2][2]);
      p47 = v657;
      break;
    }
    let v658 = (v619 == 4u);
    if v658 {
      let v659 = bitcast<f32>(rp[2][3]);
      p47 = v659;
      break;
    }
    let v660 = bitcast<f32>(rp[3][0]);
    p47 = v660;
    break;
  }
  loop {
    if v650 {
      let v661 = bitcast<f32>(rp[3][1]);
      p48 = v661;
      break;
    }
    let v662 = (v619 == 1u);
    if v662 {
      let v663 = bitcast<f32>(rp[3][2]);
      p48 = v663;
      break;
    }
    let v664 = (v619 == 2u);
    if v664 {
      let v665 = bitcast<f32>(rp[3][3]);
      p48 = v665;
      break;
    }
    let v666 = (v619 == 3u);
    if v666 {
      let v667 = bitcast<f32>(rp[4][0]);
      p48 = v667;
      break;
    }
    let v668 = (v619 == 4u);
    if v668 {
      let v669 = bitcast<f32>(rp[4][1]);
      p48 = v669;
      break;
    }
    let v670 = bitcast<f32>(rp[4][2]);
    p48 = v670;
    break;
  }
  loop {
    v671 = (v624 == 0u);
    if v671 {
      let v672 = bitcast<f32>(rp[1][3]);
      p49 = v672;
      break;
    }
    let v673 = (v624 == 1u);
    if v673 {
      let v674 = bitcast<f32>(rp[2][0]);
      p49 = v674;
      break;
    }
    let v675 = (v624 == 2u);
    if v675 {
      let v676 = bitcast<f32>(rp[2][1]);
      p49 = v676;
      break;
    }
    let v677 = (v624 == 3u);
    if v677 {
      let v678 = bitcast<f32>(rp[2][2]);
      p49 = v678;
      break;
    }
    let v679 = (v624 == 4u);
    if v679 {
      let v680 = bitcast<f32>(rp[2][3]);
      p49 = v680;
      break;
    }
    let v681 = bitcast<f32>(rp[3][0]);
    p49 = v681;
    break;
  }
  loop {
    if v671 {
      let v682 = bitcast<f32>(rp[3][1]);
      p50 = v682;
      break;
    }
    let v683 = (v624 == 1u);
    if v683 {
      let v684 = bitcast<f32>(rp[3][2]);
      p50 = v684;
      break;
    }
    let v685 = (v624 == 2u);
    if v685 {
      let v686 = bitcast<f32>(rp[3][3]);
      p50 = v686;
      break;
    }
    let v687 = (v624 == 3u);
    if v687 {
      let v688 = bitcast<f32>(rp[4][0]);
      p50 = v688;
      break;
    }
    let v689 = (v624 == 4u);
    if v689 {
      let v690 = bitcast<f32>(rp[4][1]);
      p50 = v690;
      break;
    }
    let v691 = bitcast<f32>(rp[4][2]);
    p50 = v691;
    break;
  }
  l3_pre = array<f32, 4>();
  p51 = 0u;
  loop {
    let v692 = (p51 < 4u);
    if !(v692) {
      break;
    }
    let v693 = (p51 < p11);
    if v693 {
      let v694 = p12 + p51;
      let v695 = v694 * v295;
      let v696 = v576 + v695;
      let v697 = v696 + v505;
      let v698 = v697 * 4u;
      let v699 = v698 >> 2u;
      let v700 = RX[(v699 * 4u) >> 2u];
      let v701 = bitcast<f32>(v700);
      if v578 {
        let v702 = v583 + v695;
        let v703 = v702 + v505;
        loop {
          v704 = (v286 == 1u);
          if v704 {
            p252 = v704;
          } else {
            let v705 = (v286 == 2u);
            p252 = v705;
          }
          if p252 {
            p254 = 2u;
            break;
          }
          let v706 = (v286 == 6u);
          if v706 {
            p253 = v706;
          } else {
            let v707 = (v286 == 7u);
            p253 = v707;
          }
          if p253 {
            p254 = 1u;
            break;
          }
          let v708 = (v286 == 5u);
          if v708 {
            p254 = 8u;
            break;
          }
          p254 = 4u;
          break;
        }
        loop {
          let v709 = (p254 == 4u);
          if v709 {
            let v710 = v703 * 4u;
            let v711 = v710 >> 2u;
            let v712 = RB[(v711 * 4u) >> 2u];
            p255 = v712;
            break;
          }
          let v713 = (p254 == 2u);
          if v713 {
            let v714 = v703 >> 1u;
            let v715 = v714 * 4u;
            let v716 = v715 >> 2u;
            let v717 = RB[(v716 * 4u) >> 2u];
            let v718 = v703 & 1u;
            let v719 = v718 * 16u;
            let v720 = v719 & 31u;
            let v721 = v717 >> v720;
            let v722 = v721 & 65535u;
            p255 = v722;
            break;
          }
          let v723 = v703 >> 2u;
          let v724 = v723 * 4u;
          let v725 = v724 >> 2u;
          let v726 = RB[(v725 * 4u) >> 2u];
          let v727 = v703 & 3u;
          let v728 = v727 * 8u;
          let v729 = v728 & 31u;
          let v730 = v726 >> v729;
          let v731 = v730 & 255u;
          p255 = v731;
          break;
        }
        loop {
          if v704 {
            loop {
              let v732 = p255 & 32768u;
              let v733 = v732 << 16u;
              let v734 = p255 >> 10u;
              let v735 = v734 & 31u;
              let v736 = p255 & 1023u;
              let v737 = (v735 == 31u);
              if v737 {
                let v738 = v733 | 2139095040u;
                let v739 = v736 << 13u;
                let v740 = v738 | v739;
                let v741 = bitcast<f32>(v740);
                p256 = v741;
                break;
              }
              let v742 = (v735 == 0u);
              if v742 {
                let v743 = (v736 == 0u);
                if v743 {
                  let v744 = bitcast<f32>(v733);
                  p256 = v744;
                  break;
                }
                let v745 = f32(v736);
                let v746 = v745 * 5.9604645E-8f;
                let v747 = bitcast<u32>(v746);
                let v748 = v747 | v733;
                let v749 = bitcast<f32>(v748);
                p256 = v749;
                break;
              }
              let v750 = v735 + 112u;
              let v751 = v750 << 23u;
              let v752 = v733 | v751;
              let v753 = v736 << 13u;
              let v754 = v752 | v753;
              let v755 = bitcast<f32>(v754);
              p256 = v755;
              break;
            }
            p257 = p256;
            break;
          }
          let v756 = (v286 == 2u);
          if v756 {
            let v757 = p255 << 16u;
            let v758 = bitcast<f32>(v757);
            p257 = v758;
            break;
          }
          let v759 = bitcast<f32>(p255);
          p257 = v759;
          break;
        }
        let v760 = p15 * v295;
        let v761 = v583 + v760;
        let v762 = v761 + v695;
        let v763 = v762 + v505;
        loop {
          if v704 {
            p258 = v704;
          } else {
            let v764 = (v286 == 2u);
            p258 = v764;
          }
          if p258 {
            p260 = 2u;
            break;
          }
          let v765 = (v286 == 6u);
          if v765 {
            p259 = v765;
          } else {
            let v766 = (v286 == 7u);
            p259 = v766;
          }
          if p259 {
            p260 = 1u;
            break;
          }
          let v767 = (v286 == 5u);
          if v767 {
            p260 = 8u;
            break;
          }
          p260 = 4u;
          break;
        }
        loop {
          let v768 = (p260 == 4u);
          if v768 {
            let v769 = v763 * 4u;
            let v770 = v769 >> 2u;
            let v771 = RB[(v770 * 4u) >> 2u];
            p261 = v771;
            break;
          }
          let v772 = (p260 == 2u);
          if v772 {
            let v773 = v763 >> 1u;
            let v774 = v773 * 4u;
            let v775 = v774 >> 2u;
            let v776 = RB[(v775 * 4u) >> 2u];
            let v777 = v763 & 1u;
            let v778 = v777 * 16u;
            let v779 = v778 & 31u;
            let v780 = v776 >> v779;
            let v781 = v780 & 65535u;
            p261 = v781;
            break;
          }
          let v782 = v763 >> 2u;
          let v783 = v782 * 4u;
          let v784 = v783 >> 2u;
          let v785 = RB[(v784 * 4u) >> 2u];
          let v786 = v763 & 3u;
          let v787 = v786 * 8u;
          let v788 = v787 & 31u;
          let v789 = v785 >> v788;
          let v790 = v789 & 255u;
          p261 = v790;
          break;
        }
        loop {
          if v704 {
            loop {
              let v791 = p261 & 32768u;
              let v792 = v791 << 16u;
              let v793 = p261 >> 10u;
              let v794 = v793 & 31u;
              let v795 = p261 & 1023u;
              let v796 = (v794 == 31u);
              if v796 {
                let v797 = v792 | 2139095040u;
                let v798 = v795 << 13u;
                let v799 = v797 | v798;
                let v800 = bitcast<f32>(v799);
                p262 = v800;
                break;
              }
              let v801 = (v794 == 0u);
              if v801 {
                let v802 = (v795 == 0u);
                if v802 {
                  let v803 = bitcast<f32>(v792);
                  p262 = v803;
                  break;
                }
                let v804 = f32(v795);
                let v805 = v804 * 5.9604645E-8f;
                let v806 = bitcast<u32>(v805);
                let v807 = v806 | v792;
                let v808 = bitcast<f32>(v807);
                p262 = v808;
                break;
              }
              let v809 = v794 + 112u;
              let v810 = v809 << 23u;
              let v811 = v792 | v810;
              let v812 = v795 << 13u;
              let v813 = v811 | v812;
              let v814 = bitcast<f32>(v813);
              p262 = v814;
              break;
            }
            p263 = p262;
            break;
          }
          let v815 = (v286 == 2u);
          if v815 {
            let v816 = p261 << 16u;
            let v817 = bitcast<f32>(v816);
            p263 = v817;
            break;
          }
          let v818 = bitcast<f32>(p261);
          p263 = v818;
          break;
        }
        p264 = p257;
        p265 = p263;
      } else {
        p264 = 0.0f;
        p265 = 0.0f;
      }
      let v819 = l2_rec[p51];
      let v820 = v701 + v819;
      let v821 = v820 + p264;
      let v822 = v821 + p265;
      p266 = v822;
    } else {
      p266 = 0.0f;
    }
    l3_pre[p51] = p266;
    continuing {
      let v823 = p51 + 1u;
      p51 = v823;
    }
  }
  let v824 = (v282 == 0u);
  if v824 {
    let v825 = l3_pre[0];
    let v826 = bitcast<f32>(rp[1][1]);
    loop {
      let v827 = (v826 > 0.0f);
      if v827 {
        let v828 = bitcast<u32>(v825);
        let v829 = v828 & 2139095040u;
        let v830 = (v829 == 2139095040u);
        if v830 {
          let v831 = v828 & 8388607u;
          let v832 = (v831 != 0u);
          p237 = v832;
        } else {
          p237 = v830;
        }
        let v833 = !p237;
        p238 = v833;
      } else {
        p238 = v827;
      }
      if p238 {
        let v834 = -v826;
        let v835 = max(v825, v834);
        let v836 = min(v835, v826);
        p239 = v836;
        break;
      }
      p239 = v825;
      break;
    }
    loop {
      let v837 = (v618 == 0u);
      if v837 {
        let v838 = -p239;
        let v839 = exp(v838);
        let v840 = 1.0f + v839;
        let v841 = 1.0f / v840;
        p251 = v841;
        break;
      }
      let v842 = (v618 == 1u);
      if v842 {
        let v843 = abs(p239);
        let v844 = min(v843, 20.0f);
        let v845 = -2.0f * v844;
        let v846 = exp(v845);
        let v847 = 1.0f - v846;
        let v848 = 1.0f + v846;
        let v849 = v847 / v848;
        let v850 = (p239 < 0.0f);
        if v850 {
          let v851 = -v849;
          p250 = v851;
        } else {
          let v852 = bitcast<u32>(p239);
          let v853 = v852 & 2139095040u;
          let v854 = (v853 == 2139095040u);
          if v854 {
            let v855 = v852 & 8388607u;
            let v856 = (v855 != 0u);
            p248 = v856;
          } else {
            p248 = v854;
          }
          if p248 {
            p249 = p239;
          } else {
            p249 = v849;
          }
          p250 = p249;
        }
        p251 = p250;
        break;
      }
      let v857 = (v618 == 2u);
      if v857 {
        let v858 = bitcast<u32>(p239);
        let v859 = v858 & 2139095040u;
        let v860 = (v859 == 2139095040u);
        if v860 {
          let v861 = v858 & 8388607u;
          let v862 = (v861 != 0u);
          p246 = v862;
        } else {
          p246 = v860;
        }
        if p246 {
          p247 = p239;
        } else {
          let v863 = max(p239, 0.0f);
          p247 = v863;
        }
        p251 = p247;
        break;
      }
      let v864 = (v618 == 3u);
      if v864 {
        let v865 = p45 * p239;
        let v866 = v865 + p46;
        p251 = v866;
        break;
      }
      let v867 = (v618 == 4u);
      if v867 {
        let v868 = p45 * p239;
        let v869 = (p239 < 0.0f);
        if v869 {
          p245 = v868;
        } else {
          p245 = p239;
        }
        p251 = p245;
        break;
      }
      let v870 = (v618 == 5u);
      if v870 {
        let v871 = (p239 > p45);
        if v871 {
          p244 = p239;
        } else {
          p244 = 0.0f;
        }
        p251 = p244;
        break;
      }
      let v872 = (v618 == 6u);
      if v872 {
        let v873 = p46 * p239;
        let v874 = abs(v873);
        let v875 = min(v874, 20.0f);
        let v876 = -2.0f * v875;
        let v877 = exp(v876);
        let v878 = 1.0f - v877;
        let v879 = 1.0f + v877;
        let v880 = v878 / v879;
        let v881 = (v873 < 0.0f);
        if v881 {
          let v882 = -v880;
          p243 = v882;
        } else {
          let v883 = bitcast<u32>(v873);
          let v884 = v883 & 2139095040u;
          let v885 = (v884 == 2139095040u);
          if v885 {
            let v886 = v883 & 8388607u;
            let v887 = (v886 != 0u);
            p241 = v887;
          } else {
            p241 = v885;
          }
          if p241 {
            p242 = v873;
          } else {
            p242 = v880;
          }
          p243 = p242;
        }
        let v888 = p45 * p243;
        p251 = v888;
        break;
      }
      let v889 = (v618 == 7u);
      if v889 {
        let v890 = p45 * p239;
        let v891 = v890 + p46;
        let v892 = max(0.0f, v891);
        let v893 = min(1.0f, v892);
        p251 = v893;
        break;
      }
      let v894 = (v618 == 8u);
      if v894 {
        let v895 = (p239 >= 0.0f);
        if v895 {
          p240 = p239;
        } else {
          let v896 = exp(p239);
          let v897 = v896 - 1.0f;
          let v898 = p45 * v897;
          p240 = v898;
        }
        p251 = p240;
        break;
      }
      let v899 = (v618 == 9u);
      if v899 {
        let v900 = abs(p239);
        let v901 = 1.0f + v900;
        let v902 = p239 / v901;
        p251 = v902;
        break;
      }
      let v903 = max(p239, 0.0f);
      let v904 = abs(p239);
      let v905 = -v904;
      let v906 = exp(v905);
      let v907 = 1.0f + v906;
      let v908 = log(v907);
      let v909 = v903 + v908;
      p251 = v909;
      break;
    }
    let v910 = v538 * 4u;
    let v911 = v910 >> 2u;
    let v912 = bitcast<u32>(p251);
    RS[(v911 * 4u) >> 2u] = v912;
  } else {
    if v289 {
      let v913 = v541 * 4u;
      let v914 = v913 >> 2u;
      let v915 = RS[(v914 * 4u) >> 2u];
      let v916 = bitcast<f32>(v915);
      let v917 = v281 & 32u;
      let v918 = (v917 != 0u);
      if v918 {
        let v919 = rp[5][1];
        let v920 = v310 * 3u;
        let v921 = v920 * v295;
        let v922 = v919 + v921;
        let v923 = v922 + v505;
        loop {
          v924 = (v286 == 1u);
          if v924 {
            p143 = v924;
          } else {
            let v925 = (v286 == 2u);
            p143 = v925;
          }
          if p143 {
            p145 = 2u;
            break;
          }
          let v926 = (v286 == 6u);
          if v926 {
            p144 = v926;
          } else {
            let v927 = (v286 == 7u);
            p144 = v927;
          }
          if p144 {
            p145 = 1u;
            break;
          }
          let v928 = (v286 == 5u);
          if v928 {
            p145 = 8u;
            break;
          }
          p145 = 4u;
          break;
        }
        loop {
          let v929 = (p145 == 4u);
          if v929 {
            let v930 = v923 * 4u;
            let v931 = v930 >> 2u;
            let v932 = RP[(v931 * 4u) >> 2u];
            p146 = v932;
            break;
          }
          let v933 = (p145 == 2u);
          if v933 {
            let v934 = v923 >> 1u;
            let v935 = v934 * 4u;
            let v936 = v935 >> 2u;
            let v937 = RP[(v936 * 4u) >> 2u];
            let v938 = v923 & 1u;
            let v939 = v938 * 16u;
            let v940 = v939 & 31u;
            let v941 = v937 >> v940;
            let v942 = v941 & 65535u;
            p146 = v942;
            break;
          }
          let v943 = v923 >> 2u;
          let v944 = v943 * 4u;
          let v945 = v944 >> 2u;
          let v946 = RP[(v945 * 4u) >> 2u];
          let v947 = v923 & 3u;
          let v948 = v947 * 8u;
          let v949 = v948 & 31u;
          let v950 = v946 >> v949;
          let v951 = v950 & 255u;
          p146 = v951;
          break;
        }
        loop {
          if v924 {
            loop {
              let v952 = p146 & 32768u;
              let v953 = v952 << 16u;
              let v954 = p146 >> 10u;
              let v955 = v954 & 31u;
              let v956 = p146 & 1023u;
              let v957 = (v955 == 31u);
              if v957 {
                let v958 = v953 | 2139095040u;
                let v959 = v956 << 13u;
                let v960 = v958 | v959;
                let v961 = bitcast<f32>(v960);
                p147 = v961;
                break;
              }
              let v962 = (v955 == 0u);
              if v962 {
                let v963 = (v956 == 0u);
                if v963 {
                  let v964 = bitcast<f32>(v953);
                  p147 = v964;
                  break;
                }
                let v965 = f32(v956);
                let v966 = v965 * 5.9604645E-8f;
                let v967 = bitcast<u32>(v966);
                let v968 = v967 | v953;
                let v969 = bitcast<f32>(v968);
                p147 = v969;
                break;
              }
              let v970 = v955 + 112u;
              let v971 = v970 << 23u;
              let v972 = v953 | v971;
              let v973 = v956 << 13u;
              let v974 = v972 | v973;
              let v975 = bitcast<f32>(v974);
              p147 = v975;
              break;
            }
            p148 = p147;
            break;
          }
          let v976 = (v286 == 2u);
          if v976 {
            let v977 = p146 << 16u;
            let v978 = bitcast<f32>(v977);
            p148 = v978;
            break;
          }
          let v979 = bitcast<f32>(p146);
          p148 = v979;
          break;
        }
        let v980 = v922 + v295;
        let v981 = v980 + v505;
        loop {
          if v924 {
            p149 = v924;
          } else {
            let v982 = (v286 == 2u);
            p149 = v982;
          }
          if p149 {
            p151 = 2u;
            break;
          }
          let v983 = (v286 == 6u);
          if v983 {
            p150 = v983;
          } else {
            let v984 = (v286 == 7u);
            p150 = v984;
          }
          if p150 {
            p151 = 1u;
            break;
          }
          let v985 = (v286 == 5u);
          if v985 {
            p151 = 8u;
            break;
          }
          p151 = 4u;
          break;
        }
        loop {
          let v986 = (p151 == 4u);
          if v986 {
            let v987 = v981 * 4u;
            let v988 = v987 >> 2u;
            let v989 = RP[(v988 * 4u) >> 2u];
            p152 = v989;
            break;
          }
          let v990 = (p151 == 2u);
          if v990 {
            let v991 = v981 >> 1u;
            let v992 = v991 * 4u;
            let v993 = v992 >> 2u;
            let v994 = RP[(v993 * 4u) >> 2u];
            let v995 = v981 & 1u;
            let v996 = v995 * 16u;
            let v997 = v996 & 31u;
            let v998 = v994 >> v997;
            let v999 = v998 & 65535u;
            p152 = v999;
            break;
          }
          let v1000 = v981 >> 2u;
          let v1001 = v1000 * 4u;
          let v1002 = v1001 >> 2u;
          let v1003 = RP[(v1002 * 4u) >> 2u];
          let v1004 = v981 & 3u;
          let v1005 = v1004 * 8u;
          let v1006 = v1005 & 31u;
          let v1007 = v1003 >> v1006;
          let v1008 = v1007 & 255u;
          p152 = v1008;
          break;
        }
        loop {
          if v924 {
            loop {
              let v1009 = p152 & 32768u;
              let v1010 = v1009 << 16u;
              let v1011 = p152 >> 10u;
              let v1012 = v1011 & 31u;
              let v1013 = p152 & 1023u;
              let v1014 = (v1012 == 31u);
              if v1014 {
                let v1015 = v1010 | 2139095040u;
                let v1016 = v1013 << 13u;
                let v1017 = v1015 | v1016;
                let v1018 = bitcast<f32>(v1017);
                p153 = v1018;
                break;
              }
              let v1019 = (v1012 == 0u);
              if v1019 {
                let v1020 = (v1013 == 0u);
                if v1020 {
                  let v1021 = bitcast<f32>(v1010);
                  p153 = v1021;
                  break;
                }
                let v1022 = f32(v1013);
                let v1023 = v1022 * 5.9604645E-8f;
                let v1024 = bitcast<u32>(v1023);
                let v1025 = v1024 | v1010;
                let v1026 = bitcast<f32>(v1025);
                p153 = v1026;
                break;
              }
              let v1027 = v1012 + 112u;
              let v1028 = v1027 << 23u;
              let v1029 = v1010 | v1028;
              let v1030 = v1013 << 13u;
              let v1031 = v1029 | v1030;
              let v1032 = bitcast<f32>(v1031);
              p153 = v1032;
              break;
            }
            p154 = p153;
            break;
          }
          let v1033 = (v286 == 2u);
          if v1033 {
            let v1034 = p152 << 16u;
            let v1035 = bitcast<f32>(v1034);
            p154 = v1035;
            break;
          }
          let v1036 = bitcast<f32>(p152);
          p154 = v1036;
          break;
        }
        let v1037 = 2u * v295;
        let v1038 = v922 + v1037;
        let v1039 = v1038 + v505;
        loop {
          if v924 {
            p155 = v924;
          } else {
            let v1040 = (v286 == 2u);
            p155 = v1040;
          }
          if p155 {
            p157 = 2u;
            break;
          }
          let v1041 = (v286 == 6u);
          if v1041 {
            p156 = v1041;
          } else {
            let v1042 = (v286 == 7u);
            p156 = v1042;
          }
          if p156 {
            p157 = 1u;
            break;
          }
          let v1043 = (v286 == 5u);
          if v1043 {
            p157 = 8u;
            break;
          }
          p157 = 4u;
          break;
        }
        loop {
          let v1044 = (p157 == 4u);
          if v1044 {
            let v1045 = v1039 * 4u;
            let v1046 = v1045 >> 2u;
            let v1047 = RP[(v1046 * 4u) >> 2u];
            p158 = v1047;
            break;
          }
          let v1048 = (p157 == 2u);
          if v1048 {
            let v1049 = v1039 >> 1u;
            let v1050 = v1049 * 4u;
            let v1051 = v1050 >> 2u;
            let v1052 = RP[(v1051 * 4u) >> 2u];
            let v1053 = v1039 & 1u;
            let v1054 = v1053 * 16u;
            let v1055 = v1054 & 31u;
            let v1056 = v1052 >> v1055;
            let v1057 = v1056 & 65535u;
            p158 = v1057;
            break;
          }
          let v1058 = v1039 >> 2u;
          let v1059 = v1058 * 4u;
          let v1060 = v1059 >> 2u;
          let v1061 = RP[(v1060 * 4u) >> 2u];
          let v1062 = v1039 & 3u;
          let v1063 = v1062 * 8u;
          let v1064 = v1063 & 31u;
          let v1065 = v1061 >> v1064;
          let v1066 = v1065 & 255u;
          p158 = v1066;
          break;
        }
        loop {
          if v924 {
            loop {
              let v1067 = p158 & 32768u;
              let v1068 = v1067 << 16u;
              let v1069 = p158 >> 10u;
              let v1070 = v1069 & 31u;
              let v1071 = p158 & 1023u;
              let v1072 = (v1070 == 31u);
              if v1072 {
                let v1073 = v1068 | 2139095040u;
                let v1074 = v1071 << 13u;
                let v1075 = v1073 | v1074;
                let v1076 = bitcast<f32>(v1075);
                p159 = v1076;
                break;
              }
              let v1077 = (v1070 == 0u);
              if v1077 {
                let v1078 = (v1071 == 0u);
                if v1078 {
                  let v1079 = bitcast<f32>(v1068);
                  p159 = v1079;
                  break;
                }
                let v1080 = f32(v1071);
                let v1081 = v1080 * 5.9604645E-8f;
                let v1082 = bitcast<u32>(v1081);
                let v1083 = v1082 | v1068;
                let v1084 = bitcast<f32>(v1083);
                p159 = v1084;
                break;
              }
              let v1085 = v1070 + 112u;
              let v1086 = v1085 << 23u;
              let v1087 = v1068 | v1086;
              let v1088 = v1071 << 13u;
              let v1089 = v1087 | v1088;
              let v1090 = bitcast<f32>(v1089);
              p159 = v1090;
              break;
            }
            p160 = p159;
            break;
          }
          let v1091 = (v286 == 2u);
          if v1091 {
            let v1092 = p158 << 16u;
            let v1093 = bitcast<f32>(v1092);
            p160 = v1093;
            break;
          }
          let v1094 = bitcast<f32>(p158);
          p160 = v1094;
          break;
        }
        p161 = p148;
        p162 = p154;
        p163 = p160;
      } else {
        p161 = 0.0f;
        p162 = 0.0f;
        p163 = 0.0f;
      }
      let v1095 = p161 * v916;
      let v1096 = l3_pre[0];
      let v1097 = v1096 + v1095;
      let v1098 = bitcast<f32>(rp[1][1]);
      loop {
        v1099 = (v1098 > 0.0f);
        if v1099 {
          let v1100 = bitcast<u32>(v1097);
          let v1101 = v1100 & 2139095040u;
          let v1102 = (v1101 == 2139095040u);
          if v1102 {
            let v1103 = v1100 & 8388607u;
            let v1104 = (v1103 != 0u);
            p164 = v1104;
          } else {
            p164 = v1102;
          }
          let v1105 = !p164;
          p165 = v1105;
        } else {
          p165 = v1099;
        }
        if p165 {
          let v1106 = -v1098;
          let v1107 = max(v1097, v1106);
          let v1108 = min(v1107, v1098);
          p166 = v1108;
          break;
        }
        p166 = v1097;
        break;
      }
      loop {
        v1109 = (v618 == 0u);
        if v1109 {
          let v1110 = -p166;
          let v1111 = exp(v1110);
          let v1112 = 1.0f + v1111;
          let v1113 = 1.0f / v1112;
          p178 = v1113;
          break;
        }
        let v1114 = (v618 == 1u);
        if v1114 {
          let v1115 = abs(p166);
          let v1116 = min(v1115, 20.0f);
          let v1117 = -2.0f * v1116;
          let v1118 = exp(v1117);
          let v1119 = 1.0f - v1118;
          let v1120 = 1.0f + v1118;
          let v1121 = v1119 / v1120;
          let v1122 = (p166 < 0.0f);
          if v1122 {
            let v1123 = -v1121;
            p177 = v1123;
          } else {
            let v1124 = bitcast<u32>(p166);
            let v1125 = v1124 & 2139095040u;
            let v1126 = (v1125 == 2139095040u);
            if v1126 {
              let v1127 = v1124 & 8388607u;
              let v1128 = (v1127 != 0u);
              p175 = v1128;
            } else {
              p175 = v1126;
            }
            if p175 {
              p176 = p166;
            } else {
              p176 = v1121;
            }
            p177 = p176;
          }
          p178 = p177;
          break;
        }
        let v1129 = (v618 == 2u);
        if v1129 {
          let v1130 = bitcast<u32>(p166);
          let v1131 = v1130 & 2139095040u;
          let v1132 = (v1131 == 2139095040u);
          if v1132 {
            let v1133 = v1130 & 8388607u;
            let v1134 = (v1133 != 0u);
            p173 = v1134;
          } else {
            p173 = v1132;
          }
          if p173 {
            p174 = p166;
          } else {
            let v1135 = max(p166, 0.0f);
            p174 = v1135;
          }
          p178 = p174;
          break;
        }
        let v1136 = (v618 == 3u);
        if v1136 {
          let v1137 = p45 * p166;
          let v1138 = v1137 + p46;
          p178 = v1138;
          break;
        }
        let v1139 = (v618 == 4u);
        if v1139 {
          let v1140 = p45 * p166;
          let v1141 = (p166 < 0.0f);
          if v1141 {
            p172 = v1140;
          } else {
            p172 = p166;
          }
          p178 = p172;
          break;
        }
        let v1142 = (v618 == 5u);
        if v1142 {
          let v1143 = (p166 > p45);
          if v1143 {
            p171 = p166;
          } else {
            p171 = 0.0f;
          }
          p178 = p171;
          break;
        }
        let v1144 = (v618 == 6u);
        if v1144 {
          let v1145 = p46 * p166;
          let v1146 = abs(v1145);
          let v1147 = min(v1146, 20.0f);
          let v1148 = -2.0f * v1147;
          let v1149 = exp(v1148);
          let v1150 = 1.0f - v1149;
          let v1151 = 1.0f + v1149;
          let v1152 = v1150 / v1151;
          let v1153 = (v1145 < 0.0f);
          if v1153 {
            let v1154 = -v1152;
            p170 = v1154;
          } else {
            let v1155 = bitcast<u32>(v1145);
            let v1156 = v1155 & 2139095040u;
            let v1157 = (v1156 == 2139095040u);
            if v1157 {
              let v1158 = v1155 & 8388607u;
              let v1159 = (v1158 != 0u);
              p168 = v1159;
            } else {
              p168 = v1157;
            }
            if p168 {
              p169 = v1145;
            } else {
              p169 = v1152;
            }
            p170 = p169;
          }
          let v1160 = p45 * p170;
          p178 = v1160;
          break;
        }
        let v1161 = (v618 == 7u);
        if v1161 {
          let v1162 = p45 * p166;
          let v1163 = v1162 + p46;
          let v1164 = max(0.0f, v1163);
          let v1165 = min(1.0f, v1164);
          p178 = v1165;
          break;
        }
        let v1166 = (v618 == 8u);
        if v1166 {
          let v1167 = (p166 >= 0.0f);
          if v1167 {
            p167 = p166;
          } else {
            let v1168 = exp(p166);
            let v1169 = v1168 - 1.0f;
            let v1170 = p45 * v1169;
            p167 = v1170;
          }
          p178 = p167;
          break;
        }
        let v1171 = (v618 == 9u);
        if v1171 {
          let v1172 = abs(p166);
          let v1173 = 1.0f + v1172;
          let v1174 = p166 / v1173;
          p178 = v1174;
          break;
        }
        let v1175 = max(p166, 0.0f);
        let v1176 = abs(p166);
        let v1177 = -v1176;
        let v1178 = exp(v1177);
        let v1179 = 1.0f + v1178;
        let v1180 = log(v1179);
        let v1181 = v1175 + v1180;
        p178 = v1181;
        break;
      }
      let v1182 = 1.0f - p178;
      let v1183 = v281 & 8u;
      let v1184 = (v1183 == 0u);
      if v1184 {
        let v1185 = p163 * v916;
        let v1186 = l3_pre[2];
        let v1187 = v1186 + v1185;
        loop {
          if v1099 {
            let v1188 = bitcast<u32>(v1187);
            let v1189 = v1188 & 2139095040u;
            let v1190 = (v1189 == 2139095040u);
            if v1190 {
              let v1191 = v1188 & 8388607u;
              let v1192 = (v1191 != 0u);
              p179 = v1192;
            } else {
              p179 = v1190;
            }
            let v1193 = !p179;
            p180 = v1193;
          } else {
            p180 = v1099;
          }
          if p180 {
            let v1194 = -v1098;
            let v1195 = max(v1187, v1194);
            let v1196 = min(v1195, v1098);
            p181 = v1196;
            break;
          }
          p181 = v1187;
          break;
        }
        loop {
          if v1109 {
            let v1197 = -p181;
            let v1198 = exp(v1197);
            let v1199 = 1.0f + v1198;
            let v1200 = 1.0f / v1199;
            p193 = v1200;
            break;
          }
          let v1201 = (v618 == 1u);
          if v1201 {
            let v1202 = abs(p181);
            let v1203 = min(v1202, 20.0f);
            let v1204 = -2.0f * v1203;
            let v1205 = exp(v1204);
            let v1206 = 1.0f - v1205;
            let v1207 = 1.0f + v1205;
            let v1208 = v1206 / v1207;
            let v1209 = (p181 < 0.0f);
            if v1209 {
              let v1210 = -v1208;
              p192 = v1210;
            } else {
              let v1211 = bitcast<u32>(p181);
              let v1212 = v1211 & 2139095040u;
              let v1213 = (v1212 == 2139095040u);
              if v1213 {
                let v1214 = v1211 & 8388607u;
                let v1215 = (v1214 != 0u);
                p190 = v1215;
              } else {
                p190 = v1213;
              }
              if p190 {
                p191 = p181;
              } else {
                p191 = v1208;
              }
              p192 = p191;
            }
            p193 = p192;
            break;
          }
          let v1216 = (v618 == 2u);
          if v1216 {
            let v1217 = bitcast<u32>(p181);
            let v1218 = v1217 & 2139095040u;
            let v1219 = (v1218 == 2139095040u);
            if v1219 {
              let v1220 = v1217 & 8388607u;
              let v1221 = (v1220 != 0u);
              p188 = v1221;
            } else {
              p188 = v1219;
            }
            if p188 {
              p189 = p181;
            } else {
              let v1222 = max(p181, 0.0f);
              p189 = v1222;
            }
            p193 = p189;
            break;
          }
          let v1223 = (v618 == 3u);
          if v1223 {
            let v1224 = p45 * p181;
            let v1225 = v1224 + p46;
            p193 = v1225;
            break;
          }
          let v1226 = (v618 == 4u);
          if v1226 {
            let v1227 = p45 * p181;
            let v1228 = (p181 < 0.0f);
            if v1228 {
              p187 = v1227;
            } else {
              p187 = p181;
            }
            p193 = p187;
            break;
          }
          let v1229 = (v618 == 5u);
          if v1229 {
            let v1230 = (p181 > p45);
            if v1230 {
              p186 = p181;
            } else {
              p186 = 0.0f;
            }
            p193 = p186;
            break;
          }
          let v1231 = (v618 == 6u);
          if v1231 {
            let v1232 = p46 * p181;
            let v1233 = abs(v1232);
            let v1234 = min(v1233, 20.0f);
            let v1235 = -2.0f * v1234;
            let v1236 = exp(v1235);
            let v1237 = 1.0f - v1236;
            let v1238 = 1.0f + v1236;
            let v1239 = v1237 / v1238;
            let v1240 = (v1232 < 0.0f);
            if v1240 {
              let v1241 = -v1239;
              p185 = v1241;
            } else {
              let v1242 = bitcast<u32>(v1232);
              let v1243 = v1242 & 2139095040u;
              let v1244 = (v1243 == 2139095040u);
              if v1244 {
                let v1245 = v1242 & 8388607u;
                let v1246 = (v1245 != 0u);
                p183 = v1246;
              } else {
                p183 = v1244;
              }
              if p183 {
                p184 = v1232;
              } else {
                p184 = v1239;
              }
              p185 = p184;
            }
            let v1247 = p45 * p185;
            p193 = v1247;
            break;
          }
          let v1248 = (v618 == 7u);
          if v1248 {
            let v1249 = p45 * p181;
            let v1250 = v1249 + p46;
            let v1251 = max(0.0f, v1250);
            let v1252 = min(1.0f, v1251);
            p193 = v1252;
            break;
          }
          let v1253 = (v618 == 8u);
          if v1253 {
            let v1254 = (p181 >= 0.0f);
            if v1254 {
              p182 = p181;
            } else {
              let v1255 = exp(p181);
              let v1256 = v1255 - 1.0f;
              let v1257 = p45 * v1256;
              p182 = v1257;
            }
            p193 = p182;
            break;
          }
          let v1258 = (v618 == 9u);
          if v1258 {
            let v1259 = abs(p181);
            let v1260 = 1.0f + v1259;
            let v1261 = p181 / v1260;
            p193 = v1261;
            break;
          }
          let v1262 = max(p181, 0.0f);
          let v1263 = abs(p181);
          let v1264 = -v1263;
          let v1265 = exp(v1264);
          let v1266 = 1.0f + v1265;
          let v1267 = log(v1266);
          let v1268 = v1262 + v1267;
          p193 = v1268;
          break;
        }
        p194 = p193;
      } else {
        p194 = v1182;
      }
      let v1269 = l3_pre[3];
      loop {
        if v1099 {
          let v1270 = bitcast<u32>(v1269);
          let v1271 = v1270 & 2139095040u;
          let v1272 = (v1271 == 2139095040u);
          if v1272 {
            let v1273 = v1270 & 8388607u;
            let v1274 = (v1273 != 0u);
            p195 = v1274;
          } else {
            p195 = v1272;
          }
          let v1275 = !p195;
          p196 = v1275;
        } else {
          p196 = v1099;
        }
        if p196 {
          let v1276 = -v1098;
          let v1277 = max(v1269, v1276);
          let v1278 = min(v1277, v1098);
          p197 = v1278;
          break;
        }
        p197 = v1269;
        break;
      }
      loop {
        let v1279 = (v623 == 0u);
        if v1279 {
          let v1280 = -p197;
          let v1281 = exp(v1280);
          let v1282 = 1.0f + v1281;
          let v1283 = 1.0f / v1282;
          p209 = v1283;
          break;
        }
        let v1284 = (v623 == 1u);
        if v1284 {
          let v1285 = abs(p197);
          let v1286 = min(v1285, 20.0f);
          let v1287 = -2.0f * v1286;
          let v1288 = exp(v1287);
          let v1289 = 1.0f - v1288;
          let v1290 = 1.0f + v1288;
          let v1291 = v1289 / v1290;
          let v1292 = (p197 < 0.0f);
          if v1292 {
            let v1293 = -v1291;
            p208 = v1293;
          } else {
            let v1294 = bitcast<u32>(p197);
            let v1295 = v1294 & 2139095040u;
            let v1296 = (v1295 == 2139095040u);
            if v1296 {
              let v1297 = v1294 & 8388607u;
              let v1298 = (v1297 != 0u);
              p206 = v1298;
            } else {
              p206 = v1296;
            }
            if p206 {
              p207 = p197;
            } else {
              p207 = v1291;
            }
            p208 = p207;
          }
          p209 = p208;
          break;
        }
        let v1299 = (v623 == 2u);
        if v1299 {
          let v1300 = bitcast<u32>(p197);
          let v1301 = v1300 & 2139095040u;
          let v1302 = (v1301 == 2139095040u);
          if v1302 {
            let v1303 = v1300 & 8388607u;
            let v1304 = (v1303 != 0u);
            p204 = v1304;
          } else {
            p204 = v1302;
          }
          if p204 {
            p205 = p197;
          } else {
            let v1305 = max(p197, 0.0f);
            p205 = v1305;
          }
          p209 = p205;
          break;
        }
        let v1306 = (v623 == 3u);
        if v1306 {
          let v1307 = p47 * p197;
          let v1308 = v1307 + p48;
          p209 = v1308;
          break;
        }
        let v1309 = (v623 == 4u);
        if v1309 {
          let v1310 = p47 * p197;
          let v1311 = (p197 < 0.0f);
          if v1311 {
            p203 = v1310;
          } else {
            p203 = p197;
          }
          p209 = p203;
          break;
        }
        let v1312 = (v623 == 5u);
        if v1312 {
          let v1313 = (p197 > p47);
          if v1313 {
            p202 = p197;
          } else {
            p202 = 0.0f;
          }
          p209 = p202;
          break;
        }
        let v1314 = (v623 == 6u);
        if v1314 {
          let v1315 = p48 * p197;
          let v1316 = abs(v1315);
          let v1317 = min(v1316, 20.0f);
          let v1318 = -2.0f * v1317;
          let v1319 = exp(v1318);
          let v1320 = 1.0f - v1319;
          let v1321 = 1.0f + v1319;
          let v1322 = v1320 / v1321;
          let v1323 = (v1315 < 0.0f);
          if v1323 {
            let v1324 = -v1322;
            p201 = v1324;
          } else {
            let v1325 = bitcast<u32>(v1315);
            let v1326 = v1325 & 2139095040u;
            let v1327 = (v1326 == 2139095040u);
            if v1327 {
              let v1328 = v1325 & 8388607u;
              let v1329 = (v1328 != 0u);
              p199 = v1329;
            } else {
              p199 = v1327;
            }
            if p199 {
              p200 = v1315;
            } else {
              p200 = v1322;
            }
            p201 = p200;
          }
          let v1330 = p47 * p201;
          p209 = v1330;
          break;
        }
        let v1331 = (v623 == 7u);
        if v1331 {
          let v1332 = p47 * p197;
          let v1333 = v1332 + p48;
          let v1334 = max(0.0f, v1333);
          let v1335 = min(1.0f, v1334);
          p209 = v1335;
          break;
        }
        let v1336 = (v623 == 8u);
        if v1336 {
          let v1337 = (p197 >= 0.0f);
          if v1337 {
            p198 = p197;
          } else {
            let v1338 = exp(p197);
            let v1339 = v1338 - 1.0f;
            let v1340 = p47 * v1339;
            p198 = v1340;
          }
          p209 = p198;
          break;
        }
        let v1341 = (v623 == 9u);
        if v1341 {
          let v1342 = abs(p197);
          let v1343 = 1.0f + v1342;
          let v1344 = p197 / v1343;
          p209 = v1344;
          break;
        }
        let v1345 = max(p197, 0.0f);
        let v1346 = abs(p197);
        let v1347 = -v1346;
        let v1348 = exp(v1347);
        let v1349 = 1.0f + v1348;
        let v1350 = log(v1349);
        let v1351 = v1345 + v1350;
        p209 = v1351;
        break;
      }
      let v1352 = p194 * v916;
      let v1353 = p178 * p209;
      let v1354 = v1352 + v1353;
      let v1355 = p162 * v1354;
      let v1356 = l3_pre[1];
      let v1357 = v1356 + v1355;
      loop {
        if v1099 {
          let v1358 = bitcast<u32>(v1357);
          let v1359 = v1358 & 2139095040u;
          let v1360 = (v1359 == 2139095040u);
          if v1360 {
            let v1361 = v1358 & 8388607u;
            let v1362 = (v1361 != 0u);
            p210 = v1362;
          } else {
            p210 = v1360;
          }
          let v1363 = !p210;
          p211 = v1363;
        } else {
          p211 = v1099;
        }
        if p211 {
          let v1364 = -v1098;
          let v1365 = max(v1357, v1364);
          let v1366 = min(v1365, v1098);
          p212 = v1366;
          break;
        }
        p212 = v1357;
        break;
      }
      loop {
        if v1109 {
          let v1367 = -p212;
          let v1368 = exp(v1367);
          let v1369 = 1.0f + v1368;
          let v1370 = 1.0f / v1369;
          p224 = v1370;
          break;
        }
        let v1371 = (v618 == 1u);
        if v1371 {
          let v1372 = abs(p212);
          let v1373 = min(v1372, 20.0f);
          let v1374 = -2.0f * v1373;
          let v1375 = exp(v1374);
          let v1376 = 1.0f - v1375;
          let v1377 = 1.0f + v1375;
          let v1378 = v1376 / v1377;
          let v1379 = (p212 < 0.0f);
          if v1379 {
            let v1380 = -v1378;
            p223 = v1380;
          } else {
            let v1381 = bitcast<u32>(p212);
            let v1382 = v1381 & 2139095040u;
            let v1383 = (v1382 == 2139095040u);
            if v1383 {
              let v1384 = v1381 & 8388607u;
              let v1385 = (v1384 != 0u);
              p221 = v1385;
            } else {
              p221 = v1383;
            }
            if p221 {
              p222 = p212;
            } else {
              p222 = v1378;
            }
            p223 = p222;
          }
          p224 = p223;
          break;
        }
        let v1386 = (v618 == 2u);
        if v1386 {
          let v1387 = bitcast<u32>(p212);
          let v1388 = v1387 & 2139095040u;
          let v1389 = (v1388 == 2139095040u);
          if v1389 {
            let v1390 = v1387 & 8388607u;
            let v1391 = (v1390 != 0u);
            p219 = v1391;
          } else {
            p219 = v1389;
          }
          if p219 {
            p220 = p212;
          } else {
            let v1392 = max(p212, 0.0f);
            p220 = v1392;
          }
          p224 = p220;
          break;
        }
        let v1393 = (v618 == 3u);
        if v1393 {
          let v1394 = p45 * p212;
          let v1395 = v1394 + p46;
          p224 = v1395;
          break;
        }
        let v1396 = (v618 == 4u);
        if v1396 {
          let v1397 = p45 * p212;
          let v1398 = (p212 < 0.0f);
          if v1398 {
            p218 = v1397;
          } else {
            p218 = p212;
          }
          p224 = p218;
          break;
        }
        let v1399 = (v618 == 5u);
        if v1399 {
          let v1400 = (p212 > p45);
          if v1400 {
            p217 = p212;
          } else {
            p217 = 0.0f;
          }
          p224 = p217;
          break;
        }
        let v1401 = (v618 == 6u);
        if v1401 {
          let v1402 = p46 * p212;
          let v1403 = abs(v1402);
          let v1404 = min(v1403, 20.0f);
          let v1405 = -2.0f * v1404;
          let v1406 = exp(v1405);
          let v1407 = 1.0f - v1406;
          let v1408 = 1.0f + v1406;
          let v1409 = v1407 / v1408;
          let v1410 = (v1402 < 0.0f);
          if v1410 {
            let v1411 = -v1409;
            p216 = v1411;
          } else {
            let v1412 = bitcast<u32>(v1402);
            let v1413 = v1412 & 2139095040u;
            let v1414 = (v1413 == 2139095040u);
            if v1414 {
              let v1415 = v1412 & 8388607u;
              let v1416 = (v1415 != 0u);
              p214 = v1416;
            } else {
              p214 = v1414;
            }
            if p214 {
              p215 = v1402;
            } else {
              p215 = v1409;
            }
            p216 = p215;
          }
          let v1417 = p45 * p216;
          p224 = v1417;
          break;
        }
        let v1418 = (v618 == 7u);
        if v1418 {
          let v1419 = p45 * p212;
          let v1420 = v1419 + p46;
          let v1421 = max(0.0f, v1420);
          let v1422 = min(1.0f, v1421);
          p224 = v1422;
          break;
        }
        let v1423 = (v618 == 8u);
        if v1423 {
          let v1424 = (p212 >= 0.0f);
          if v1424 {
            p213 = p212;
          } else {
            let v1425 = exp(p212);
            let v1426 = v1425 - 1.0f;
            let v1427 = p45 * v1426;
            p213 = v1427;
          }
          p224 = p213;
          break;
        }
        let v1428 = (v618 == 9u);
        if v1428 {
          let v1429 = abs(p212);
          let v1430 = 1.0f + v1429;
          let v1431 = p212 / v1430;
          p224 = v1431;
          break;
        }
        let v1432 = max(p212, 0.0f);
        let v1433 = abs(p212);
        let v1434 = -v1433;
        let v1435 = exp(v1434);
        let v1436 = 1.0f + v1435;
        let v1437 = log(v1436);
        let v1438 = v1432 + v1437;
        p224 = v1438;
        break;
      }
      loop {
        let v1439 = (v628 == 0u);
        if v1439 {
          let v1440 = -v1354;
          let v1441 = exp(v1440);
          let v1442 = 1.0f + v1441;
          let v1443 = 1.0f / v1442;
          p236 = v1443;
          break;
        }
        let v1444 = (v628 == 1u);
        if v1444 {
          let v1445 = abs(v1354);
          let v1446 = min(v1445, 20.0f);
          let v1447 = -2.0f * v1446;
          let v1448 = exp(v1447);
          let v1449 = 1.0f - v1448;
          let v1450 = 1.0f + v1448;
          let v1451 = v1449 / v1450;
          let v1452 = (v1354 < 0.0f);
          if v1452 {
            let v1453 = -v1451;
            p235 = v1453;
          } else {
            let v1454 = bitcast<u32>(v1354);
            let v1455 = v1454 & 2139095040u;
            let v1456 = (v1455 == 2139095040u);
            if v1456 {
              let v1457 = v1454 & 8388607u;
              let v1458 = (v1457 != 0u);
              p233 = v1458;
            } else {
              p233 = v1456;
            }
            if p233 {
              p234 = v1354;
            } else {
              p234 = v1451;
            }
            p235 = p234;
          }
          p236 = p235;
          break;
        }
        let v1459 = (v628 == 2u);
        if v1459 {
          let v1460 = bitcast<u32>(v1354);
          let v1461 = v1460 & 2139095040u;
          let v1462 = (v1461 == 2139095040u);
          if v1462 {
            let v1463 = v1460 & 8388607u;
            let v1464 = (v1463 != 0u);
            p231 = v1464;
          } else {
            p231 = v1462;
          }
          if p231 {
            p232 = v1354;
          } else {
            let v1465 = max(v1354, 0.0f);
            p232 = v1465;
          }
          p236 = p232;
          break;
        }
        let v1466 = (v628 == 3u);
        if v1466 {
          let v1467 = p49 * v1354;
          let v1468 = v1467 + p50;
          p236 = v1468;
          break;
        }
        let v1469 = (v628 == 4u);
        if v1469 {
          let v1470 = p49 * v1354;
          let v1471 = (v1354 < 0.0f);
          if v1471 {
            p230 = v1470;
          } else {
            p230 = v1354;
          }
          p236 = p230;
          break;
        }
        let v1472 = (v628 == 5u);
        if v1472 {
          let v1473 = (v1354 > p49);
          if v1473 {
            p229 = v1354;
          } else {
            p229 = 0.0f;
          }
          p236 = p229;
          break;
        }
        let v1474 = (v628 == 6u);
        if v1474 {
          let v1475 = p50 * v1354;
          let v1476 = abs(v1475);
          let v1477 = min(v1476, 20.0f);
          let v1478 = -2.0f * v1477;
          let v1479 = exp(v1478);
          let v1480 = 1.0f - v1479;
          let v1481 = 1.0f + v1479;
          let v1482 = v1480 / v1481;
          let v1483 = (v1475 < 0.0f);
          if v1483 {
            let v1484 = -v1482;
            p228 = v1484;
          } else {
            let v1485 = bitcast<u32>(v1475);
            let v1486 = v1485 & 2139095040u;
            let v1487 = (v1486 == 2139095040u);
            if v1487 {
              let v1488 = v1485 & 8388607u;
              let v1489 = (v1488 != 0u);
              p226 = v1489;
            } else {
              p226 = v1487;
            }
            if p226 {
              p227 = v1475;
            } else {
              p227 = v1482;
            }
            p228 = p227;
          }
          let v1490 = p49 * p228;
          p236 = v1490;
          break;
        }
        let v1491 = (v628 == 7u);
        if v1491 {
          let v1492 = p49 * v1354;
          let v1493 = v1492 + p50;
          let v1494 = max(0.0f, v1493);
          let v1495 = min(1.0f, v1494);
          p236 = v1495;
          break;
        }
        let v1496 = (v628 == 8u);
        if v1496 {
          let v1497 = (v1354 >= 0.0f);
          if v1497 {
            p225 = v1354;
          } else {
            let v1498 = exp(v1354);
            let v1499 = v1498 - 1.0f;
            let v1500 = p49 * v1499;
            p225 = v1500;
          }
          p236 = p225;
          break;
        }
        let v1501 = (v628 == 9u);
        if v1501 {
          let v1502 = abs(v1354);
          let v1503 = 1.0f + v1502;
          let v1504 = v1354 / v1503;
          p236 = v1504;
          break;
        }
        let v1505 = max(v1354, 0.0f);
        let v1506 = abs(v1354);
        let v1507 = -v1506;
        let v1508 = exp(v1507);
        let v1509 = 1.0f + v1508;
        let v1510 = log(v1509);
        let v1511 = v1505 + v1510;
        p236 = v1511;
        break;
      }
      let v1512 = p224 * p236;
      let v1513 = bitcast<u32>(v1354);
      RS[(v914 * 4u) >> 2u] = v1513;
      let v1514 = v538 * 4u;
      let v1515 = v1514 >> 2u;
      let v1516 = bitcast<u32>(v1512);
      RS[(v1515 * 4u) >> 2u] = v1516;
    } else {
      let v1517 = (v284 == 1u);
      if v1517 {
        let v1518 = l3_pre[0];
        let v1519 = bitcast<f32>(rp[1][1]);
        loop {
          v1520 = (v1519 > 0.0f);
          if v1520 {
            let v1521 = bitcast<u32>(v1518);
            let v1522 = v1521 & 2139095040u;
            let v1523 = (v1522 == 2139095040u);
            if v1523 {
              let v1524 = v1521 & 8388607u;
              let v1525 = (v1524 != 0u);
              p113 = v1525;
            } else {
              p113 = v1523;
            }
            let v1526 = !p113;
            p114 = v1526;
          } else {
            p114 = v1520;
          }
          if p114 {
            let v1527 = -v1519;
            let v1528 = max(v1518, v1527);
            let v1529 = min(v1528, v1519);
            p115 = v1529;
            break;
          }
          p115 = v1518;
          break;
        }
        loop {
          v1530 = (v618 == 0u);
          if v1530 {
            let v1531 = -p115;
            let v1532 = exp(v1531);
            let v1533 = 1.0f + v1532;
            let v1534 = 1.0f / v1533;
            p127 = v1534;
            break;
          }
          let v1535 = (v618 == 1u);
          if v1535 {
            let v1536 = abs(p115);
            let v1537 = min(v1536, 20.0f);
            let v1538 = -2.0f * v1537;
            let v1539 = exp(v1538);
            let v1540 = 1.0f - v1539;
            let v1541 = 1.0f + v1539;
            let v1542 = v1540 / v1541;
            let v1543 = (p115 < 0.0f);
            if v1543 {
              let v1544 = -v1542;
              p126 = v1544;
            } else {
              let v1545 = bitcast<u32>(p115);
              let v1546 = v1545 & 2139095040u;
              let v1547 = (v1546 == 2139095040u);
              if v1547 {
                let v1548 = v1545 & 8388607u;
                let v1549 = (v1548 != 0u);
                p124 = v1549;
              } else {
                p124 = v1547;
              }
              if p124 {
                p125 = p115;
              } else {
                p125 = v1542;
              }
              p126 = p125;
            }
            p127 = p126;
            break;
          }
          let v1550 = (v618 == 2u);
          if v1550 {
            let v1551 = bitcast<u32>(p115);
            let v1552 = v1551 & 2139095040u;
            let v1553 = (v1552 == 2139095040u);
            if v1553 {
              let v1554 = v1551 & 8388607u;
              let v1555 = (v1554 != 0u);
              p122 = v1555;
            } else {
              p122 = v1553;
            }
            if p122 {
              p123 = p115;
            } else {
              let v1556 = max(p115, 0.0f);
              p123 = v1556;
            }
            p127 = p123;
            break;
          }
          let v1557 = (v618 == 3u);
          if v1557 {
            let v1558 = p45 * p115;
            let v1559 = v1558 + p46;
            p127 = v1559;
            break;
          }
          let v1560 = (v618 == 4u);
          if v1560 {
            let v1561 = p45 * p115;
            let v1562 = (p115 < 0.0f);
            if v1562 {
              p121 = v1561;
            } else {
              p121 = p115;
            }
            p127 = p121;
            break;
          }
          let v1563 = (v618 == 5u);
          if v1563 {
            let v1564 = (p115 > p45);
            if v1564 {
              p120 = p115;
            } else {
              p120 = 0.0f;
            }
            p127 = p120;
            break;
          }
          let v1565 = (v618 == 6u);
          if v1565 {
            let v1566 = p46 * p115;
            let v1567 = abs(v1566);
            let v1568 = min(v1567, 20.0f);
            let v1569 = -2.0f * v1568;
            let v1570 = exp(v1569);
            let v1571 = 1.0f - v1570;
            let v1572 = 1.0f + v1570;
            let v1573 = v1571 / v1572;
            let v1574 = (v1566 < 0.0f);
            if v1574 {
              let v1575 = -v1573;
              p119 = v1575;
            } else {
              let v1576 = bitcast<u32>(v1566);
              let v1577 = v1576 & 2139095040u;
              let v1578 = (v1577 == 2139095040u);
              if v1578 {
                let v1579 = v1576 & 8388607u;
                let v1580 = (v1579 != 0u);
                p117 = v1580;
              } else {
                p117 = v1578;
              }
              if p117 {
                p118 = v1566;
              } else {
                p118 = v1573;
              }
              p119 = p118;
            }
            let v1581 = p45 * p119;
            p127 = v1581;
            break;
          }
          let v1582 = (v618 == 7u);
          if v1582 {
            let v1583 = p45 * p115;
            let v1584 = v1583 + p46;
            let v1585 = max(0.0f, v1584);
            let v1586 = min(1.0f, v1585);
            p127 = v1586;
            break;
          }
          let v1587 = (v618 == 8u);
          if v1587 {
            let v1588 = (p115 >= 0.0f);
            if v1588 {
              p116 = p115;
            } else {
              let v1589 = exp(p115);
              let v1590 = v1589 - 1.0f;
              let v1591 = p45 * v1590;
              p116 = v1591;
            }
            p127 = p116;
            break;
          }
          let v1592 = (v618 == 9u);
          if v1592 {
            let v1593 = abs(p115);
            let v1594 = 1.0f + v1593;
            let v1595 = p115 / v1594;
            p127 = v1595;
            break;
          }
          let v1596 = max(p115, 0.0f);
          let v1597 = abs(p115);
          let v1598 = -v1597;
          let v1599 = exp(v1598);
          let v1600 = 1.0f + v1599;
          let v1601 = log(v1600);
          let v1602 = v1596 + v1601;
          p127 = v1602;
          break;
        }
        let v1603 = l3_pre[1];
        loop {
          if v1520 {
            let v1604 = bitcast<u32>(v1603);
            let v1605 = v1604 & 2139095040u;
            let v1606 = (v1605 == 2139095040u);
            if v1606 {
              let v1607 = v1604 & 8388607u;
              let v1608 = (v1607 != 0u);
              p128 = v1608;
            } else {
              p128 = v1606;
            }
            let v1609 = !p128;
            p129 = v1609;
          } else {
            p129 = v1520;
          }
          if p129 {
            let v1610 = -v1519;
            let v1611 = max(v1603, v1610);
            let v1612 = min(v1611, v1519);
            p130 = v1612;
            break;
          }
          p130 = v1603;
          break;
        }
        loop {
          if v1530 {
            let v1613 = -p130;
            let v1614 = exp(v1613);
            let v1615 = 1.0f + v1614;
            let v1616 = 1.0f / v1615;
            p142 = v1616;
            break;
          }
          let v1617 = (v618 == 1u);
          if v1617 {
            let v1618 = abs(p130);
            let v1619 = min(v1618, 20.0f);
            let v1620 = -2.0f * v1619;
            let v1621 = exp(v1620);
            let v1622 = 1.0f - v1621;
            let v1623 = 1.0f + v1621;
            let v1624 = v1622 / v1623;
            let v1625 = (p130 < 0.0f);
            if v1625 {
              let v1626 = -v1624;
              p141 = v1626;
            } else {
              let v1627 = bitcast<u32>(p130);
              let v1628 = v1627 & 2139095040u;
              let v1629 = (v1628 == 2139095040u);
              if v1629 {
                let v1630 = v1627 & 8388607u;
                let v1631 = (v1630 != 0u);
                p139 = v1631;
              } else {
                p139 = v1629;
              }
              if p139 {
                p140 = p130;
              } else {
                p140 = v1624;
              }
              p141 = p140;
            }
            p142 = p141;
            break;
          }
          let v1632 = (v618 == 2u);
          if v1632 {
            let v1633 = bitcast<u32>(p130);
            let v1634 = v1633 & 2139095040u;
            let v1635 = (v1634 == 2139095040u);
            if v1635 {
              let v1636 = v1633 & 8388607u;
              let v1637 = (v1636 != 0u);
              p137 = v1637;
            } else {
              p137 = v1635;
            }
            if p137 {
              p138 = p130;
            } else {
              let v1638 = max(p130, 0.0f);
              p138 = v1638;
            }
            p142 = p138;
            break;
          }
          let v1639 = (v618 == 3u);
          if v1639 {
            let v1640 = p45 * p130;
            let v1641 = v1640 + p46;
            p142 = v1641;
            break;
          }
          let v1642 = (v618 == 4u);
          if v1642 {
            let v1643 = p45 * p130;
            let v1644 = (p130 < 0.0f);
            if v1644 {
              p136 = v1643;
            } else {
              p136 = p130;
            }
            p142 = p136;
            break;
          }
          let v1645 = (v618 == 5u);
          if v1645 {
            let v1646 = (p130 > p45);
            if v1646 {
              p135 = p130;
            } else {
              p135 = 0.0f;
            }
            p142 = p135;
            break;
          }
          let v1647 = (v618 == 6u);
          if v1647 {
            let v1648 = p46 * p130;
            let v1649 = abs(v1648);
            let v1650 = min(v1649, 20.0f);
            let v1651 = -2.0f * v1650;
            let v1652 = exp(v1651);
            let v1653 = 1.0f - v1652;
            let v1654 = 1.0f + v1652;
            let v1655 = v1653 / v1654;
            let v1656 = (v1648 < 0.0f);
            if v1656 {
              let v1657 = -v1655;
              p134 = v1657;
            } else {
              let v1658 = bitcast<u32>(v1648);
              let v1659 = v1658 & 2139095040u;
              let v1660 = (v1659 == 2139095040u);
              if v1660 {
                let v1661 = v1658 & 8388607u;
                let v1662 = (v1661 != 0u);
                p132 = v1662;
              } else {
                p132 = v1660;
              }
              if p132 {
                p133 = v1648;
              } else {
                p133 = v1655;
              }
              p134 = p133;
            }
            let v1663 = p45 * p134;
            p142 = v1663;
            break;
          }
          let v1664 = (v618 == 7u);
          if v1664 {
            let v1665 = p45 * p130;
            let v1666 = v1665 + p46;
            let v1667 = max(0.0f, v1666);
            let v1668 = min(1.0f, v1667);
            p142 = v1668;
            break;
          }
          let v1669 = (v618 == 8u);
          if v1669 {
            let v1670 = (p130 >= 0.0f);
            if v1670 {
              p131 = p130;
            } else {
              let v1671 = exp(p130);
              let v1672 = v1671 - 1.0f;
              let v1673 = p45 * v1672;
              p131 = v1673;
            }
            p142 = p131;
            break;
          }
          let v1674 = (v618 == 9u);
          if v1674 {
            let v1675 = abs(p130);
            let v1676 = 1.0f + v1675;
            let v1677 = p130 / v1676;
            p142 = v1677;
            break;
          }
          let v1678 = max(p130, 0.0f);
          let v1679 = abs(p130);
          let v1680 = -v1679;
          let v1681 = exp(v1680);
          let v1682 = 1.0f + v1681;
          let v1683 = log(v1682);
          let v1684 = v1678 + v1683;
          p142 = v1684;
          break;
        }
        let v1685 = p142 * v553;
        let v1686 = v545 * 4u;
        let v1687 = v1686 >> 2u;
        let v1688 = bitcast<u32>(p127);
        RS[(v1687 * 4u) >> 2u] = v1688;
        let v1689 = v549 * 4u;
        let v1690 = v1689 >> 2u;
        let v1691 = bitcast<u32>(v1685);
        RS[(v1690 * 4u) >> 2u] = v1691;
      } else {
        if v334 {
          let v1692 = v545 * 4u;
          let v1693 = v1692 >> 2u;
          let v1694 = RS[(v1693 * 4u) >> 2u];
          let v1695 = bitcast<f32>(v1694);
          let v1696 = l3_pre[0];
          p96 = v1695;
          p97 = v1696;
        } else {
          let v1697 = l3_pre[0];
          let v1698 = bitcast<f32>(rp[1][1]);
          loop {
            v1699 = (v1698 > 0.0f);
            if v1699 {
              let v1700 = bitcast<u32>(v1697);
              let v1701 = v1700 & 2139095040u;
              let v1702 = (v1701 == 2139095040u);
              if v1702 {
                let v1703 = v1700 & 8388607u;
                let v1704 = (v1703 != 0u);
                p52 = v1704;
              } else {
                p52 = v1702;
              }
              let v1705 = !p52;
              p53 = v1705;
            } else {
              p53 = v1699;
            }
            if p53 {
              let v1706 = -v1698;
              let v1707 = max(v1697, v1706);
              let v1708 = min(v1707, v1698);
              p54 = v1708;
              break;
            }
            p54 = v1697;
            break;
          }
          loop {
            v1709 = (v618 == 0u);
            if v1709 {
              let v1710 = -p54;
              let v1711 = exp(v1710);
              let v1712 = 1.0f + v1711;
              let v1713 = 1.0f / v1712;
              p66 = v1713;
              break;
            }
            let v1714 = (v618 == 1u);
            if v1714 {
              let v1715 = abs(p54);
              let v1716 = min(v1715, 20.0f);
              let v1717 = -2.0f * v1716;
              let v1718 = exp(v1717);
              let v1719 = 1.0f - v1718;
              let v1720 = 1.0f + v1718;
              let v1721 = v1719 / v1720;
              let v1722 = (p54 < 0.0f);
              if v1722 {
                let v1723 = -v1721;
                p65 = v1723;
              } else {
                let v1724 = bitcast<u32>(p54);
                let v1725 = v1724 & 2139095040u;
                let v1726 = (v1725 == 2139095040u);
                if v1726 {
                  let v1727 = v1724 & 8388607u;
                  let v1728 = (v1727 != 0u);
                  p63 = v1728;
                } else {
                  p63 = v1726;
                }
                if p63 {
                  p64 = p54;
                } else {
                  p64 = v1721;
                }
                p65 = p64;
              }
              p66 = p65;
              break;
            }
            let v1729 = (v618 == 2u);
            if v1729 {
              let v1730 = bitcast<u32>(p54);
              let v1731 = v1730 & 2139095040u;
              let v1732 = (v1731 == 2139095040u);
              if v1732 {
                let v1733 = v1730 & 8388607u;
                let v1734 = (v1733 != 0u);
                p61 = v1734;
              } else {
                p61 = v1732;
              }
              if p61 {
                p62 = p54;
              } else {
                let v1735 = max(p54, 0.0f);
                p62 = v1735;
              }
              p66 = p62;
              break;
            }
            let v1736 = (v618 == 3u);
            if v1736 {
              let v1737 = p45 * p54;
              let v1738 = v1737 + p46;
              p66 = v1738;
              break;
            }
            let v1739 = (v618 == 4u);
            if v1739 {
              let v1740 = p45 * p54;
              let v1741 = (p54 < 0.0f);
              if v1741 {
                p60 = v1740;
              } else {
                p60 = p54;
              }
              p66 = p60;
              break;
            }
            let v1742 = (v618 == 5u);
            if v1742 {
              let v1743 = (p54 > p45);
              if v1743 {
                p59 = p54;
              } else {
                p59 = 0.0f;
              }
              p66 = p59;
              break;
            }
            let v1744 = (v618 == 6u);
            if v1744 {
              let v1745 = p46 * p54;
              let v1746 = abs(v1745);
              let v1747 = min(v1746, 20.0f);
              let v1748 = -2.0f * v1747;
              let v1749 = exp(v1748);
              let v1750 = 1.0f - v1749;
              let v1751 = 1.0f + v1749;
              let v1752 = v1750 / v1751;
              let v1753 = (v1745 < 0.0f);
              if v1753 {
                let v1754 = -v1752;
                p58 = v1754;
              } else {
                let v1755 = bitcast<u32>(v1745);
                let v1756 = v1755 & 2139095040u;
                let v1757 = (v1756 == 2139095040u);
                if v1757 {
                  let v1758 = v1755 & 8388607u;
                  let v1759 = (v1758 != 0u);
                  p56 = v1759;
                } else {
                  p56 = v1757;
                }
                if p56 {
                  p57 = v1745;
                } else {
                  p57 = v1752;
                }
                p58 = p57;
              }
              let v1760 = p45 * p58;
              p66 = v1760;
              break;
            }
            let v1761 = (v618 == 7u);
            if v1761 {
              let v1762 = p45 * p54;
              let v1763 = v1762 + p46;
              let v1764 = max(0.0f, v1763);
              let v1765 = min(1.0f, v1764);
              p66 = v1765;
              break;
            }
            let v1766 = (v618 == 8u);
            if v1766 {
              let v1767 = (p54 >= 0.0f);
              if v1767 {
                p55 = p54;
              } else {
                let v1768 = exp(p54);
                let v1769 = v1768 - 1.0f;
                let v1770 = p45 * v1769;
                p55 = v1770;
              }
              p66 = p55;
              break;
            }
            let v1771 = (v618 == 9u);
            if v1771 {
              let v1772 = abs(p54);
              let v1773 = 1.0f + v1772;
              let v1774 = p54 / v1773;
              p66 = v1774;
              break;
            }
            let v1775 = max(p54, 0.0f);
            let v1776 = abs(p54);
            let v1777 = -v1776;
            let v1778 = exp(v1777);
            let v1779 = 1.0f + v1778;
            let v1780 = log(v1779);
            let v1781 = v1775 + v1780;
            p66 = v1781;
            break;
          }
          let v1782 = l3_pre[1];
          loop {
            if v1699 {
              let v1783 = bitcast<u32>(v1782);
              let v1784 = v1783 & 2139095040u;
              let v1785 = (v1784 == 2139095040u);
              if v1785 {
                let v1786 = v1783 & 8388607u;
                let v1787 = (v1786 != 0u);
                p67 = v1787;
              } else {
                p67 = v1785;
              }
              let v1788 = !p67;
              p68 = v1788;
            } else {
              p68 = v1699;
            }
            if p68 {
              let v1789 = -v1698;
              let v1790 = max(v1782, v1789);
              let v1791 = min(v1790, v1698);
              p69 = v1791;
              break;
            }
            p69 = v1782;
            break;
          }
          loop {
            if v1709 {
              let v1792 = -p69;
              let v1793 = exp(v1792);
              let v1794 = 1.0f + v1793;
              let v1795 = 1.0f / v1794;
              p81 = v1795;
              break;
            }
            let v1796 = (v618 == 1u);
            if v1796 {
              let v1797 = abs(p69);
              let v1798 = min(v1797, 20.0f);
              let v1799 = -2.0f * v1798;
              let v1800 = exp(v1799);
              let v1801 = 1.0f - v1800;
              let v1802 = 1.0f + v1800;
              let v1803 = v1801 / v1802;
              let v1804 = (p69 < 0.0f);
              if v1804 {
                let v1805 = -v1803;
                p80 = v1805;
              } else {
                let v1806 = bitcast<u32>(p69);
                let v1807 = v1806 & 2139095040u;
                let v1808 = (v1807 == 2139095040u);
                if v1808 {
                  let v1809 = v1806 & 8388607u;
                  let v1810 = (v1809 != 0u);
                  p78 = v1810;
                } else {
                  p78 = v1808;
                }
                if p78 {
                  p79 = p69;
                } else {
                  p79 = v1803;
                }
                p80 = p79;
              }
              p81 = p80;
              break;
            }
            let v1811 = (v618 == 2u);
            if v1811 {
              let v1812 = bitcast<u32>(p69);
              let v1813 = v1812 & 2139095040u;
              let v1814 = (v1813 == 2139095040u);
              if v1814 {
                let v1815 = v1812 & 8388607u;
                let v1816 = (v1815 != 0u);
                p76 = v1816;
              } else {
                p76 = v1814;
              }
              if p76 {
                p77 = p69;
              } else {
                let v1817 = max(p69, 0.0f);
                p77 = v1817;
              }
              p81 = p77;
              break;
            }
            let v1818 = (v618 == 3u);
            if v1818 {
              let v1819 = p45 * p69;
              let v1820 = v1819 + p46;
              p81 = v1820;
              break;
            }
            let v1821 = (v618 == 4u);
            if v1821 {
              let v1822 = p45 * p69;
              let v1823 = (p69 < 0.0f);
              if v1823 {
                p75 = v1822;
              } else {
                p75 = p69;
              }
              p81 = p75;
              break;
            }
            let v1824 = (v618 == 5u);
            if v1824 {
              let v1825 = (p69 > p45);
              if v1825 {
                p74 = p69;
              } else {
                p74 = 0.0f;
              }
              p81 = p74;
              break;
            }
            let v1826 = (v618 == 6u);
            if v1826 {
              let v1827 = p46 * p69;
              let v1828 = abs(v1827);
              let v1829 = min(v1828, 20.0f);
              let v1830 = -2.0f * v1829;
              let v1831 = exp(v1830);
              let v1832 = 1.0f - v1831;
              let v1833 = 1.0f + v1831;
              let v1834 = v1832 / v1833;
              let v1835 = (v1827 < 0.0f);
              if v1835 {
                let v1836 = -v1834;
                p73 = v1836;
              } else {
                let v1837 = bitcast<u32>(v1827);
                let v1838 = v1837 & 2139095040u;
                let v1839 = (v1838 == 2139095040u);
                if v1839 {
                  let v1840 = v1837 & 8388607u;
                  let v1841 = (v1840 != 0u);
                  p71 = v1841;
                } else {
                  p71 = v1839;
                }
                if p71 {
                  p72 = v1827;
                } else {
                  p72 = v1834;
                }
                p73 = p72;
              }
              let v1842 = p45 * p73;
              p81 = v1842;
              break;
            }
            let v1843 = (v618 == 7u);
            if v1843 {
              let v1844 = p45 * p69;
              let v1845 = v1844 + p46;
              let v1846 = max(0.0f, v1845);
              let v1847 = min(1.0f, v1846);
              p81 = v1847;
              break;
            }
            let v1848 = (v618 == 8u);
            if v1848 {
              let v1849 = (p69 >= 0.0f);
              if v1849 {
                p70 = p69;
              } else {
                let v1850 = exp(p69);
                let v1851 = v1850 - 1.0f;
                let v1852 = p45 * v1851;
                p70 = v1852;
              }
              p81 = p70;
              break;
            }
            let v1853 = (v618 == 9u);
            if v1853 {
              let v1854 = abs(p69);
              let v1855 = 1.0f + v1854;
              let v1856 = p69 / v1855;
              p81 = v1856;
              break;
            }
            let v1857 = max(p69, 0.0f);
            let v1858 = abs(p69);
            let v1859 = -v1858;
            let v1860 = exp(v1859);
            let v1861 = 1.0f + v1860;
            let v1862 = log(v1861);
            let v1863 = v1857 + v1862;
            p81 = v1863;
            break;
          }
          let v1864 = 2u * v295;
          let v1865 = v576 + v1864;
          let v1866 = v1865 + v505;
          let v1867 = v1866 * 4u;
          let v1868 = v1867 >> 2u;
          let v1869 = RX[(v1868 * 4u) >> 2u];
          let v1870 = bitcast<f32>(v1869);
          if v578 {
            let v1871 = v583 + v1864;
            let v1872 = v1871 + v505;
            loop {
              v1873 = (v286 == 1u);
              if v1873 {
                p82 = v1873;
              } else {
                let v1874 = (v286 == 2u);
                p82 = v1874;
              }
              if p82 {
                p84 = 2u;
                break;
              }
              let v1875 = (v286 == 6u);
              if v1875 {
                p83 = v1875;
              } else {
                let v1876 = (v286 == 7u);
                p83 = v1876;
              }
              if p83 {
                p84 = 1u;
                break;
              }
              let v1877 = (v286 == 5u);
              if v1877 {
                p84 = 8u;
                break;
              }
              p84 = 4u;
              break;
            }
            loop {
              let v1878 = (p84 == 4u);
              if v1878 {
                let v1879 = v1872 * 4u;
                let v1880 = v1879 >> 2u;
                let v1881 = RB[(v1880 * 4u) >> 2u];
                p85 = v1881;
                break;
              }
              let v1882 = (p84 == 2u);
              if v1882 {
                let v1883 = v1872 >> 1u;
                let v1884 = v1883 * 4u;
                let v1885 = v1884 >> 2u;
                let v1886 = RB[(v1885 * 4u) >> 2u];
                let v1887 = v1872 & 1u;
                let v1888 = v1887 * 16u;
                let v1889 = v1888 & 31u;
                let v1890 = v1886 >> v1889;
                let v1891 = v1890 & 65535u;
                p85 = v1891;
                break;
              }
              let v1892 = v1872 >> 2u;
              let v1893 = v1892 * 4u;
              let v1894 = v1893 >> 2u;
              let v1895 = RB[(v1894 * 4u) >> 2u];
              let v1896 = v1872 & 3u;
              let v1897 = v1896 * 8u;
              let v1898 = v1897 & 31u;
              let v1899 = v1895 >> v1898;
              let v1900 = v1899 & 255u;
              p85 = v1900;
              break;
            }
            loop {
              if v1873 {
                loop {
                  let v1901 = p85 & 32768u;
                  let v1902 = v1901 << 16u;
                  let v1903 = p85 >> 10u;
                  let v1904 = v1903 & 31u;
                  let v1905 = p85 & 1023u;
                  let v1906 = (v1904 == 31u);
                  if v1906 {
                    let v1907 = v1902 | 2139095040u;
                    let v1908 = v1905 << 13u;
                    let v1909 = v1907 | v1908;
                    let v1910 = bitcast<f32>(v1909);
                    p86 = v1910;
                    break;
                  }
                  let v1911 = (v1904 == 0u);
                  if v1911 {
                    let v1912 = (v1905 == 0u);
                    if v1912 {
                      let v1913 = bitcast<f32>(v1902);
                      p86 = v1913;
                      break;
                    }
                    let v1914 = f32(v1905);
                    let v1915 = v1914 * 5.9604645E-8f;
                    let v1916 = bitcast<u32>(v1915);
                    let v1917 = v1916 | v1902;
                    let v1918 = bitcast<f32>(v1917);
                    p86 = v1918;
                    break;
                  }
                  let v1919 = v1904 + 112u;
                  let v1920 = v1919 << 23u;
                  let v1921 = v1902 | v1920;
                  let v1922 = v1905 << 13u;
                  let v1923 = v1921 | v1922;
                  let v1924 = bitcast<f32>(v1923);
                  p86 = v1924;
                  break;
                }
                p87 = p86;
                break;
              }
              let v1925 = (v286 == 2u);
              if v1925 {
                let v1926 = p85 << 16u;
                let v1927 = bitcast<f32>(v1926);
                p87 = v1927;
                break;
              }
              let v1928 = bitcast<f32>(p85);
              p87 = v1928;
              break;
            }
            let v1929 = p15 * v295;
            let v1930 = v583 + v1929;
            let v1931 = v1930 + v1864;
            let v1932 = v1931 + v505;
            loop {
              if v1873 {
                p88 = v1873;
              } else {
                let v1933 = (v286 == 2u);
                p88 = v1933;
              }
              if p88 {
                p90 = 2u;
                break;
              }
              let v1934 = (v286 == 6u);
              if v1934 {
                p89 = v1934;
              } else {
                let v1935 = (v286 == 7u);
                p89 = v1935;
              }
              if p89 {
                p90 = 1u;
                break;
              }
              let v1936 = (v286 == 5u);
              if v1936 {
                p90 = 8u;
                break;
              }
              p90 = 4u;
              break;
            }
            loop {
              let v1937 = (p90 == 4u);
              if v1937 {
                let v1938 = v1932 * 4u;
                let v1939 = v1938 >> 2u;
                let v1940 = RB[(v1939 * 4u) >> 2u];
                p91 = v1940;
                break;
              }
              let v1941 = (p90 == 2u);
              if v1941 {
                let v1942 = v1932 >> 1u;
                let v1943 = v1942 * 4u;
                let v1944 = v1943 >> 2u;
                let v1945 = RB[(v1944 * 4u) >> 2u];
                let v1946 = v1932 & 1u;
                let v1947 = v1946 * 16u;
                let v1948 = v1947 & 31u;
                let v1949 = v1945 >> v1948;
                let v1950 = v1949 & 65535u;
                p91 = v1950;
                break;
              }
              let v1951 = v1932 >> 2u;
              let v1952 = v1951 * 4u;
              let v1953 = v1952 >> 2u;
              let v1954 = RB[(v1953 * 4u) >> 2u];
              let v1955 = v1932 & 3u;
              let v1956 = v1955 * 8u;
              let v1957 = v1956 & 31u;
              let v1958 = v1954 >> v1957;
              let v1959 = v1958 & 255u;
              p91 = v1959;
              break;
            }
            loop {
              if v1873 {
                loop {
                  let v1960 = p91 & 32768u;
                  let v1961 = v1960 << 16u;
                  let v1962 = p91 >> 10u;
                  let v1963 = v1962 & 31u;
                  let v1964 = p91 & 1023u;
                  let v1965 = (v1963 == 31u);
                  if v1965 {
                    let v1966 = v1961 | 2139095040u;
                    let v1967 = v1964 << 13u;
                    let v1968 = v1966 | v1967;
                    let v1969 = bitcast<f32>(v1968);
                    p92 = v1969;
                    break;
                  }
                  let v1970 = (v1963 == 0u);
                  if v1970 {
                    let v1971 = (v1964 == 0u);
                    if v1971 {
                      let v1972 = bitcast<f32>(v1961);
                      p92 = v1972;
                      break;
                    }
                    let v1973 = f32(v1964);
                    let v1974 = v1973 * 5.9604645E-8f;
                    let v1975 = bitcast<u32>(v1974);
                    let v1976 = v1975 | v1961;
                    let v1977 = bitcast<f32>(v1976);
                    p92 = v1977;
                    break;
                  }
                  let v1978 = v1963 + 112u;
                  let v1979 = v1978 << 23u;
                  let v1980 = v1961 | v1979;
                  let v1981 = v1964 << 13u;
                  let v1982 = v1980 | v1981;
                  let v1983 = bitcast<f32>(v1982);
                  p92 = v1983;
                  break;
                }
                p93 = p92;
                break;
              }
              let v1984 = (v286 == 2u);
              if v1984 {
                let v1985 = p91 << 16u;
                let v1986 = bitcast<f32>(v1985);
                p93 = v1986;
                break;
              }
              let v1987 = bitcast<f32>(p91);
              p93 = v1987;
              break;
            }
            p94 = p87;
            p95 = p93;
          } else {
            p94 = 0.0f;
            p95 = 0.0f;
          }
          let v1988 = l2_rec[2];
          let v1989 = v1988 + p95;
          let v1990 = p81 * v1989;
          let v1991 = v1870 + v1990;
          let v1992 = v1991 + p94;
          p96 = p66;
          p97 = v1992;
        }
        let v1993 = bitcast<f32>(rp[1][1]);
        loop {
          let v1994 = (v1993 > 0.0f);
          if v1994 {
            let v1995 = bitcast<u32>(p97);
            let v1996 = v1995 & 2139095040u;
            let v1997 = (v1996 == 2139095040u);
            if v1997 {
              let v1998 = v1995 & 8388607u;
              let v1999 = (v1998 != 0u);
              p98 = v1999;
            } else {
              p98 = v1997;
            }
            let v2000 = !p98;
            p99 = v2000;
          } else {
            p99 = v1994;
          }
          if p99 {
            let v2001 = -v1993;
            let v2002 = max(p97, v2001);
            let v2003 = min(v2002, v1993);
            p100 = v2003;
            break;
          }
          p100 = p97;
          break;
        }
        loop {
          let v2004 = (v623 == 0u);
          if v2004 {
            let v2005 = -p100;
            let v2006 = exp(v2005);
            let v2007 = 1.0f + v2006;
            let v2008 = 1.0f / v2007;
            p112 = v2008;
            break;
          }
          let v2009 = (v623 == 1u);
          if v2009 {
            let v2010 = abs(p100);
            let v2011 = min(v2010, 20.0f);
            let v2012 = -2.0f * v2011;
            let v2013 = exp(v2012);
            let v2014 = 1.0f - v2013;
            let v2015 = 1.0f + v2013;
            let v2016 = v2014 / v2015;
            let v2017 = (p100 < 0.0f);
            if v2017 {
              let v2018 = -v2016;
              p111 = v2018;
            } else {
              let v2019 = bitcast<u32>(p100);
              let v2020 = v2019 & 2139095040u;
              let v2021 = (v2020 == 2139095040u);
              if v2021 {
                let v2022 = v2019 & 8388607u;
                let v2023 = (v2022 != 0u);
                p109 = v2023;
              } else {
                p109 = v2021;
              }
              if p109 {
                p110 = p100;
              } else {
                p110 = v2016;
              }
              p111 = p110;
            }
            p112 = p111;
            break;
          }
          let v2024 = (v623 == 2u);
          if v2024 {
            let v2025 = bitcast<u32>(p100);
            let v2026 = v2025 & 2139095040u;
            let v2027 = (v2026 == 2139095040u);
            if v2027 {
              let v2028 = v2025 & 8388607u;
              let v2029 = (v2028 != 0u);
              p107 = v2029;
            } else {
              p107 = v2027;
            }
            if p107 {
              p108 = p100;
            } else {
              let v2030 = max(p100, 0.0f);
              p108 = v2030;
            }
            p112 = p108;
            break;
          }
          let v2031 = (v623 == 3u);
          if v2031 {
            let v2032 = p47 * p100;
            let v2033 = v2032 + p48;
            p112 = v2033;
            break;
          }
          let v2034 = (v623 == 4u);
          if v2034 {
            let v2035 = p47 * p100;
            let v2036 = (p100 < 0.0f);
            if v2036 {
              p106 = v2035;
            } else {
              p106 = p100;
            }
            p112 = p106;
            break;
          }
          let v2037 = (v623 == 5u);
          if v2037 {
            let v2038 = (p100 > p47);
            if v2038 {
              p105 = p100;
            } else {
              p105 = 0.0f;
            }
            p112 = p105;
            break;
          }
          let v2039 = (v623 == 6u);
          if v2039 {
            let v2040 = p48 * p100;
            let v2041 = abs(v2040);
            let v2042 = min(v2041, 20.0f);
            let v2043 = -2.0f * v2042;
            let v2044 = exp(v2043);
            let v2045 = 1.0f - v2044;
            let v2046 = 1.0f + v2044;
            let v2047 = v2045 / v2046;
            let v2048 = (v2040 < 0.0f);
            if v2048 {
              let v2049 = -v2047;
              p104 = v2049;
            } else {
              let v2050 = bitcast<u32>(v2040);
              let v2051 = v2050 & 2139095040u;
              let v2052 = (v2051 == 2139095040u);
              if v2052 {
                let v2053 = v2050 & 8388607u;
                let v2054 = (v2053 != 0u);
                p102 = v2054;
              } else {
                p102 = v2052;
              }
              if p102 {
                p103 = v2040;
              } else {
                p103 = v2047;
              }
              p104 = p103;
            }
            let v2055 = p47 * p104;
            p112 = v2055;
            break;
          }
          let v2056 = (v623 == 7u);
          if v2056 {
            let v2057 = p47 * p100;
            let v2058 = v2057 + p48;
            let v2059 = max(0.0f, v2058);
            let v2060 = min(1.0f, v2059);
            p112 = v2060;
            break;
          }
          let v2061 = (v623 == 8u);
          if v2061 {
            let v2062 = (p100 >= 0.0f);
            if v2062 {
              p101 = p100;
            } else {
              let v2063 = exp(p100);
              let v2064 = v2063 - 1.0f;
              let v2065 = p47 * v2064;
              p101 = v2065;
            }
            p112 = p101;
            break;
          }
          let v2066 = (v623 == 9u);
          if v2066 {
            let v2067 = abs(p100);
            let v2068 = 1.0f + v2067;
            let v2069 = p100 / v2068;
            p112 = v2069;
            break;
          }
          let v2070 = max(p100, 0.0f);
          let v2071 = abs(p100);
          let v2072 = -v2071;
          let v2073 = exp(v2072);
          let v2074 = 1.0f + v2073;
          let v2075 = log(v2074);
          let v2076 = v2070 + v2075;
          p112 = v2076;
          break;
        }
        let v2077 = 1.0f - p96;
        let v2078 = v2077 * p112;
        let v2079 = p96 * v553;
        let v2080 = v2078 + v2079;
        let v2081 = v538 * 4u;
        let v2082 = v2081 >> 2u;
        let v2083 = bitcast<u32>(v2080);
        RS[(v2082 * 4u) >> 2u] = v2083;
      }
    }
  }
  return;
}

@compute @workgroup_size(256, 1, 1)
fn RcStep(@builtin(workgroup_id) a_RcStep_gid: vec3<u32>, @builtin(local_invocation_id) a_RcStep_tid: vec3<u32>) {
  let v2084 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v2084;
  let v2085 = a_RcStep_gid;
  let v2086 = a_RcStep_tid;
  RcStep_2(v2085, v2086);
  return;
}

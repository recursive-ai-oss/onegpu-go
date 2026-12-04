var<private> const_bits_7fc00000: u32 = 0x7fc00000u;
var<private> kErfInv: array<f32, 80>;
@group(0) @binding(2) var<uniform> rp: array<vec4<u32>, 4>;
@group(0) @binding(0) var<storage, read_write> RX: array<u32>;
@group(0) @binding(1) var<storage, read_write> RO: array<u32>;

fn OneResize(l0_e: u32) -> u32 {
  var p2: bool;
  var p3: bool;
  var p4: bool;
  var p5: u32;
  var p6: u32;
  var p7: u32;
  var p8: i32;
  var p9: u32;
  var p10: bool;
  var p11: bool;
  var p12: bool;
  var p13: u32;
  var p14: i32;
  var p15: u32;
  var p16: bool;
  var p17: u32;
  var p18: u32;
  var p19: f32;
  var p20: bool;
  var p21: bool;
  var p22: bool;
  var p23: u32;
  var p24: u32;
  var p25: u32;
  var p26: i32;
  var p27: u32;
  var p28: bool;
  var p29: bool;
  var p30: bool;
  var p31: u32;
  var p32: i32;
  var p33: u32;
  var p34: bool;
  var p35: u32;
  var p36: u32;
  var p37: f32;
  var p38: bool;
  var p39: bool;
  var p40: bool;
  var p41: u32;
  var p42: u32;
  var p43: u32;
  var p44: i32;
  var p45: u32;
  var p46: bool;
  var p47: bool;
  var p48: bool;
  var p49: u32;
  var p50: i32;
  var p51: u32;
  var p52: bool;
  var p53: u32;
  var p54: u32;
  var p55: f32;
  var p56: bool;
  var p57: bool;
  var p58: bool;
  var p59: u32;
  var p60: u32;
  var p61: u32;
  var p62: i32;
  var p63: u32;
  var p64: bool;
  var p65: bool;
  var p66: bool;
  var p67: u32;
  var p68: i32;
  var p69: u32;
  var p70: bool;
  var p71: u32;
  var p72: u32;
  var p73: f32;
  var p74: bool;
  var p75: bool;
  var p76: bool;
  var p77: u32;
  var p78: u32;
  var p79: u32;
  var p80: i32;
  var p81: u32;
  var p82: bool;
  var p83: bool;
  var p84: bool;
  var p85: u32;
  var p86: i32;
  var p87: u32;
  var p88: bool;
  var p89: u32;
  var p90: u32;
  var p91: f32;
  var p92: bool;
  var p93: bool;
  var p94: bool;
  var p95: u32;
  var p96: u32;
  var p97: u32;
  var p98: i32;
  var p99: u32;
  var p100: bool;
  var p101: bool;
  var p102: bool;
  var p103: u32;
  var p104: i32;
  var p105: u32;
  var p106: bool;
  var p107: u32;
  var p108: u32;
  var p109: f32;
  var p110: f32;
  var p111: bool;
  var p112: bool;
  var p113: bool;
  var p114: u32;
  var p115: u32;
  var p116: u32;
  var p117: i32;
  var p118: u32;
  var p119: bool;
  var p120: bool;
  var p121: bool;
  var p122: u32;
  var p123: i32;
  var p124: u32;
  var p125: bool;
  var p126: u32;
  var p127: u32;
  var p128: f32;
  var p129: bool;
  var p130: bool;
  var p131: bool;
  var p132: u32;
  var p133: u32;
  var p134: u32;
  var p135: i32;
  var p136: u32;
  var p137: bool;
  var p138: bool;
  var p139: bool;
  var p140: u32;
  var p141: i32;
  var p142: u32;
  var p143: bool;
  var p144: u32;
  var p145: u32;
  var p146: f32;
  var p147: bool;
  var p148: bool;
  var p149: bool;
  var p150: u32;
  var p151: u32;
  var p152: u32;
  var p153: i32;
  var p154: u32;
  var p155: bool;
  var p156: bool;
  var p157: bool;
  var p158: u32;
  var p159: i32;
  var p160: u32;
  var p161: bool;
  var p162: u32;
  var p163: u32;
  var p164: f32;
  var p165: bool;
  var p166: bool;
  var p167: bool;
  var p168: u32;
  var p169: u32;
  var p170: u32;
  var p171: i32;
  var p172: u32;
  var p173: bool;
  var p174: bool;
  var p175: bool;
  var p176: u32;
  var p177: i32;
  var p178: u32;
  var p179: bool;
  var p180: u32;
  var p181: u32;
  var p182: f32;
  var p183: bool;
  var p184: bool;
  var p185: bool;
  var p186: u32;
  var p187: u32;
  var p188: u32;
  var p189: i32;
  var p190: u32;
  var p191: bool;
  var p192: bool;
  var p193: bool;
  var p194: u32;
  var p195: i32;
  var p196: u32;
  var p197: bool;
  var p198: u32;
  var p199: u32;
  var p200: f32;
  var p201: bool;
  var p202: bool;
  var p203: bool;
  var p204: u32;
  var p205: u32;
  var p206: u32;
  var p207: i32;
  var p208: u32;
  var p209: bool;
  var p210: bool;
  var p211: bool;
  var p212: u32;
  var p213: i32;
  var p214: u32;
  var p215: bool;
  var p216: u32;
  var p217: u32;
  var p218: f32;
  var p219: f32;
  var p220: bool;
  var p221: f32;
  var p222: bool;
  var p223: f32;
  var p224: bool;
  var p225: bool;
  var p226: u32;
  var p227: u32;
  var p228: f32;
  var p229: f32;
  var p230: bool;
  var p231: bool;
  var p232: u32;
  var p233: u32;
  var p234: f32;
  var p235: f32;
  var p236: f32;
  var p237: f32;
  var p238: f32;
  var p239: f32;
  var p240: bool;
  var p241: bool;
  var p242: bool;
  var p243: bool;
  var p244: bool;
  var p245: f32;
  var p246: f32;
  var p247: f32;
  var p248: bool;
  var p249: bool;
  var p250: u32;
  var p251: u32;
  var p252: f32;
  var p253: f32;
  var p254: bool;
  var p255: bool;
  var p256: u32;
  var p257: u32;
  var p258: f32;
  var p259: f32;
  var p260: f32;
  var p261: f32;
  var p262: f32;
  var p263: f32;
  var p264: bool;
  var p265: bool;
  var p266: bool;
  var p267: bool;
  var p268: bool;
  var p269: f32;
  var p270: f32;
  var p271: f32;
  var p272: f32;
  var p273: f32;
  var p274: bool;
  var p275: bool;
  var p276: bool;
  var p277: bool;
  var p278: bool;
  var p279: f32;
  var p280: f32;
  var p281: f32;
  var p282: bool;
  var p283: bool;
  var p284: u32;
  var p285: u32;
  var p286: f32;
  var p287: f32;
  var p288: bool;
  var p289: bool;
  var p290: u32;
  var p291: u32;
  var p292: f32;
  var p293: f32;
  var p294: f32;
  var p295: f32;
  var p296: f32;
  var p297: f32;
  var p298: bool;
  var p299: bool;
  var p300: bool;
  var p301: bool;
  var p302: bool;
  var p303: f32;
  var p304: f32;
  var p305: f32;
  var p306: f32;
  var p307: bool;
  var p308: bool;
  var p309: u32;
  var p310: u32;
  var p311: f32;
  var p312: f32;
  var p313: bool;
  var p314: bool;
  var p315: u32;
  var p316: u32;
  var p317: f32;
  var p318: f32;
  var p319: f32;
  var p320: f32;
  var p321: f32;
  var p322: f32;
  var p323: bool;
  var p324: bool;
  var p325: bool;
  var p326: bool;
  var p327: bool;
  var p328: f32;
  var p329: f32;
  var p330: f32;
  var p331: f32;
  var p332: bool;
  var p333: u32;
  var p334: bool;
  var p335: bool;
  var p336: u32;
  var p337: bool;
  var p338: bool;
  var p339: u32;
  var p340: u32;
  var p341: u32;
  var p342: f32;
  var p343: f32;
  var p344: f32;
  var p345: f32;
  var p346: u32;
  var p347: f32;
  var p348: f32;
  var p349: f32;
  var p350: f32;
  var p351: u32;
  var p352: bool;
  var p353: bool;
  var p354: u32;
  var p355: u32;
  var v364: u32;
  var v365: bool;
  var v1078: u32;
  var v1079: bool;
  var v1182: bool;
  var v1325: bool;
  var v1467: bool;
  let v355 = rp[1][3];
  let v356 = l0_e % v355;
  let v357 = l0_e / v355;
  let v358 = rp[1][2];
  let v359 = v357 % v358;
  let v360 = v357 / v358;
  let v361 = rp[1][0];
  let v362 = bitcast<f32>(rp[2][2]);
  loop {
    let v363 = f32(v359);
    v364 = rp[2][0];
    v365 = (v364 == 0u);
    if v365 {
      let v366 = v363 + 0.5f;
      loop {
        let v367 = bitcast<u32>(v366);
        let v368 = bitcast<u32>(v362);
        let v369 = v367 >> 23u;
        let v370 = v369 & 255u;
        let v371 = v368 >> 23u;
        let v372 = v371 & 255u;
        let v373 = (v370 == 0u);
        if v373 {
          p92 = v373;
        } else {
          let v374 = (v370 == 255u);
          p92 = v374;
        }
        if p92 {
          p93 = p92;
        } else {
          let v375 = (v372 == 0u);
          p93 = v375;
        }
        if p93 {
          p94 = p93;
        } else {
          let v376 = (v372 == 255u);
          p94 = v376;
        }
        if p94 {
          let v377 = v366 / v362;
          p109 = v377;
          break;
        }
        let v378 = v367 & 8388607u;
        let v379 = v378 | 8388608u;
        let v380 = v368 & 8388607u;
        let v381 = v380 | 8388608u;
        p95 = 0u;
        p96 = v379;
        p97 = 0u;
        loop {
          let v382 = (p97 < 27u);
          if !(v382) {
            break;
          }
          let v383 = p95 << 1u;
          let v384 = (p96 >= v381);
          if v384 {
            let v385 = v383 | 1u;
            let v386 = p96 - v381;
            p107 = v385;
            p108 = v386;
          } else {
            p107 = v383;
            p108 = p96;
          }
          let v387 = p108 << 1u;
          continuing {
            let v388 = p97 + 1u;
            p95 = p107;
            p96 = v387;
            p97 = v388;
          }
        }
        let v389 = i32(v370);
        let v390 = i32(v372);
        let v391 = v389 - v390;
        let v392 = v391 + 127i;
        let v393 = (p95 >= 67108864u);
        if v393 {
          p98 = v392;
          p99 = 3u;
        } else {
          let v394 = v392 - 1i;
          p98 = v394;
          p99 = 2u;
        }
        let v395 = p99 & 31u;
        let v396 = p95 >> v395;
        let v397 = 1u << v395;
        let v398 = v397 - 1u;
        let v399 = p95 & v398;
        let v400 = p99 - 1u;
        let v401 = v400 & 31u;
        let v402 = 1u << v401;
        let v403 = (v399 > v402);
        if v403 {
          p102 = v403;
        } else {
          let v404 = (v399 == v402);
          if v404 {
            let v405 = (p96 != 0u);
            if v405 {
              p100 = v405;
            } else {
              let v406 = v396 & 1u;
              let v407 = (v406 != 0u);
              p100 = v407;
            }
            p101 = p100;
          } else {
            p101 = v404;
          }
          p102 = p101;
        }
        if p102 {
          let v408 = v396 + 1u;
          p103 = v408;
        } else {
          p103 = v396;
        }
        let v409 = (p103 == 16777216u);
        if v409 {
          let v410 = p98 + 1i;
          p104 = v410;
          p105 = 8388608u;
        } else {
          p104 = p98;
          p105 = p103;
        }
        let v411 = (p104 <= 0i);
        if v411 {
          p106 = v411;
        } else {
          let v412 = (p104 >= 255i);
          p106 = v412;
        }
        if p106 {
          let v413 = v366 / v362;
          p109 = v413;
          break;
        }
        let v414 = v367 ^ v368;
        let v415 = v414 & 2147483648u;
        let v416 = u32(p104);
        let v417 = v416 << 23u;
        let v418 = v415 | v417;
        let v419 = p105 & 8388607u;
        let v420 = v418 | v419;
        let v421 = bitcast<f32>(v420);
        p109 = v421;
        break;
      }
      let v422 = p109 - 0.5f;
      p110 = v422;
      break;
    }
    let v423 = (v364 == 1u);
    if v423 {
      let v424 = (v358 <= 1u);
      if v424 {
        p110 = 0.0f;
        break;
      }
      let v425 = v363 + 0.5f;
      loop {
        let v426 = bitcast<u32>(v425);
        let v427 = bitcast<u32>(v362);
        let v428 = v426 >> 23u;
        let v429 = v428 & 255u;
        let v430 = v427 >> 23u;
        let v431 = v430 & 255u;
        let v432 = (v429 == 0u);
        if v432 {
          p74 = v432;
        } else {
          let v433 = (v429 == 255u);
          p74 = v433;
        }
        if p74 {
          p75 = p74;
        } else {
          let v434 = (v431 == 0u);
          p75 = v434;
        }
        if p75 {
          p76 = p75;
        } else {
          let v435 = (v431 == 255u);
          p76 = v435;
        }
        if p76 {
          let v436 = v425 / v362;
          p91 = v436;
          break;
        }
        let v437 = v426 & 8388607u;
        let v438 = v437 | 8388608u;
        let v439 = v427 & 8388607u;
        let v440 = v439 | 8388608u;
        p77 = 0u;
        p78 = v438;
        p79 = 0u;
        loop {
          let v441 = (p79 < 27u);
          if !(v441) {
            break;
          }
          let v442 = p77 << 1u;
          let v443 = (p78 >= v440);
          if v443 {
            let v444 = v442 | 1u;
            let v445 = p78 - v440;
            p89 = v444;
            p90 = v445;
          } else {
            p89 = v442;
            p90 = p78;
          }
          let v446 = p90 << 1u;
          continuing {
            let v447 = p79 + 1u;
            p77 = p89;
            p78 = v446;
            p79 = v447;
          }
        }
        let v448 = i32(v429);
        let v449 = i32(v431);
        let v450 = v448 - v449;
        let v451 = v450 + 127i;
        let v452 = (p77 >= 67108864u);
        if v452 {
          p80 = v451;
          p81 = 3u;
        } else {
          let v453 = v451 - 1i;
          p80 = v453;
          p81 = 2u;
        }
        let v454 = p81 & 31u;
        let v455 = p77 >> v454;
        let v456 = 1u << v454;
        let v457 = v456 - 1u;
        let v458 = p77 & v457;
        let v459 = p81 - 1u;
        let v460 = v459 & 31u;
        let v461 = 1u << v460;
        let v462 = (v458 > v461);
        if v462 {
          p84 = v462;
        } else {
          let v463 = (v458 == v461);
          if v463 {
            let v464 = (p78 != 0u);
            if v464 {
              p82 = v464;
            } else {
              let v465 = v455 & 1u;
              let v466 = (v465 != 0u);
              p82 = v466;
            }
            p83 = p82;
          } else {
            p83 = v463;
          }
          p84 = p83;
        }
        if p84 {
          let v467 = v455 + 1u;
          p85 = v467;
        } else {
          p85 = v455;
        }
        let v468 = (p85 == 16777216u);
        if v468 {
          let v469 = p80 + 1i;
          p86 = v469;
          p87 = 8388608u;
        } else {
          p86 = p80;
          p87 = p85;
        }
        let v470 = (p86 <= 0i);
        if v470 {
          p88 = v470;
        } else {
          let v471 = (p86 >= 255i);
          p88 = v471;
        }
        if p88 {
          let v472 = v425 / v362;
          p91 = v472;
          break;
        }
        let v473 = v426 ^ v427;
        let v474 = v473 & 2147483648u;
        let v475 = u32(p86);
        let v476 = v475 << 23u;
        let v477 = v474 | v476;
        let v478 = p87 & 8388607u;
        let v479 = v477 | v478;
        let v480 = bitcast<f32>(v479);
        p91 = v480;
        break;
      }
      let v481 = p91 - 0.5f;
      p110 = v481;
      break;
    }
    let v482 = (v364 == 2u);
    if v482 {
      let v483 = (v358 <= 1u);
      if v483 {
        p110 = 0.0f;
        break;
      }
      let v484 = f32(v361);
      let v485 = v484 - 1.0f;
      let v486 = v363 * v485;
      let v487 = f32(v358);
      let v488 = v487 - 1.0f;
      loop {
        let v489 = bitcast<u32>(v486);
        let v490 = bitcast<u32>(v488);
        let v491 = v489 >> 23u;
        let v492 = v491 & 255u;
        let v493 = v490 >> 23u;
        let v494 = v493 & 255u;
        let v495 = (v492 == 0u);
        if v495 {
          p56 = v495;
        } else {
          let v496 = (v492 == 255u);
          p56 = v496;
        }
        if p56 {
          p57 = p56;
        } else {
          let v497 = (v494 == 0u);
          p57 = v497;
        }
        if p57 {
          p58 = p57;
        } else {
          let v498 = (v494 == 255u);
          p58 = v498;
        }
        if p58 {
          let v499 = v486 / v488;
          p73 = v499;
          break;
        }
        let v500 = v489 & 8388607u;
        let v501 = v500 | 8388608u;
        let v502 = v490 & 8388607u;
        let v503 = v502 | 8388608u;
        p59 = 0u;
        p60 = v501;
        p61 = 0u;
        loop {
          let v504 = (p61 < 27u);
          if !(v504) {
            break;
          }
          let v505 = p59 << 1u;
          let v506 = (p60 >= v503);
          if v506 {
            let v507 = v505 | 1u;
            let v508 = p60 - v503;
            p71 = v507;
            p72 = v508;
          } else {
            p71 = v505;
            p72 = p60;
          }
          let v509 = p72 << 1u;
          continuing {
            let v510 = p61 + 1u;
            p59 = p71;
            p60 = v509;
            p61 = v510;
          }
        }
        let v511 = i32(v492);
        let v512 = i32(v494);
        let v513 = v511 - v512;
        let v514 = v513 + 127i;
        let v515 = (p59 >= 67108864u);
        if v515 {
          p62 = v514;
          p63 = 3u;
        } else {
          let v516 = v514 - 1i;
          p62 = v516;
          p63 = 2u;
        }
        let v517 = p63 & 31u;
        let v518 = p59 >> v517;
        let v519 = 1u << v517;
        let v520 = v519 - 1u;
        let v521 = p59 & v520;
        let v522 = p63 - 1u;
        let v523 = v522 & 31u;
        let v524 = 1u << v523;
        let v525 = (v521 > v524);
        if v525 {
          p66 = v525;
        } else {
          let v526 = (v521 == v524);
          if v526 {
            let v527 = (p60 != 0u);
            if v527 {
              p64 = v527;
            } else {
              let v528 = v518 & 1u;
              let v529 = (v528 != 0u);
              p64 = v529;
            }
            p65 = p64;
          } else {
            p65 = v526;
          }
          p66 = p65;
        }
        if p66 {
          let v530 = v518 + 1u;
          p67 = v530;
        } else {
          p67 = v518;
        }
        let v531 = (p67 == 16777216u);
        if v531 {
          let v532 = p62 + 1i;
          p68 = v532;
          p69 = 8388608u;
        } else {
          p68 = p62;
          p69 = p67;
        }
        let v533 = (p68 <= 0i);
        if v533 {
          p70 = v533;
        } else {
          let v534 = (p68 >= 255i);
          p70 = v534;
        }
        if p70 {
          let v535 = v486 / v488;
          p73 = v535;
          break;
        }
        let v536 = v489 ^ v490;
        let v537 = v536 & 2147483648u;
        let v538 = u32(p68);
        let v539 = v538 << 23u;
        let v540 = v537 | v539;
        let v541 = p69 & 8388607u;
        let v542 = v540 | v541;
        let v543 = bitcast<f32>(v542);
        p73 = v543;
        break;
      }
      p110 = p73;
      break;
    }
    let v544 = (v364 == 3u);
    if v544 {
      loop {
        let v545 = bitcast<u32>(v363);
        let v546 = bitcast<u32>(v362);
        let v547 = v545 >> 23u;
        let v548 = v547 & 255u;
        let v549 = v546 >> 23u;
        let v550 = v549 & 255u;
        let v551 = (v548 == 0u);
        if v551 {
          p38 = v551;
        } else {
          let v552 = (v548 == 255u);
          p38 = v552;
        }
        if p38 {
          p39 = p38;
        } else {
          let v553 = (v550 == 0u);
          p39 = v553;
        }
        if p39 {
          p40 = p39;
        } else {
          let v554 = (v550 == 255u);
          p40 = v554;
        }
        if p40 {
          let v555 = v363 / v362;
          p55 = v555;
          break;
        }
        let v556 = v545 & 8388607u;
        let v557 = v556 | 8388608u;
        let v558 = v546 & 8388607u;
        let v559 = v558 | 8388608u;
        p41 = 0u;
        p42 = v557;
        p43 = 0u;
        loop {
          let v560 = (p43 < 27u);
          if !(v560) {
            break;
          }
          let v561 = p41 << 1u;
          let v562 = (p42 >= v559);
          if v562 {
            let v563 = v561 | 1u;
            let v564 = p42 - v559;
            p53 = v563;
            p54 = v564;
          } else {
            p53 = v561;
            p54 = p42;
          }
          let v565 = p54 << 1u;
          continuing {
            let v566 = p43 + 1u;
            p41 = p53;
            p42 = v565;
            p43 = v566;
          }
        }
        let v567 = i32(v548);
        let v568 = i32(v550);
        let v569 = v567 - v568;
        let v570 = v569 + 127i;
        let v571 = (p41 >= 67108864u);
        if v571 {
          p44 = v570;
          p45 = 3u;
        } else {
          let v572 = v570 - 1i;
          p44 = v572;
          p45 = 2u;
        }
        let v573 = p45 & 31u;
        let v574 = p41 >> v573;
        let v575 = 1u << v573;
        let v576 = v575 - 1u;
        let v577 = p41 & v576;
        let v578 = p45 - 1u;
        let v579 = v578 & 31u;
        let v580 = 1u << v579;
        let v581 = (v577 > v580);
        if v581 {
          p48 = v581;
        } else {
          let v582 = (v577 == v580);
          if v582 {
            let v583 = (p42 != 0u);
            if v583 {
              p46 = v583;
            } else {
              let v584 = v574 & 1u;
              let v585 = (v584 != 0u);
              p46 = v585;
            }
            p47 = p46;
          } else {
            p47 = v582;
          }
          p48 = p47;
        }
        if p48 {
          let v586 = v574 + 1u;
          p49 = v586;
        } else {
          p49 = v574;
        }
        let v587 = (p49 == 16777216u);
        if v587 {
          let v588 = p44 + 1i;
          p50 = v588;
          p51 = 8388608u;
        } else {
          p50 = p44;
          p51 = p49;
        }
        let v589 = (p50 <= 0i);
        if v589 {
          p52 = v589;
        } else {
          let v590 = (p50 >= 255i);
          p52 = v590;
        }
        if p52 {
          let v591 = v363 / v362;
          p55 = v591;
          break;
        }
        let v592 = v545 ^ v546;
        let v593 = v592 & 2147483648u;
        let v594 = u32(p50);
        let v595 = v594 << 23u;
        let v596 = v593 | v595;
        let v597 = p51 & 8388607u;
        let v598 = v596 | v597;
        let v599 = bitcast<f32>(v598);
        p55 = v599;
        break;
      }
      p110 = p55;
      break;
    }
    let v600 = f32(v361);
    let v601 = v362 * v600;
    let v602 = f32(v358);
    loop {
      let v603 = bitcast<u32>(v602);
      let v604 = bitcast<u32>(v601);
      let v605 = v603 >> 23u;
      let v606 = v605 & 255u;
      let v607 = v604 >> 23u;
      let v608 = v607 & 255u;
      let v609 = (v606 == 0u);
      if v609 {
        p2 = v609;
      } else {
        let v610 = (v606 == 255u);
        p2 = v610;
      }
      if p2 {
        p3 = p2;
      } else {
        let v611 = (v608 == 0u);
        p3 = v611;
      }
      if p3 {
        p4 = p3;
      } else {
        let v612 = (v608 == 255u);
        p4 = v612;
      }
      if p4 {
        let v613 = v602 / v601;
        p19 = v613;
        break;
      }
      let v614 = v603 & 8388607u;
      let v615 = v614 | 8388608u;
      let v616 = v604 & 8388607u;
      let v617 = v616 | 8388608u;
      p5 = 0u;
      p6 = v615;
      p7 = 0u;
      loop {
        let v618 = (p7 < 27u);
        if !(v618) {
          break;
        }
        let v619 = p5 << 1u;
        let v620 = (p6 >= v617);
        if v620 {
          let v621 = v619 | 1u;
          let v622 = p6 - v617;
          p17 = v621;
          p18 = v622;
        } else {
          p17 = v619;
          p18 = p6;
        }
        let v623 = p18 << 1u;
        continuing {
          let v624 = p7 + 1u;
          p5 = p17;
          p6 = v623;
          p7 = v624;
        }
      }
      let v625 = i32(v606);
      let v626 = i32(v608);
      let v627 = v625 - v626;
      let v628 = v627 + 127i;
      let v629 = (p5 >= 67108864u);
      if v629 {
        p8 = v628;
        p9 = 3u;
      } else {
        let v630 = v628 - 1i;
        p8 = v630;
        p9 = 2u;
      }
      let v631 = p9 & 31u;
      let v632 = p5 >> v631;
      let v633 = 1u << v631;
      let v634 = v633 - 1u;
      let v635 = p5 & v634;
      let v636 = p9 - 1u;
      let v637 = v636 & 31u;
      let v638 = 1u << v637;
      let v639 = (v635 > v638);
      if v639 {
        p12 = v639;
      } else {
        let v640 = (v635 == v638);
        if v640 {
          let v641 = (p6 != 0u);
          if v641 {
            p10 = v641;
          } else {
            let v642 = v632 & 1u;
            let v643 = (v642 != 0u);
            p10 = v643;
          }
          p11 = p10;
        } else {
          p11 = v640;
        }
        p12 = p11;
      }
      if p12 {
        let v644 = v632 + 1u;
        p13 = v644;
      } else {
        p13 = v632;
      }
      let v645 = (p13 == 16777216u);
      if v645 {
        let v646 = p8 + 1i;
        p14 = v646;
        p15 = 8388608u;
      } else {
        p14 = p8;
        p15 = p13;
      }
      let v647 = (p14 <= 0i);
      if v647 {
        p16 = v647;
      } else {
        let v648 = (p14 >= 255i);
        p16 = v648;
      }
      if p16 {
        let v649 = v602 / v601;
        p19 = v649;
        break;
      }
      let v650 = v603 ^ v604;
      let v651 = v650 & 2147483648u;
      let v652 = u32(p14);
      let v653 = v652 << 23u;
      let v654 = v651 | v653;
      let v655 = p15 & 8388607u;
      let v656 = v654 | v655;
      let v657 = bitcast<f32>(v656);
      p19 = v657;
      break;
    }
    let v658 = v600 / 2.0f;
    let v659 = 1.0f - p19;
    let v660 = v658 * v659;
    let v661 = v363 + 0.5f;
    loop {
      let v662 = bitcast<u32>(v661);
      let v663 = bitcast<u32>(v362);
      let v664 = v662 >> 23u;
      let v665 = v664 & 255u;
      let v666 = v663 >> 23u;
      let v667 = v666 & 255u;
      let v668 = (v665 == 0u);
      if v668 {
        p20 = v668;
      } else {
        let v669 = (v665 == 255u);
        p20 = v669;
      }
      if p20 {
        p21 = p20;
      } else {
        let v670 = (v667 == 0u);
        p21 = v670;
      }
      if p21 {
        p22 = p21;
      } else {
        let v671 = (v667 == 255u);
        p22 = v671;
      }
      if p22 {
        let v672 = v661 / v362;
        p37 = v672;
        break;
      }
      let v673 = v662 & 8388607u;
      let v674 = v673 | 8388608u;
      let v675 = v663 & 8388607u;
      let v676 = v675 | 8388608u;
      p23 = 0u;
      p24 = v674;
      p25 = 0u;
      loop {
        let v677 = (p25 < 27u);
        if !(v677) {
          break;
        }
        let v678 = p23 << 1u;
        let v679 = (p24 >= v676);
        if v679 {
          let v680 = v678 | 1u;
          let v681 = p24 - v676;
          p35 = v680;
          p36 = v681;
        } else {
          p35 = v678;
          p36 = p24;
        }
        let v682 = p36 << 1u;
        continuing {
          let v683 = p25 + 1u;
          p23 = p35;
          p24 = v682;
          p25 = v683;
        }
      }
      let v684 = i32(v665);
      let v685 = i32(v667);
      let v686 = v684 - v685;
      let v687 = v686 + 127i;
      let v688 = (p23 >= 67108864u);
      if v688 {
        p26 = v687;
        p27 = 3u;
      } else {
        let v689 = v687 - 1i;
        p26 = v689;
        p27 = 2u;
      }
      let v690 = p27 & 31u;
      let v691 = p23 >> v690;
      let v692 = 1u << v690;
      let v693 = v692 - 1u;
      let v694 = p23 & v693;
      let v695 = p27 - 1u;
      let v696 = v695 & 31u;
      let v697 = 1u << v696;
      let v698 = (v694 > v697);
      if v698 {
        p30 = v698;
      } else {
        let v699 = (v694 == v697);
        if v699 {
          let v700 = (p24 != 0u);
          if v700 {
            p28 = v700;
          } else {
            let v701 = v691 & 1u;
            let v702 = (v701 != 0u);
            p28 = v702;
          }
          p29 = p28;
        } else {
          p29 = v699;
        }
        p30 = p29;
      }
      if p30 {
        let v703 = v691 + 1u;
        p31 = v703;
      } else {
        p31 = v691;
      }
      let v704 = (p31 == 16777216u);
      if v704 {
        let v705 = p26 + 1i;
        p32 = v705;
        p33 = 8388608u;
      } else {
        p32 = p26;
        p33 = p31;
      }
      let v706 = (p32 <= 0i);
      if v706 {
        p34 = v706;
      } else {
        let v707 = (p32 >= 255i);
        p34 = v707;
      }
      if p34 {
        let v708 = v661 / v362;
        p37 = v708;
        break;
      }
      let v709 = v662 ^ v663;
      let v710 = v709 & 2147483648u;
      let v711 = u32(p32);
      let v712 = v711 << 23u;
      let v713 = v710 | v712;
      let v714 = p33 & 8388607u;
      let v715 = v713 | v714;
      let v716 = bitcast<f32>(v715);
      p37 = v716;
      break;
    }
    let v717 = p37 - 0.5f;
    let v718 = v660 + v717;
    p110 = v718;
    break;
  }
  let v719 = rp[1][1];
  let v720 = bitcast<f32>(rp[2][3]);
  loop {
    let v721 = f32(v356);
    if v365 {
      let v722 = v721 + 0.5f;
      loop {
        let v723 = bitcast<u32>(v722);
        let v724 = bitcast<u32>(v720);
        let v725 = v723 >> 23u;
        let v726 = v725 & 255u;
        let v727 = v724 >> 23u;
        let v728 = v727 & 255u;
        let v729 = (v726 == 0u);
        if v729 {
          p201 = v729;
        } else {
          let v730 = (v726 == 255u);
          p201 = v730;
        }
        if p201 {
          p202 = p201;
        } else {
          let v731 = (v728 == 0u);
          p202 = v731;
        }
        if p202 {
          p203 = p202;
        } else {
          let v732 = (v728 == 255u);
          p203 = v732;
        }
        if p203 {
          let v733 = v722 / v720;
          p218 = v733;
          break;
        }
        let v734 = v723 & 8388607u;
        let v735 = v734 | 8388608u;
        let v736 = v724 & 8388607u;
        let v737 = v736 | 8388608u;
        p204 = 0u;
        p205 = v735;
        p206 = 0u;
        loop {
          let v738 = (p206 < 27u);
          if !(v738) {
            break;
          }
          let v739 = p204 << 1u;
          let v740 = (p205 >= v737);
          if v740 {
            let v741 = v739 | 1u;
            let v742 = p205 - v737;
            p216 = v741;
            p217 = v742;
          } else {
            p216 = v739;
            p217 = p205;
          }
          let v743 = p217 << 1u;
          continuing {
            let v744 = p206 + 1u;
            p204 = p216;
            p205 = v743;
            p206 = v744;
          }
        }
        let v745 = i32(v726);
        let v746 = i32(v728);
        let v747 = v745 - v746;
        let v748 = v747 + 127i;
        let v749 = (p204 >= 67108864u);
        if v749 {
          p207 = v748;
          p208 = 3u;
        } else {
          let v750 = v748 - 1i;
          p207 = v750;
          p208 = 2u;
        }
        let v751 = p208 & 31u;
        let v752 = p204 >> v751;
        let v753 = 1u << v751;
        let v754 = v753 - 1u;
        let v755 = p204 & v754;
        let v756 = p208 - 1u;
        let v757 = v756 & 31u;
        let v758 = 1u << v757;
        let v759 = (v755 > v758);
        if v759 {
          p211 = v759;
        } else {
          let v760 = (v755 == v758);
          if v760 {
            let v761 = (p205 != 0u);
            if v761 {
              p209 = v761;
            } else {
              let v762 = v752 & 1u;
              let v763 = (v762 != 0u);
              p209 = v763;
            }
            p210 = p209;
          } else {
            p210 = v760;
          }
          p211 = p210;
        }
        if p211 {
          let v764 = v752 + 1u;
          p212 = v764;
        } else {
          p212 = v752;
        }
        let v765 = (p212 == 16777216u);
        if v765 {
          let v766 = p207 + 1i;
          p213 = v766;
          p214 = 8388608u;
        } else {
          p213 = p207;
          p214 = p212;
        }
        let v767 = (p213 <= 0i);
        if v767 {
          p215 = v767;
        } else {
          let v768 = (p213 >= 255i);
          p215 = v768;
        }
        if p215 {
          let v769 = v722 / v720;
          p218 = v769;
          break;
        }
        let v770 = v723 ^ v724;
        let v771 = v770 & 2147483648u;
        let v772 = u32(p213);
        let v773 = v772 << 23u;
        let v774 = v771 | v773;
        let v775 = p214 & 8388607u;
        let v776 = v774 | v775;
        let v777 = bitcast<f32>(v776);
        p218 = v777;
        break;
      }
      let v778 = p218 - 0.5f;
      p219 = v778;
      break;
    }
    let v779 = (v364 == 1u);
    if v779 {
      let v780 = (v355 <= 1u);
      if v780 {
        p219 = 0.0f;
        break;
      }
      let v781 = v721 + 0.5f;
      loop {
        let v782 = bitcast<u32>(v781);
        let v783 = bitcast<u32>(v720);
        let v784 = v782 >> 23u;
        let v785 = v784 & 255u;
        let v786 = v783 >> 23u;
        let v787 = v786 & 255u;
        let v788 = (v785 == 0u);
        if v788 {
          p183 = v788;
        } else {
          let v789 = (v785 == 255u);
          p183 = v789;
        }
        if p183 {
          p184 = p183;
        } else {
          let v790 = (v787 == 0u);
          p184 = v790;
        }
        if p184 {
          p185 = p184;
        } else {
          let v791 = (v787 == 255u);
          p185 = v791;
        }
        if p185 {
          let v792 = v781 / v720;
          p200 = v792;
          break;
        }
        let v793 = v782 & 8388607u;
        let v794 = v793 | 8388608u;
        let v795 = v783 & 8388607u;
        let v796 = v795 | 8388608u;
        p186 = 0u;
        p187 = v794;
        p188 = 0u;
        loop {
          let v797 = (p188 < 27u);
          if !(v797) {
            break;
          }
          let v798 = p186 << 1u;
          let v799 = (p187 >= v796);
          if v799 {
            let v800 = v798 | 1u;
            let v801 = p187 - v796;
            p198 = v800;
            p199 = v801;
          } else {
            p198 = v798;
            p199 = p187;
          }
          let v802 = p199 << 1u;
          continuing {
            let v803 = p188 + 1u;
            p186 = p198;
            p187 = v802;
            p188 = v803;
          }
        }
        let v804 = i32(v785);
        let v805 = i32(v787);
        let v806 = v804 - v805;
        let v807 = v806 + 127i;
        let v808 = (p186 >= 67108864u);
        if v808 {
          p189 = v807;
          p190 = 3u;
        } else {
          let v809 = v807 - 1i;
          p189 = v809;
          p190 = 2u;
        }
        let v810 = p190 & 31u;
        let v811 = p186 >> v810;
        let v812 = 1u << v810;
        let v813 = v812 - 1u;
        let v814 = p186 & v813;
        let v815 = p190 - 1u;
        let v816 = v815 & 31u;
        let v817 = 1u << v816;
        let v818 = (v814 > v817);
        if v818 {
          p193 = v818;
        } else {
          let v819 = (v814 == v817);
          if v819 {
            let v820 = (p187 != 0u);
            if v820 {
              p191 = v820;
            } else {
              let v821 = v811 & 1u;
              let v822 = (v821 != 0u);
              p191 = v822;
            }
            p192 = p191;
          } else {
            p192 = v819;
          }
          p193 = p192;
        }
        if p193 {
          let v823 = v811 + 1u;
          p194 = v823;
        } else {
          p194 = v811;
        }
        let v824 = (p194 == 16777216u);
        if v824 {
          let v825 = p189 + 1i;
          p195 = v825;
          p196 = 8388608u;
        } else {
          p195 = p189;
          p196 = p194;
        }
        let v826 = (p195 <= 0i);
        if v826 {
          p197 = v826;
        } else {
          let v827 = (p195 >= 255i);
          p197 = v827;
        }
        if p197 {
          let v828 = v781 / v720;
          p200 = v828;
          break;
        }
        let v829 = v782 ^ v783;
        let v830 = v829 & 2147483648u;
        let v831 = u32(p195);
        let v832 = v831 << 23u;
        let v833 = v830 | v832;
        let v834 = p196 & 8388607u;
        let v835 = v833 | v834;
        let v836 = bitcast<f32>(v835);
        p200 = v836;
        break;
      }
      let v837 = p200 - 0.5f;
      p219 = v837;
      break;
    }
    let v838 = (v364 == 2u);
    if v838 {
      let v839 = (v355 <= 1u);
      if v839 {
        p219 = 0.0f;
        break;
      }
      let v840 = f32(v719);
      let v841 = v840 - 1.0f;
      let v842 = v721 * v841;
      let v843 = f32(v355);
      let v844 = v843 - 1.0f;
      loop {
        let v845 = bitcast<u32>(v842);
        let v846 = bitcast<u32>(v844);
        let v847 = v845 >> 23u;
        let v848 = v847 & 255u;
        let v849 = v846 >> 23u;
        let v850 = v849 & 255u;
        let v851 = (v848 == 0u);
        if v851 {
          p165 = v851;
        } else {
          let v852 = (v848 == 255u);
          p165 = v852;
        }
        if p165 {
          p166 = p165;
        } else {
          let v853 = (v850 == 0u);
          p166 = v853;
        }
        if p166 {
          p167 = p166;
        } else {
          let v854 = (v850 == 255u);
          p167 = v854;
        }
        if p167 {
          let v855 = v842 / v844;
          p182 = v855;
          break;
        }
        let v856 = v845 & 8388607u;
        let v857 = v856 | 8388608u;
        let v858 = v846 & 8388607u;
        let v859 = v858 | 8388608u;
        p168 = 0u;
        p169 = v857;
        p170 = 0u;
        loop {
          let v860 = (p170 < 27u);
          if !(v860) {
            break;
          }
          let v861 = p168 << 1u;
          let v862 = (p169 >= v859);
          if v862 {
            let v863 = v861 | 1u;
            let v864 = p169 - v859;
            p180 = v863;
            p181 = v864;
          } else {
            p180 = v861;
            p181 = p169;
          }
          let v865 = p181 << 1u;
          continuing {
            let v866 = p170 + 1u;
            p168 = p180;
            p169 = v865;
            p170 = v866;
          }
        }
        let v867 = i32(v848);
        let v868 = i32(v850);
        let v869 = v867 - v868;
        let v870 = v869 + 127i;
        let v871 = (p168 >= 67108864u);
        if v871 {
          p171 = v870;
          p172 = 3u;
        } else {
          let v872 = v870 - 1i;
          p171 = v872;
          p172 = 2u;
        }
        let v873 = p172 & 31u;
        let v874 = p168 >> v873;
        let v875 = 1u << v873;
        let v876 = v875 - 1u;
        let v877 = p168 & v876;
        let v878 = p172 - 1u;
        let v879 = v878 & 31u;
        let v880 = 1u << v879;
        let v881 = (v877 > v880);
        if v881 {
          p175 = v881;
        } else {
          let v882 = (v877 == v880);
          if v882 {
            let v883 = (p169 != 0u);
            if v883 {
              p173 = v883;
            } else {
              let v884 = v874 & 1u;
              let v885 = (v884 != 0u);
              p173 = v885;
            }
            p174 = p173;
          } else {
            p174 = v882;
          }
          p175 = p174;
        }
        if p175 {
          let v886 = v874 + 1u;
          p176 = v886;
        } else {
          p176 = v874;
        }
        let v887 = (p176 == 16777216u);
        if v887 {
          let v888 = p171 + 1i;
          p177 = v888;
          p178 = 8388608u;
        } else {
          p177 = p171;
          p178 = p176;
        }
        let v889 = (p177 <= 0i);
        if v889 {
          p179 = v889;
        } else {
          let v890 = (p177 >= 255i);
          p179 = v890;
        }
        if p179 {
          let v891 = v842 / v844;
          p182 = v891;
          break;
        }
        let v892 = v845 ^ v846;
        let v893 = v892 & 2147483648u;
        let v894 = u32(p177);
        let v895 = v894 << 23u;
        let v896 = v893 | v895;
        let v897 = p178 & 8388607u;
        let v898 = v896 | v897;
        let v899 = bitcast<f32>(v898);
        p182 = v899;
        break;
      }
      p219 = p182;
      break;
    }
    let v900 = (v364 == 3u);
    if v900 {
      loop {
        let v901 = bitcast<u32>(v721);
        let v902 = bitcast<u32>(v720);
        let v903 = v901 >> 23u;
        let v904 = v903 & 255u;
        let v905 = v902 >> 23u;
        let v906 = v905 & 255u;
        let v907 = (v904 == 0u);
        if v907 {
          p147 = v907;
        } else {
          let v908 = (v904 == 255u);
          p147 = v908;
        }
        if p147 {
          p148 = p147;
        } else {
          let v909 = (v906 == 0u);
          p148 = v909;
        }
        if p148 {
          p149 = p148;
        } else {
          let v910 = (v906 == 255u);
          p149 = v910;
        }
        if p149 {
          let v911 = v721 / v720;
          p164 = v911;
          break;
        }
        let v912 = v901 & 8388607u;
        let v913 = v912 | 8388608u;
        let v914 = v902 & 8388607u;
        let v915 = v914 | 8388608u;
        p150 = 0u;
        p151 = v913;
        p152 = 0u;
        loop {
          let v916 = (p152 < 27u);
          if !(v916) {
            break;
          }
          let v917 = p150 << 1u;
          let v918 = (p151 >= v915);
          if v918 {
            let v919 = v917 | 1u;
            let v920 = p151 - v915;
            p162 = v919;
            p163 = v920;
          } else {
            p162 = v917;
            p163 = p151;
          }
          let v921 = p163 << 1u;
          continuing {
            let v922 = p152 + 1u;
            p150 = p162;
            p151 = v921;
            p152 = v922;
          }
        }
        let v923 = i32(v904);
        let v924 = i32(v906);
        let v925 = v923 - v924;
        let v926 = v925 + 127i;
        let v927 = (p150 >= 67108864u);
        if v927 {
          p153 = v926;
          p154 = 3u;
        } else {
          let v928 = v926 - 1i;
          p153 = v928;
          p154 = 2u;
        }
        let v929 = p154 & 31u;
        let v930 = p150 >> v929;
        let v931 = 1u << v929;
        let v932 = v931 - 1u;
        let v933 = p150 & v932;
        let v934 = p154 - 1u;
        let v935 = v934 & 31u;
        let v936 = 1u << v935;
        let v937 = (v933 > v936);
        if v937 {
          p157 = v937;
        } else {
          let v938 = (v933 == v936);
          if v938 {
            let v939 = (p151 != 0u);
            if v939 {
              p155 = v939;
            } else {
              let v940 = v930 & 1u;
              let v941 = (v940 != 0u);
              p155 = v941;
            }
            p156 = p155;
          } else {
            p156 = v938;
          }
          p157 = p156;
        }
        if p157 {
          let v942 = v930 + 1u;
          p158 = v942;
        } else {
          p158 = v930;
        }
        let v943 = (p158 == 16777216u);
        if v943 {
          let v944 = p153 + 1i;
          p159 = v944;
          p160 = 8388608u;
        } else {
          p159 = p153;
          p160 = p158;
        }
        let v945 = (p159 <= 0i);
        if v945 {
          p161 = v945;
        } else {
          let v946 = (p159 >= 255i);
          p161 = v946;
        }
        if p161 {
          let v947 = v721 / v720;
          p164 = v947;
          break;
        }
        let v948 = v901 ^ v902;
        let v949 = v948 & 2147483648u;
        let v950 = u32(p159);
        let v951 = v950 << 23u;
        let v952 = v949 | v951;
        let v953 = p160 & 8388607u;
        let v954 = v952 | v953;
        let v955 = bitcast<f32>(v954);
        p164 = v955;
        break;
      }
      p219 = p164;
      break;
    }
    let v956 = f32(v719);
    let v957 = v720 * v956;
    let v958 = f32(v355);
    loop {
      let v959 = bitcast<u32>(v958);
      let v960 = bitcast<u32>(v957);
      let v961 = v959 >> 23u;
      let v962 = v961 & 255u;
      let v963 = v960 >> 23u;
      let v964 = v963 & 255u;
      let v965 = (v962 == 0u);
      if v965 {
        p111 = v965;
      } else {
        let v966 = (v962 == 255u);
        p111 = v966;
      }
      if p111 {
        p112 = p111;
      } else {
        let v967 = (v964 == 0u);
        p112 = v967;
      }
      if p112 {
        p113 = p112;
      } else {
        let v968 = (v964 == 255u);
        p113 = v968;
      }
      if p113 {
        let v969 = v958 / v957;
        p128 = v969;
        break;
      }
      let v970 = v959 & 8388607u;
      let v971 = v970 | 8388608u;
      let v972 = v960 & 8388607u;
      let v973 = v972 | 8388608u;
      p114 = 0u;
      p115 = v971;
      p116 = 0u;
      loop {
        let v974 = (p116 < 27u);
        if !(v974) {
          break;
        }
        let v975 = p114 << 1u;
        let v976 = (p115 >= v973);
        if v976 {
          let v977 = v975 | 1u;
          let v978 = p115 - v973;
          p126 = v977;
          p127 = v978;
        } else {
          p126 = v975;
          p127 = p115;
        }
        let v979 = p127 << 1u;
        continuing {
          let v980 = p116 + 1u;
          p114 = p126;
          p115 = v979;
          p116 = v980;
        }
      }
      let v981 = i32(v962);
      let v982 = i32(v964);
      let v983 = v981 - v982;
      let v984 = v983 + 127i;
      let v985 = (p114 >= 67108864u);
      if v985 {
        p117 = v984;
        p118 = 3u;
      } else {
        let v986 = v984 - 1i;
        p117 = v986;
        p118 = 2u;
      }
      let v987 = p118 & 31u;
      let v988 = p114 >> v987;
      let v989 = 1u << v987;
      let v990 = v989 - 1u;
      let v991 = p114 & v990;
      let v992 = p118 - 1u;
      let v993 = v992 & 31u;
      let v994 = 1u << v993;
      let v995 = (v991 > v994);
      if v995 {
        p121 = v995;
      } else {
        let v996 = (v991 == v994);
        if v996 {
          let v997 = (p115 != 0u);
          if v997 {
            p119 = v997;
          } else {
            let v998 = v988 & 1u;
            let v999 = (v998 != 0u);
            p119 = v999;
          }
          p120 = p119;
        } else {
          p120 = v996;
        }
        p121 = p120;
      }
      if p121 {
        let v1000 = v988 + 1u;
        p122 = v1000;
      } else {
        p122 = v988;
      }
      let v1001 = (p122 == 16777216u);
      if v1001 {
        let v1002 = p117 + 1i;
        p123 = v1002;
        p124 = 8388608u;
      } else {
        p123 = p117;
        p124 = p122;
      }
      let v1003 = (p123 <= 0i);
      if v1003 {
        p125 = v1003;
      } else {
        let v1004 = (p123 >= 255i);
        p125 = v1004;
      }
      if p125 {
        let v1005 = v958 / v957;
        p128 = v1005;
        break;
      }
      let v1006 = v959 ^ v960;
      let v1007 = v1006 & 2147483648u;
      let v1008 = u32(p123);
      let v1009 = v1008 << 23u;
      let v1010 = v1007 | v1009;
      let v1011 = p124 & 8388607u;
      let v1012 = v1010 | v1011;
      let v1013 = bitcast<f32>(v1012);
      p128 = v1013;
      break;
    }
    let v1014 = v956 / 2.0f;
    let v1015 = 1.0f - p128;
    let v1016 = v1014 * v1015;
    let v1017 = v721 + 0.5f;
    loop {
      let v1018 = bitcast<u32>(v1017);
      let v1019 = bitcast<u32>(v720);
      let v1020 = v1018 >> 23u;
      let v1021 = v1020 & 255u;
      let v1022 = v1019 >> 23u;
      let v1023 = v1022 & 255u;
      let v1024 = (v1021 == 0u);
      if v1024 {
        p129 = v1024;
      } else {
        let v1025 = (v1021 == 255u);
        p129 = v1025;
      }
      if p129 {
        p130 = p129;
      } else {
        let v1026 = (v1023 == 0u);
        p130 = v1026;
      }
      if p130 {
        p131 = p130;
      } else {
        let v1027 = (v1023 == 255u);
        p131 = v1027;
      }
      if p131 {
        let v1028 = v1017 / v720;
        p146 = v1028;
        break;
      }
      let v1029 = v1018 & 8388607u;
      let v1030 = v1029 | 8388608u;
      let v1031 = v1019 & 8388607u;
      let v1032 = v1031 | 8388608u;
      p132 = 0u;
      p133 = v1030;
      p134 = 0u;
      loop {
        let v1033 = (p134 < 27u);
        if !(v1033) {
          break;
        }
        let v1034 = p132 << 1u;
        let v1035 = (p133 >= v1032);
        if v1035 {
          let v1036 = v1034 | 1u;
          let v1037 = p133 - v1032;
          p144 = v1036;
          p145 = v1037;
        } else {
          p144 = v1034;
          p145 = p133;
        }
        let v1038 = p145 << 1u;
        continuing {
          let v1039 = p134 + 1u;
          p132 = p144;
          p133 = v1038;
          p134 = v1039;
        }
      }
      let v1040 = i32(v1021);
      let v1041 = i32(v1023);
      let v1042 = v1040 - v1041;
      let v1043 = v1042 + 127i;
      let v1044 = (p132 >= 67108864u);
      if v1044 {
        p135 = v1043;
        p136 = 3u;
      } else {
        let v1045 = v1043 - 1i;
        p135 = v1045;
        p136 = 2u;
      }
      let v1046 = p136 & 31u;
      let v1047 = p132 >> v1046;
      let v1048 = 1u << v1046;
      let v1049 = v1048 - 1u;
      let v1050 = p132 & v1049;
      let v1051 = p136 - 1u;
      let v1052 = v1051 & 31u;
      let v1053 = 1u << v1052;
      let v1054 = (v1050 > v1053);
      if v1054 {
        p139 = v1054;
      } else {
        let v1055 = (v1050 == v1053);
        if v1055 {
          let v1056 = (p133 != 0u);
          if v1056 {
            p137 = v1056;
          } else {
            let v1057 = v1047 & 1u;
            let v1058 = (v1057 != 0u);
            p137 = v1058;
          }
          p138 = p137;
        } else {
          p138 = v1055;
        }
        p139 = p138;
      }
      if p139 {
        let v1059 = v1047 + 1u;
        p140 = v1059;
      } else {
        p140 = v1047;
      }
      let v1060 = (p140 == 16777216u);
      if v1060 {
        let v1061 = p135 + 1i;
        p141 = v1061;
        p142 = 8388608u;
      } else {
        p141 = p135;
        p142 = p140;
      }
      let v1062 = (p141 <= 0i);
      if v1062 {
        p143 = v1062;
      } else {
        let v1063 = (p141 >= 255i);
        p143 = v1063;
      }
      if p143 {
        let v1064 = v1017 / v720;
        p146 = v1064;
        break;
      }
      let v1065 = v1018 ^ v1019;
      let v1066 = v1065 & 2147483648u;
      let v1067 = u32(p141);
      let v1068 = v1067 << 23u;
      let v1069 = v1066 | v1068;
      let v1070 = p142 & 8388607u;
      let v1071 = v1069 | v1070;
      let v1072 = bitcast<f32>(v1071);
      p146 = v1072;
      break;
    }
    let v1073 = p146 - 0.5f;
    let v1074 = v1016 + v1073;
    p219 = v1074;
    break;
  }
  let v1075 = rp[0][2];
  let v1076 = (v1075 == 0u);
  if v1076 {
    loop {
      let v1077 = floor(p110);
      v1078 = rp[2][1];
      v1079 = (v1078 == 0u);
      if v1079 {
        let v1080 = v1077 + 0.5f;
        let v1081 = (p110 == v1080);
        if v1081 {
          p344 = v1077;
        } else {
          let v1082 = p110 + 0.5f;
          let v1083 = floor(v1082);
          p344 = v1083;
        }
        p345 = p344;
      } else {
        let v1084 = (v1078 == 1u);
        if v1084 {
          let v1085 = p110 + 0.5f;
          let v1086 = floor(v1085);
          p343 = v1086;
        } else {
          let v1087 = (v1078 == 2u);
          if v1087 {
            p342 = v1077;
          } else {
            let v1088 = ceil(p110);
            p342 = v1088;
          }
          p343 = p342;
        }
        p345 = p343;
      }
      let v1089 = (p345 >= 0.0f);
      let v1090 = !v1089;
      if v1090 {
        p346 = 0u;
        break;
      }
      let v1091 = v361 - 1u;
      let v1092 = f32(v1091);
      let v1093 = (p345 > v1092);
      if v1093 {
        p346 = v1091;
        break;
      }
      let v1094 = u32(p345);
      p346 = v1094;
      break;
    }
    loop {
      let v1095 = floor(p219);
      if v1079 {
        let v1096 = v1095 + 0.5f;
        let v1097 = (p219 == v1096);
        if v1097 {
          p349 = v1095;
        } else {
          let v1098 = p219 + 0.5f;
          let v1099 = floor(v1098);
          p349 = v1099;
        }
        p350 = p349;
      } else {
        let v1100 = (v1078 == 1u);
        if v1100 {
          let v1101 = p219 + 0.5f;
          let v1102 = floor(v1101);
          p348 = v1102;
        } else {
          let v1103 = (v1078 == 2u);
          if v1103 {
            p347 = v1095;
          } else {
            let v1104 = ceil(p219);
            p347 = v1104;
          }
          p348 = p347;
        }
        p350 = p348;
      }
      let v1105 = (p350 >= 0.0f);
      let v1106 = !v1105;
      if v1106 {
        p351 = 0u;
        break;
      }
      let v1107 = v719 - 1u;
      let v1108 = f32(v1107);
      let v1109 = (p350 > v1108);
      if v1109 {
        p351 = v1107;
        break;
      }
      let v1110 = u32(p350);
      p351 = v1110;
      break;
    }
    let v1111 = rp[0][1];
    loop {
      let v1112 = (v1111 == 1u);
      if v1112 {
        p352 = v1112;
      } else {
        let v1113 = (v1111 == 2u);
        p352 = v1113;
      }
      if p352 {
        p354 = 2u;
        break;
      }
      let v1114 = (v1111 == 6u);
      if v1114 {
        p353 = v1114;
      } else {
        let v1115 = (v1111 == 7u);
        p353 = v1115;
      }
      if p353 {
        p354 = 1u;
        break;
      }
      let v1116 = (v1111 == 5u);
      if v1116 {
        p354 = 8u;
        break;
      }
      p354 = 4u;
      break;
    }
    let v1117 = rp[3][0];
    let v1118 = v360 * v361;
    let v1119 = v1118 + p346;
    let v1120 = v1119 * v719;
    let v1121 = v1117 + v1120;
    let v1122 = v1121 + p351;
    loop {
      let v1123 = (p354 == 4u);
      if v1123 {
        let v1124 = v1122 * 4u;
        let v1125 = v1124 >> 2u;
        let v1126 = RX[(v1125 * 4u) >> 2u];
        p355 = v1126;
        break;
      }
      let v1127 = (p354 == 2u);
      if v1127 {
        let v1128 = v1122 >> 1u;
        let v1129 = v1128 * 4u;
        let v1130 = v1129 >> 2u;
        let v1131 = RX[(v1130 * 4u) >> 2u];
        let v1132 = v1122 & 1u;
        let v1133 = v1132 * 16u;
        let v1134 = v1133 & 31u;
        let v1135 = v1131 >> v1134;
        let v1136 = v1135 & 65535u;
        p355 = v1136;
        break;
      }
      let v1137 = v1122 >> 2u;
      let v1138 = v1137 * 4u;
      let v1139 = v1138 >> 2u;
      let v1140 = RX[(v1139 * 4u) >> 2u];
      let v1141 = v1122 & 3u;
      let v1142 = v1141 * 8u;
      let v1143 = v1142 & 31u;
      let v1144 = v1140 >> v1143;
      let v1145 = v1144 & 255u;
      p355 = v1145;
      break;
    }
    return p355;
  }
  let v1146 = max(p110, 0.0f);
  let v1147 = v361 - 1u;
  let v1148 = f32(v1147);
  let v1149 = min(v1146, v1148);
  let v1150 = bitcast<u32>(p110);
  let v1151 = v1150 & 2139095040u;
  let v1152 = (v1151 == 2139095040u);
  if v1152 {
    let v1153 = v1150 & 8388607u;
    let v1154 = (v1153 != 0u);
    p220 = v1154;
  } else {
    p220 = v1152;
  }
  if p220 {
    p221 = 0.0f;
  } else {
    p221 = v1149;
  }
  let v1155 = floor(p221);
  let v1156 = u32(v1155);
  let v1157 = v1156 + 1u;
  let v1158 = min(v1157, v1147);
  let v1159 = p221 - v1155;
  let v1160 = max(p219, 0.0f);
  let v1161 = v719 - 1u;
  let v1162 = f32(v1161);
  let v1163 = min(v1160, v1162);
  let v1164 = bitcast<u32>(p219);
  let v1165 = v1164 & 2139095040u;
  let v1166 = (v1165 == 2139095040u);
  if v1166 {
    let v1167 = v1164 & 8388607u;
    let v1168 = (v1167 != 0u);
    p222 = v1168;
  } else {
    p222 = v1166;
  }
  if p222 {
    p223 = 0.0f;
  } else {
    p223 = v1163;
  }
  let v1169 = floor(p223);
  let v1170 = u32(v1169);
  let v1171 = v1170 + 1u;
  let v1172 = min(v1171, v1161);
  let v1173 = p223 - v1169;
  let v1174 = (v1159 == 0.0f);
  if v1174 {
    let v1175 = rp[0][1];
    let v1176 = rp[3][0];
    let v1177 = v360 * v361;
    let v1178 = v1177 + v1156;
    let v1179 = v1178 * v719;
    let v1180 = v1176 + v1179;
    let v1181 = v1180 + v1170;
    loop {
      v1182 = (v1175 == 1u);
      if v1182 {
        p307 = v1182;
      } else {
        let v1183 = (v1175 == 2u);
        p307 = v1183;
      }
      if p307 {
        p309 = 2u;
        break;
      }
      let v1184 = (v1175 == 6u);
      if v1184 {
        p308 = v1184;
      } else {
        let v1185 = (v1175 == 7u);
        p308 = v1185;
      }
      if p308 {
        p309 = 1u;
        break;
      }
      let v1186 = (v1175 == 5u);
      if v1186 {
        p309 = 8u;
        break;
      }
      p309 = 4u;
      break;
    }
    loop {
      let v1187 = (p309 == 4u);
      if v1187 {
        let v1188 = v1181 * 4u;
        let v1189 = v1188 >> 2u;
        let v1190 = RX[(v1189 * 4u) >> 2u];
        p310 = v1190;
        break;
      }
      let v1191 = (p309 == 2u);
      if v1191 {
        let v1192 = v1181 >> 1u;
        let v1193 = v1192 * 4u;
        let v1194 = v1193 >> 2u;
        let v1195 = RX[(v1194 * 4u) >> 2u];
        let v1196 = v1181 & 1u;
        let v1197 = v1196 * 16u;
        let v1198 = v1197 & 31u;
        let v1199 = v1195 >> v1198;
        let v1200 = v1199 & 65535u;
        p310 = v1200;
        break;
      }
      let v1201 = v1181 >> 2u;
      let v1202 = v1201 * 4u;
      let v1203 = v1202 >> 2u;
      let v1204 = RX[(v1203 * 4u) >> 2u];
      let v1205 = v1181 & 3u;
      let v1206 = v1205 * 8u;
      let v1207 = v1206 & 31u;
      let v1208 = v1204 >> v1207;
      let v1209 = v1208 & 255u;
      p310 = v1209;
      break;
    }
    loop {
      if v1182 {
        loop {
          let v1210 = p310 & 32768u;
          let v1211 = v1210 << 16u;
          let v1212 = p310 >> 10u;
          let v1213 = v1212 & 31u;
          let v1214 = p310 & 1023u;
          let v1215 = (v1213 == 31u);
          if v1215 {
            let v1216 = v1211 | 2139095040u;
            let v1217 = v1214 << 13u;
            let v1218 = v1216 | v1217;
            let v1219 = bitcast<f32>(v1218);
            p311 = v1219;
            break;
          }
          let v1220 = (v1213 == 0u);
          if v1220 {
            let v1221 = (v1214 == 0u);
            if v1221 {
              let v1222 = bitcast<f32>(v1211);
              p311 = v1222;
              break;
            }
            let v1223 = f32(v1214);
            let v1224 = v1223 * 5.9604645E-8f;
            let v1225 = bitcast<u32>(v1224);
            let v1226 = v1225 | v1211;
            let v1227 = bitcast<f32>(v1226);
            p311 = v1227;
            break;
          }
          let v1228 = v1213 + 112u;
          let v1229 = v1228 << 23u;
          let v1230 = v1211 | v1229;
          let v1231 = v1214 << 13u;
          let v1232 = v1230 | v1231;
          let v1233 = bitcast<f32>(v1232);
          p311 = v1233;
          break;
        }
        p312 = p311;
        break;
      }
      let v1234 = (v1175 == 2u);
      if v1234 {
        let v1235 = p310 << 16u;
        let v1236 = bitcast<f32>(v1235);
        p312 = v1236;
        break;
      }
      let v1237 = bitcast<f32>(p310);
      p312 = v1237;
      break;
    }
    let v1238 = v1180 + v1172;
    loop {
      if v1182 {
        p313 = v1182;
      } else {
        let v1239 = (v1175 == 2u);
        p313 = v1239;
      }
      if p313 {
        p315 = 2u;
        break;
      }
      let v1240 = (v1175 == 6u);
      if v1240 {
        p314 = v1240;
      } else {
        let v1241 = (v1175 == 7u);
        p314 = v1241;
      }
      if p314 {
        p315 = 1u;
        break;
      }
      let v1242 = (v1175 == 5u);
      if v1242 {
        p315 = 8u;
        break;
      }
      p315 = 4u;
      break;
    }
    loop {
      let v1243 = (p315 == 4u);
      if v1243 {
        let v1244 = v1238 * 4u;
        let v1245 = v1244 >> 2u;
        let v1246 = RX[(v1245 * 4u) >> 2u];
        p316 = v1246;
        break;
      }
      let v1247 = (p315 == 2u);
      if v1247 {
        let v1248 = v1238 >> 1u;
        let v1249 = v1248 * 4u;
        let v1250 = v1249 >> 2u;
        let v1251 = RX[(v1250 * 4u) >> 2u];
        let v1252 = v1238 & 1u;
        let v1253 = v1252 * 16u;
        let v1254 = v1253 & 31u;
        let v1255 = v1251 >> v1254;
        let v1256 = v1255 & 65535u;
        p316 = v1256;
        break;
      }
      let v1257 = v1238 >> 2u;
      let v1258 = v1257 * 4u;
      let v1259 = v1258 >> 2u;
      let v1260 = RX[(v1259 * 4u) >> 2u];
      let v1261 = v1238 & 3u;
      let v1262 = v1261 * 8u;
      let v1263 = v1262 & 31u;
      let v1264 = v1260 >> v1263;
      let v1265 = v1264 & 255u;
      p316 = v1265;
      break;
    }
    loop {
      if v1182 {
        loop {
          let v1266 = p316 & 32768u;
          let v1267 = v1266 << 16u;
          let v1268 = p316 >> 10u;
          let v1269 = v1268 & 31u;
          let v1270 = p316 & 1023u;
          let v1271 = (v1269 == 31u);
          if v1271 {
            let v1272 = v1267 | 2139095040u;
            let v1273 = v1270 << 13u;
            let v1274 = v1272 | v1273;
            let v1275 = bitcast<f32>(v1274);
            p317 = v1275;
            break;
          }
          let v1276 = (v1269 == 0u);
          if v1276 {
            let v1277 = (v1270 == 0u);
            if v1277 {
              let v1278 = bitcast<f32>(v1267);
              p317 = v1278;
              break;
            }
            let v1279 = f32(v1270);
            let v1280 = v1279 * 5.9604645E-8f;
            let v1281 = bitcast<u32>(v1280);
            let v1282 = v1281 | v1267;
            let v1283 = bitcast<f32>(v1282);
            p317 = v1283;
            break;
          }
          let v1284 = v1269 + 112u;
          let v1285 = v1284 << 23u;
          let v1286 = v1267 | v1285;
          let v1287 = v1270 << 13u;
          let v1288 = v1286 | v1287;
          let v1289 = bitcast<f32>(v1288);
          p317 = v1289;
          break;
        }
        p318 = p317;
        break;
      }
      let v1290 = (v1175 == 2u);
      if v1290 {
        let v1291 = p316 << 16u;
        let v1292 = bitcast<f32>(v1291);
        p318 = v1292;
        break;
      }
      let v1293 = bitcast<f32>(p316);
      p318 = v1293;
      break;
    }
    let v1294 = 1.0f - v1173;
    let v1295 = (v1294 != 0.0f);
    if v1295 {
      loop {
        let v1296 = bitcast<u32>(p312);
        let v1297 = v1296 & 2139095040u;
        let v1298 = (v1297 == 2139095040u);
        if v1298 {
          p319 = p312;
          break;
        }
        let v1299 = p312 * v1294;
        p319 = v1299;
        break;
      }
      p320 = p319;
    } else {
      p320 = 0.0f;
    }
    let v1300 = (v1173 != 0.0f);
    if v1300 {
      loop {
        let v1301 = bitcast<u32>(p318);
        let v1302 = v1301 & 2139095040u;
        let v1303 = (v1302 == 2139095040u);
        if v1303 {
          p321 = p318;
          break;
        }
        let v1304 = p318 * v1173;
        p321 = v1304;
        break;
      }
      p322 = p321;
    } else {
      p322 = 0.0f;
    }
    loop {
      let v1305 = bitcast<u32>(p320);
      let v1306 = bitcast<u32>(p322);
      let v1307 = v1305 & 2139095040u;
      let v1308 = (v1307 == 2139095040u);
      let v1309 = v1306 & 2139095040u;
      let v1310 = (v1309 == 2139095040u);
      if v1308 {
        p323 = v1308;
      } else {
        p323 = v1310;
      }
      if p323 {
        if v1308 {
          let v1311 = v1305 & 8388607u;
          let v1312 = (v1311 != 0u);
          p324 = v1312;
        } else {
          p324 = v1308;
        }
        if p324 {
          p326 = p324;
        } else {
          if v1310 {
            let v1313 = v1306 & 8388607u;
            let v1314 = (v1313 != 0u);
            p325 = v1314;
          } else {
            p325 = v1310;
          }
          p326 = p325;
        }
        if p326 {
          p330 = bitcast<f32>(const_bits_7fc00000);
          break;
        }
        if v1308 {
          p327 = v1310;
        } else {
          p327 = v1308;
        }
        if p327 {
          let v1315 = (v1305 == v1306);
          if v1315 {
            p329 = p320;
          } else {
            p329 = bitcast<f32>(const_bits_7fc00000);
          }
          p330 = p329;
          break;
        }
        if v1308 {
          p328 = p320;
        } else {
          p328 = p322;
        }
        p330 = p328;
        break;
      }
      let v1316 = p320 + p322;
      p330 = v1316;
      break;
    }
    p331 = p330;
  } else {
    let v1317 = (v1159 == 1.0f);
    if v1317 {
      let v1318 = rp[0][1];
      let v1319 = rp[3][0];
      let v1320 = v360 * v361;
      let v1321 = v1320 + v1158;
      let v1322 = v1321 * v719;
      let v1323 = v1319 + v1322;
      let v1324 = v1323 + v1170;
      loop {
        v1325 = (v1318 == 1u);
        if v1325 {
          p282 = v1325;
        } else {
          let v1326 = (v1318 == 2u);
          p282 = v1326;
        }
        if p282 {
          p284 = 2u;
          break;
        }
        let v1327 = (v1318 == 6u);
        if v1327 {
          p283 = v1327;
        } else {
          let v1328 = (v1318 == 7u);
          p283 = v1328;
        }
        if p283 {
          p284 = 1u;
          break;
        }
        let v1329 = (v1318 == 5u);
        if v1329 {
          p284 = 8u;
          break;
        }
        p284 = 4u;
        break;
      }
      loop {
        let v1330 = (p284 == 4u);
        if v1330 {
          let v1331 = v1324 * 4u;
          let v1332 = v1331 >> 2u;
          let v1333 = RX[(v1332 * 4u) >> 2u];
          p285 = v1333;
          break;
        }
        let v1334 = (p284 == 2u);
        if v1334 {
          let v1335 = v1324 >> 1u;
          let v1336 = v1335 * 4u;
          let v1337 = v1336 >> 2u;
          let v1338 = RX[(v1337 * 4u) >> 2u];
          let v1339 = v1324 & 1u;
          let v1340 = v1339 * 16u;
          let v1341 = v1340 & 31u;
          let v1342 = v1338 >> v1341;
          let v1343 = v1342 & 65535u;
          p285 = v1343;
          break;
        }
        let v1344 = v1324 >> 2u;
        let v1345 = v1344 * 4u;
        let v1346 = v1345 >> 2u;
        let v1347 = RX[(v1346 * 4u) >> 2u];
        let v1348 = v1324 & 3u;
        let v1349 = v1348 * 8u;
        let v1350 = v1349 & 31u;
        let v1351 = v1347 >> v1350;
        let v1352 = v1351 & 255u;
        p285 = v1352;
        break;
      }
      loop {
        if v1325 {
          loop {
            let v1353 = p285 & 32768u;
            let v1354 = v1353 << 16u;
            let v1355 = p285 >> 10u;
            let v1356 = v1355 & 31u;
            let v1357 = p285 & 1023u;
            let v1358 = (v1356 == 31u);
            if v1358 {
              let v1359 = v1354 | 2139095040u;
              let v1360 = v1357 << 13u;
              let v1361 = v1359 | v1360;
              let v1362 = bitcast<f32>(v1361);
              p286 = v1362;
              break;
            }
            let v1363 = (v1356 == 0u);
            if v1363 {
              let v1364 = (v1357 == 0u);
              if v1364 {
                let v1365 = bitcast<f32>(v1354);
                p286 = v1365;
                break;
              }
              let v1366 = f32(v1357);
              let v1367 = v1366 * 5.9604645E-8f;
              let v1368 = bitcast<u32>(v1367);
              let v1369 = v1368 | v1354;
              let v1370 = bitcast<f32>(v1369);
              p286 = v1370;
              break;
            }
            let v1371 = v1356 + 112u;
            let v1372 = v1371 << 23u;
            let v1373 = v1354 | v1372;
            let v1374 = v1357 << 13u;
            let v1375 = v1373 | v1374;
            let v1376 = bitcast<f32>(v1375);
            p286 = v1376;
            break;
          }
          p287 = p286;
          break;
        }
        let v1377 = (v1318 == 2u);
        if v1377 {
          let v1378 = p285 << 16u;
          let v1379 = bitcast<f32>(v1378);
          p287 = v1379;
          break;
        }
        let v1380 = bitcast<f32>(p285);
        p287 = v1380;
        break;
      }
      let v1381 = v1323 + v1172;
      loop {
        if v1325 {
          p288 = v1325;
        } else {
          let v1382 = (v1318 == 2u);
          p288 = v1382;
        }
        if p288 {
          p290 = 2u;
          break;
        }
        let v1383 = (v1318 == 6u);
        if v1383 {
          p289 = v1383;
        } else {
          let v1384 = (v1318 == 7u);
          p289 = v1384;
        }
        if p289 {
          p290 = 1u;
          break;
        }
        let v1385 = (v1318 == 5u);
        if v1385 {
          p290 = 8u;
          break;
        }
        p290 = 4u;
        break;
      }
      loop {
        let v1386 = (p290 == 4u);
        if v1386 {
          let v1387 = v1381 * 4u;
          let v1388 = v1387 >> 2u;
          let v1389 = RX[(v1388 * 4u) >> 2u];
          p291 = v1389;
          break;
        }
        let v1390 = (p290 == 2u);
        if v1390 {
          let v1391 = v1381 >> 1u;
          let v1392 = v1391 * 4u;
          let v1393 = v1392 >> 2u;
          let v1394 = RX[(v1393 * 4u) >> 2u];
          let v1395 = v1381 & 1u;
          let v1396 = v1395 * 16u;
          let v1397 = v1396 & 31u;
          let v1398 = v1394 >> v1397;
          let v1399 = v1398 & 65535u;
          p291 = v1399;
          break;
        }
        let v1400 = v1381 >> 2u;
        let v1401 = v1400 * 4u;
        let v1402 = v1401 >> 2u;
        let v1403 = RX[(v1402 * 4u) >> 2u];
        let v1404 = v1381 & 3u;
        let v1405 = v1404 * 8u;
        let v1406 = v1405 & 31u;
        let v1407 = v1403 >> v1406;
        let v1408 = v1407 & 255u;
        p291 = v1408;
        break;
      }
      loop {
        if v1325 {
          loop {
            let v1409 = p291 & 32768u;
            let v1410 = v1409 << 16u;
            let v1411 = p291 >> 10u;
            let v1412 = v1411 & 31u;
            let v1413 = p291 & 1023u;
            let v1414 = (v1412 == 31u);
            if v1414 {
              let v1415 = v1410 | 2139095040u;
              let v1416 = v1413 << 13u;
              let v1417 = v1415 | v1416;
              let v1418 = bitcast<f32>(v1417);
              p292 = v1418;
              break;
            }
            let v1419 = (v1412 == 0u);
            if v1419 {
              let v1420 = (v1413 == 0u);
              if v1420 {
                let v1421 = bitcast<f32>(v1410);
                p292 = v1421;
                break;
              }
              let v1422 = f32(v1413);
              let v1423 = v1422 * 5.9604645E-8f;
              let v1424 = bitcast<u32>(v1423);
              let v1425 = v1424 | v1410;
              let v1426 = bitcast<f32>(v1425);
              p292 = v1426;
              break;
            }
            let v1427 = v1412 + 112u;
            let v1428 = v1427 << 23u;
            let v1429 = v1410 | v1428;
            let v1430 = v1413 << 13u;
            let v1431 = v1429 | v1430;
            let v1432 = bitcast<f32>(v1431);
            p292 = v1432;
            break;
          }
          p293 = p292;
          break;
        }
        let v1433 = (v1318 == 2u);
        if v1433 {
          let v1434 = p291 << 16u;
          let v1435 = bitcast<f32>(v1434);
          p293 = v1435;
          break;
        }
        let v1436 = bitcast<f32>(p291);
        p293 = v1436;
        break;
      }
      let v1437 = 1.0f - v1173;
      let v1438 = (v1437 != 0.0f);
      if v1438 {
        loop {
          let v1439 = bitcast<u32>(p287);
          let v1440 = v1439 & 2139095040u;
          let v1441 = (v1440 == 2139095040u);
          if v1441 {
            p294 = p287;
            break;
          }
          let v1442 = p287 * v1437;
          p294 = v1442;
          break;
        }
        p295 = p294;
      } else {
        p295 = 0.0f;
      }
      let v1443 = (v1173 != 0.0f);
      if v1443 {
        loop {
          let v1444 = bitcast<u32>(p293);
          let v1445 = v1444 & 2139095040u;
          let v1446 = (v1445 == 2139095040u);
          if v1446 {
            p296 = p293;
            break;
          }
          let v1447 = p293 * v1173;
          p296 = v1447;
          break;
        }
        p297 = p296;
      } else {
        p297 = 0.0f;
      }
      loop {
        let v1448 = bitcast<u32>(p295);
        let v1449 = bitcast<u32>(p297);
        let v1450 = v1448 & 2139095040u;
        let v1451 = (v1450 == 2139095040u);
        let v1452 = v1449 & 2139095040u;
        let v1453 = (v1452 == 2139095040u);
        if v1451 {
          p298 = v1451;
        } else {
          p298 = v1453;
        }
        if p298 {
          if v1451 {
            let v1454 = v1448 & 8388607u;
            let v1455 = (v1454 != 0u);
            p299 = v1455;
          } else {
            p299 = v1451;
          }
          if p299 {
            p301 = p299;
          } else {
            if v1453 {
              let v1456 = v1449 & 8388607u;
              let v1457 = (v1456 != 0u);
              p300 = v1457;
            } else {
              p300 = v1453;
            }
            p301 = p300;
          }
          if p301 {
            p305 = bitcast<f32>(const_bits_7fc00000);
            break;
          }
          if v1451 {
            p302 = v1453;
          } else {
            p302 = v1451;
          }
          if p302 {
            let v1458 = (v1448 == v1449);
            if v1458 {
              p304 = p295;
            } else {
              p304 = bitcast<f32>(const_bits_7fc00000);
            }
            p305 = p304;
            break;
          }
          if v1451 {
            p303 = p295;
          } else {
            p303 = p297;
          }
          p305 = p303;
          break;
        }
        let v1459 = p295 + p297;
        p305 = v1459;
        break;
      }
      p306 = p305;
    } else {
      let v1460 = rp[0][1];
      let v1461 = rp[3][0];
      let v1462 = v360 * v361;
      let v1463 = v1462 + v1156;
      let v1464 = v1463 * v719;
      let v1465 = v1461 + v1464;
      let v1466 = v1465 + v1170;
      loop {
        v1467 = (v1460 == 1u);
        if v1467 {
          p224 = v1467;
        } else {
          let v1468 = (v1460 == 2u);
          p224 = v1468;
        }
        if p224 {
          p226 = 2u;
          break;
        }
        let v1469 = (v1460 == 6u);
        if v1469 {
          p225 = v1469;
        } else {
          let v1470 = (v1460 == 7u);
          p225 = v1470;
        }
        if p225 {
          p226 = 1u;
          break;
        }
        let v1471 = (v1460 == 5u);
        if v1471 {
          p226 = 8u;
          break;
        }
        p226 = 4u;
        break;
      }
      loop {
        let v1472 = (p226 == 4u);
        if v1472 {
          let v1473 = v1466 * 4u;
          let v1474 = v1473 >> 2u;
          let v1475 = RX[(v1474 * 4u) >> 2u];
          p227 = v1475;
          break;
        }
        let v1476 = (p226 == 2u);
        if v1476 {
          let v1477 = v1466 >> 1u;
          let v1478 = v1477 * 4u;
          let v1479 = v1478 >> 2u;
          let v1480 = RX[(v1479 * 4u) >> 2u];
          let v1481 = v1466 & 1u;
          let v1482 = v1481 * 16u;
          let v1483 = v1482 & 31u;
          let v1484 = v1480 >> v1483;
          let v1485 = v1484 & 65535u;
          p227 = v1485;
          break;
        }
        let v1486 = v1466 >> 2u;
        let v1487 = v1486 * 4u;
        let v1488 = v1487 >> 2u;
        let v1489 = RX[(v1488 * 4u) >> 2u];
        let v1490 = v1466 & 3u;
        let v1491 = v1490 * 8u;
        let v1492 = v1491 & 31u;
        let v1493 = v1489 >> v1492;
        let v1494 = v1493 & 255u;
        p227 = v1494;
        break;
      }
      loop {
        if v1467 {
          loop {
            let v1495 = p227 & 32768u;
            let v1496 = v1495 << 16u;
            let v1497 = p227 >> 10u;
            let v1498 = v1497 & 31u;
            let v1499 = p227 & 1023u;
            let v1500 = (v1498 == 31u);
            if v1500 {
              let v1501 = v1496 | 2139095040u;
              let v1502 = v1499 << 13u;
              let v1503 = v1501 | v1502;
              let v1504 = bitcast<f32>(v1503);
              p228 = v1504;
              break;
            }
            let v1505 = (v1498 == 0u);
            if v1505 {
              let v1506 = (v1499 == 0u);
              if v1506 {
                let v1507 = bitcast<f32>(v1496);
                p228 = v1507;
                break;
              }
              let v1508 = f32(v1499);
              let v1509 = v1508 * 5.9604645E-8f;
              let v1510 = bitcast<u32>(v1509);
              let v1511 = v1510 | v1496;
              let v1512 = bitcast<f32>(v1511);
              p228 = v1512;
              break;
            }
            let v1513 = v1498 + 112u;
            let v1514 = v1513 << 23u;
            let v1515 = v1496 | v1514;
            let v1516 = v1499 << 13u;
            let v1517 = v1515 | v1516;
            let v1518 = bitcast<f32>(v1517);
            p228 = v1518;
            break;
          }
          p229 = p228;
          break;
        }
        let v1519 = (v1460 == 2u);
        if v1519 {
          let v1520 = p227 << 16u;
          let v1521 = bitcast<f32>(v1520);
          p229 = v1521;
          break;
        }
        let v1522 = bitcast<f32>(p227);
        p229 = v1522;
        break;
      }
      let v1523 = v1465 + v1172;
      loop {
        if v1467 {
          p230 = v1467;
        } else {
          let v1524 = (v1460 == 2u);
          p230 = v1524;
        }
        if p230 {
          p232 = 2u;
          break;
        }
        let v1525 = (v1460 == 6u);
        if v1525 {
          p231 = v1525;
        } else {
          let v1526 = (v1460 == 7u);
          p231 = v1526;
        }
        if p231 {
          p232 = 1u;
          break;
        }
        let v1527 = (v1460 == 5u);
        if v1527 {
          p232 = 8u;
          break;
        }
        p232 = 4u;
        break;
      }
      loop {
        let v1528 = (p232 == 4u);
        if v1528 {
          let v1529 = v1523 * 4u;
          let v1530 = v1529 >> 2u;
          let v1531 = RX[(v1530 * 4u) >> 2u];
          p233 = v1531;
          break;
        }
        let v1532 = (p232 == 2u);
        if v1532 {
          let v1533 = v1523 >> 1u;
          let v1534 = v1533 * 4u;
          let v1535 = v1534 >> 2u;
          let v1536 = RX[(v1535 * 4u) >> 2u];
          let v1537 = v1523 & 1u;
          let v1538 = v1537 * 16u;
          let v1539 = v1538 & 31u;
          let v1540 = v1536 >> v1539;
          let v1541 = v1540 & 65535u;
          p233 = v1541;
          break;
        }
        let v1542 = v1523 >> 2u;
        let v1543 = v1542 * 4u;
        let v1544 = v1543 >> 2u;
        let v1545 = RX[(v1544 * 4u) >> 2u];
        let v1546 = v1523 & 3u;
        let v1547 = v1546 * 8u;
        let v1548 = v1547 & 31u;
        let v1549 = v1545 >> v1548;
        let v1550 = v1549 & 255u;
        p233 = v1550;
        break;
      }
      loop {
        if v1467 {
          loop {
            let v1551 = p233 & 32768u;
            let v1552 = v1551 << 16u;
            let v1553 = p233 >> 10u;
            let v1554 = v1553 & 31u;
            let v1555 = p233 & 1023u;
            let v1556 = (v1554 == 31u);
            if v1556 {
              let v1557 = v1552 | 2139095040u;
              let v1558 = v1555 << 13u;
              let v1559 = v1557 | v1558;
              let v1560 = bitcast<f32>(v1559);
              p234 = v1560;
              break;
            }
            let v1561 = (v1554 == 0u);
            if v1561 {
              let v1562 = (v1555 == 0u);
              if v1562 {
                let v1563 = bitcast<f32>(v1552);
                p234 = v1563;
                break;
              }
              let v1564 = f32(v1555);
              let v1565 = v1564 * 5.9604645E-8f;
              let v1566 = bitcast<u32>(v1565);
              let v1567 = v1566 | v1552;
              let v1568 = bitcast<f32>(v1567);
              p234 = v1568;
              break;
            }
            let v1569 = v1554 + 112u;
            let v1570 = v1569 << 23u;
            let v1571 = v1552 | v1570;
            let v1572 = v1555 << 13u;
            let v1573 = v1571 | v1572;
            let v1574 = bitcast<f32>(v1573);
            p234 = v1574;
            break;
          }
          p235 = p234;
          break;
        }
        let v1575 = (v1460 == 2u);
        if v1575 {
          let v1576 = p233 << 16u;
          let v1577 = bitcast<f32>(v1576);
          p235 = v1577;
          break;
        }
        let v1578 = bitcast<f32>(p233);
        p235 = v1578;
        break;
      }
      let v1579 = 1.0f - v1173;
      let v1580 = (v1579 != 0.0f);
      if v1580 {
        loop {
          let v1581 = bitcast<u32>(p229);
          let v1582 = v1581 & 2139095040u;
          let v1583 = (v1582 == 2139095040u);
          if v1583 {
            p236 = p229;
            break;
          }
          let v1584 = p229 * v1579;
          p236 = v1584;
          break;
        }
        p237 = p236;
      } else {
        p237 = 0.0f;
      }
      let v1585 = (v1173 != 0.0f);
      if v1585 {
        loop {
          let v1586 = bitcast<u32>(p235);
          let v1587 = v1586 & 2139095040u;
          let v1588 = (v1587 == 2139095040u);
          if v1588 {
            p238 = p235;
            break;
          }
          let v1589 = p235 * v1173;
          p238 = v1589;
          break;
        }
        p239 = p238;
      } else {
        p239 = 0.0f;
      }
      loop {
        let v1590 = bitcast<u32>(p237);
        let v1591 = bitcast<u32>(p239);
        let v1592 = v1590 & 2139095040u;
        let v1593 = (v1592 == 2139095040u);
        let v1594 = v1591 & 2139095040u;
        let v1595 = (v1594 == 2139095040u);
        if v1593 {
          p240 = v1593;
        } else {
          p240 = v1595;
        }
        if p240 {
          if v1593 {
            let v1596 = v1590 & 8388607u;
            let v1597 = (v1596 != 0u);
            p241 = v1597;
          } else {
            p241 = v1593;
          }
          if p241 {
            p243 = p241;
          } else {
            if v1595 {
              let v1598 = v1591 & 8388607u;
              let v1599 = (v1598 != 0u);
              p242 = v1599;
            } else {
              p242 = v1595;
            }
            p243 = p242;
          }
          if p243 {
            p247 = bitcast<f32>(const_bits_7fc00000);
            break;
          }
          if v1593 {
            p244 = v1595;
          } else {
            p244 = v1593;
          }
          if p244 {
            let v1600 = (v1590 == v1591);
            if v1600 {
              p246 = p237;
            } else {
              p246 = bitcast<f32>(const_bits_7fc00000);
            }
            p247 = p246;
            break;
          }
          if v1593 {
            p245 = p237;
          } else {
            p245 = p239;
          }
          p247 = p245;
          break;
        }
        let v1601 = p237 + p239;
        p247 = v1601;
        break;
      }
      let v1602 = v1462 + v1158;
      let v1603 = v1602 * v719;
      let v1604 = v1461 + v1603;
      let v1605 = v1604 + v1170;
      loop {
        if v1467 {
          p248 = v1467;
        } else {
          let v1606 = (v1460 == 2u);
          p248 = v1606;
        }
        if p248 {
          p250 = 2u;
          break;
        }
        let v1607 = (v1460 == 6u);
        if v1607 {
          p249 = v1607;
        } else {
          let v1608 = (v1460 == 7u);
          p249 = v1608;
        }
        if p249 {
          p250 = 1u;
          break;
        }
        let v1609 = (v1460 == 5u);
        if v1609 {
          p250 = 8u;
          break;
        }
        p250 = 4u;
        break;
      }
      loop {
        let v1610 = (p250 == 4u);
        if v1610 {
          let v1611 = v1605 * 4u;
          let v1612 = v1611 >> 2u;
          let v1613 = RX[(v1612 * 4u) >> 2u];
          p251 = v1613;
          break;
        }
        let v1614 = (p250 == 2u);
        if v1614 {
          let v1615 = v1605 >> 1u;
          let v1616 = v1615 * 4u;
          let v1617 = v1616 >> 2u;
          let v1618 = RX[(v1617 * 4u) >> 2u];
          let v1619 = v1605 & 1u;
          let v1620 = v1619 * 16u;
          let v1621 = v1620 & 31u;
          let v1622 = v1618 >> v1621;
          let v1623 = v1622 & 65535u;
          p251 = v1623;
          break;
        }
        let v1624 = v1605 >> 2u;
        let v1625 = v1624 * 4u;
        let v1626 = v1625 >> 2u;
        let v1627 = RX[(v1626 * 4u) >> 2u];
        let v1628 = v1605 & 3u;
        let v1629 = v1628 * 8u;
        let v1630 = v1629 & 31u;
        let v1631 = v1627 >> v1630;
        let v1632 = v1631 & 255u;
        p251 = v1632;
        break;
      }
      loop {
        if v1467 {
          loop {
            let v1633 = p251 & 32768u;
            let v1634 = v1633 << 16u;
            let v1635 = p251 >> 10u;
            let v1636 = v1635 & 31u;
            let v1637 = p251 & 1023u;
            let v1638 = (v1636 == 31u);
            if v1638 {
              let v1639 = v1634 | 2139095040u;
              let v1640 = v1637 << 13u;
              let v1641 = v1639 | v1640;
              let v1642 = bitcast<f32>(v1641);
              p252 = v1642;
              break;
            }
            let v1643 = (v1636 == 0u);
            if v1643 {
              let v1644 = (v1637 == 0u);
              if v1644 {
                let v1645 = bitcast<f32>(v1634);
                p252 = v1645;
                break;
              }
              let v1646 = f32(v1637);
              let v1647 = v1646 * 5.9604645E-8f;
              let v1648 = bitcast<u32>(v1647);
              let v1649 = v1648 | v1634;
              let v1650 = bitcast<f32>(v1649);
              p252 = v1650;
              break;
            }
            let v1651 = v1636 + 112u;
            let v1652 = v1651 << 23u;
            let v1653 = v1634 | v1652;
            let v1654 = v1637 << 13u;
            let v1655 = v1653 | v1654;
            let v1656 = bitcast<f32>(v1655);
            p252 = v1656;
            break;
          }
          p253 = p252;
          break;
        }
        let v1657 = (v1460 == 2u);
        if v1657 {
          let v1658 = p251 << 16u;
          let v1659 = bitcast<f32>(v1658);
          p253 = v1659;
          break;
        }
        let v1660 = bitcast<f32>(p251);
        p253 = v1660;
        break;
      }
      let v1661 = v1604 + v1172;
      loop {
        if v1467 {
          p254 = v1467;
        } else {
          let v1662 = (v1460 == 2u);
          p254 = v1662;
        }
        if p254 {
          p256 = 2u;
          break;
        }
        let v1663 = (v1460 == 6u);
        if v1663 {
          p255 = v1663;
        } else {
          let v1664 = (v1460 == 7u);
          p255 = v1664;
        }
        if p255 {
          p256 = 1u;
          break;
        }
        let v1665 = (v1460 == 5u);
        if v1665 {
          p256 = 8u;
          break;
        }
        p256 = 4u;
        break;
      }
      loop {
        let v1666 = (p256 == 4u);
        if v1666 {
          let v1667 = v1661 * 4u;
          let v1668 = v1667 >> 2u;
          let v1669 = RX[(v1668 * 4u) >> 2u];
          p257 = v1669;
          break;
        }
        let v1670 = (p256 == 2u);
        if v1670 {
          let v1671 = v1661 >> 1u;
          let v1672 = v1671 * 4u;
          let v1673 = v1672 >> 2u;
          let v1674 = RX[(v1673 * 4u) >> 2u];
          let v1675 = v1661 & 1u;
          let v1676 = v1675 * 16u;
          let v1677 = v1676 & 31u;
          let v1678 = v1674 >> v1677;
          let v1679 = v1678 & 65535u;
          p257 = v1679;
          break;
        }
        let v1680 = v1661 >> 2u;
        let v1681 = v1680 * 4u;
        let v1682 = v1681 >> 2u;
        let v1683 = RX[(v1682 * 4u) >> 2u];
        let v1684 = v1661 & 3u;
        let v1685 = v1684 * 8u;
        let v1686 = v1685 & 31u;
        let v1687 = v1683 >> v1686;
        let v1688 = v1687 & 255u;
        p257 = v1688;
        break;
      }
      loop {
        if v1467 {
          loop {
            let v1689 = p257 & 32768u;
            let v1690 = v1689 << 16u;
            let v1691 = p257 >> 10u;
            let v1692 = v1691 & 31u;
            let v1693 = p257 & 1023u;
            let v1694 = (v1692 == 31u);
            if v1694 {
              let v1695 = v1690 | 2139095040u;
              let v1696 = v1693 << 13u;
              let v1697 = v1695 | v1696;
              let v1698 = bitcast<f32>(v1697);
              p258 = v1698;
              break;
            }
            let v1699 = (v1692 == 0u);
            if v1699 {
              let v1700 = (v1693 == 0u);
              if v1700 {
                let v1701 = bitcast<f32>(v1690);
                p258 = v1701;
                break;
              }
              let v1702 = f32(v1693);
              let v1703 = v1702 * 5.9604645E-8f;
              let v1704 = bitcast<u32>(v1703);
              let v1705 = v1704 | v1690;
              let v1706 = bitcast<f32>(v1705);
              p258 = v1706;
              break;
            }
            let v1707 = v1692 + 112u;
            let v1708 = v1707 << 23u;
            let v1709 = v1690 | v1708;
            let v1710 = v1693 << 13u;
            let v1711 = v1709 | v1710;
            let v1712 = bitcast<f32>(v1711);
            p258 = v1712;
            break;
          }
          p259 = p258;
          break;
        }
        let v1713 = (v1460 == 2u);
        if v1713 {
          let v1714 = p257 << 16u;
          let v1715 = bitcast<f32>(v1714);
          p259 = v1715;
          break;
        }
        let v1716 = bitcast<f32>(p257);
        p259 = v1716;
        break;
      }
      if v1580 {
        loop {
          let v1717 = bitcast<u32>(p253);
          let v1718 = v1717 & 2139095040u;
          let v1719 = (v1718 == 2139095040u);
          if v1719 {
            p260 = p253;
            break;
          }
          let v1720 = p253 * v1579;
          p260 = v1720;
          break;
        }
        p261 = p260;
      } else {
        p261 = 0.0f;
      }
      if v1585 {
        loop {
          let v1721 = bitcast<u32>(p259);
          let v1722 = v1721 & 2139095040u;
          let v1723 = (v1722 == 2139095040u);
          if v1723 {
            p262 = p259;
            break;
          }
          let v1724 = p259 * v1173;
          p262 = v1724;
          break;
        }
        p263 = p262;
      } else {
        p263 = 0.0f;
      }
      loop {
        let v1725 = bitcast<u32>(p261);
        let v1726 = bitcast<u32>(p263);
        let v1727 = v1725 & 2139095040u;
        let v1728 = (v1727 == 2139095040u);
        let v1729 = v1726 & 2139095040u;
        let v1730 = (v1729 == 2139095040u);
        if v1728 {
          p264 = v1728;
        } else {
          p264 = v1730;
        }
        if p264 {
          if v1728 {
            let v1731 = v1725 & 8388607u;
            let v1732 = (v1731 != 0u);
            p265 = v1732;
          } else {
            p265 = v1728;
          }
          if p265 {
            p267 = p265;
          } else {
            if v1730 {
              let v1733 = v1726 & 8388607u;
              let v1734 = (v1733 != 0u);
              p266 = v1734;
            } else {
              p266 = v1730;
            }
            p267 = p266;
          }
          if p267 {
            p271 = bitcast<f32>(const_bits_7fc00000);
            break;
          }
          if v1728 {
            p268 = v1730;
          } else {
            p268 = v1728;
          }
          if p268 {
            let v1735 = (v1725 == v1726);
            if v1735 {
              p270 = p261;
            } else {
              p270 = bitcast<f32>(const_bits_7fc00000);
            }
            p271 = p270;
            break;
          }
          if v1728 {
            p269 = p261;
          } else {
            p269 = p263;
          }
          p271 = p269;
          break;
        }
        let v1736 = p261 + p263;
        p271 = v1736;
        break;
      }
      let v1737 = 1.0f - v1159;
      loop {
        let v1738 = bitcast<u32>(p247);
        let v1739 = v1738 & 2139095040u;
        let v1740 = (v1739 == 2139095040u);
        if v1740 {
          p272 = p247;
          break;
        }
        let v1741 = p247 * v1737;
        p272 = v1741;
        break;
      }
      loop {
        let v1742 = bitcast<u32>(p271);
        let v1743 = v1742 & 2139095040u;
        let v1744 = (v1743 == 2139095040u);
        if v1744 {
          p273 = p271;
          break;
        }
        let v1745 = p271 * v1159;
        p273 = v1745;
        break;
      }
      loop {
        let v1746 = bitcast<u32>(p272);
        let v1747 = bitcast<u32>(p273);
        let v1748 = v1746 & 2139095040u;
        let v1749 = (v1748 == 2139095040u);
        let v1750 = v1747 & 2139095040u;
        let v1751 = (v1750 == 2139095040u);
        if v1749 {
          p274 = v1749;
        } else {
          p274 = v1751;
        }
        if p274 {
          if v1749 {
            let v1752 = v1746 & 8388607u;
            let v1753 = (v1752 != 0u);
            p275 = v1753;
          } else {
            p275 = v1749;
          }
          if p275 {
            p277 = p275;
          } else {
            if v1751 {
              let v1754 = v1747 & 8388607u;
              let v1755 = (v1754 != 0u);
              p276 = v1755;
            } else {
              p276 = v1751;
            }
            p277 = p276;
          }
          if p277 {
            p281 = bitcast<f32>(const_bits_7fc00000);
            break;
          }
          if v1749 {
            p278 = v1751;
          } else {
            p278 = v1749;
          }
          if p278 {
            let v1756 = (v1746 == v1747);
            if v1756 {
              p280 = p272;
            } else {
              p280 = bitcast<f32>(const_bits_7fc00000);
            }
            p281 = p280;
            break;
          }
          if v1749 {
            p279 = p272;
          } else {
            p279 = p273;
          }
          p281 = p279;
          break;
        }
        let v1757 = p272 + p273;
        p281 = v1757;
        break;
      }
      p306 = p281;
    }
    p331 = p306;
  }
  let v1758 = rp[0][1];
  loop {
    let v1759 = (v1758 == 1u);
    if v1759 {
      loop {
        let v1760 = bitcast<u32>(p331);
        let v1761 = v1760 >> 16u;
        let v1762 = v1761 & 32768u;
        let v1763 = v1760 & 2147483647u;
        let v1764 = (v1763 > 2139095040u);
        if v1764 {
          let v1765 = v1762 | 32256u;
          p340 = v1765;
          break;
        }
        let v1766 = (v1763 >= 1199566848u);
        if v1766 {
          let v1767 = v1762 | 31744u;
          p340 = v1767;
          break;
        }
        let v1768 = (v1763 < 855638017u);
        if v1768 {
          p340 = v1762;
          break;
        }
        let v1769 = v1763 >> 23u;
        let v1770 = (v1769 < 113u);
        if v1770 {
          let v1771 = v1763 & 8388607u;
          let v1772 = v1771 | 8388608u;
          let v1773 = 126u - v1769;
          let v1774 = v1773 & 31u;
          let v1775 = v1772 >> v1774;
          let v1776 = 1u << v1774;
          let v1777 = v1776 - 1u;
          let v1778 = v1772 & v1777;
          let v1779 = v1773 - 1u;
          let v1780 = v1779 & 31u;
          let v1781 = 1u << v1780;
          let v1782 = (v1778 > v1781);
          if v1782 {
            p338 = v1782;
          } else {
            let v1783 = (v1778 == v1781);
            if v1783 {
              let v1784 = v1775 & 1u;
              let v1785 = (v1784 != 0u);
              p337 = v1785;
            } else {
              p337 = v1783;
            }
            p338 = p337;
          }
          if p338 {
            let v1786 = v1775 + 1u;
            p339 = v1786;
          } else {
            p339 = v1775;
          }
          let v1787 = v1762 | p339;
          p340 = v1787;
          break;
        }
        let v1788 = v1763 & 8388607u;
        let v1789 = v1769 - 112u;
        let v1790 = v1789 << 10u;
        let v1791 = v1788 >> 13u;
        let v1792 = v1790 | v1791;
        let v1793 = v1788 & 8191u;
        let v1794 = (v1793 > 4096u);
        if v1794 {
          p335 = v1794;
        } else {
          let v1795 = (v1793 == 4096u);
          if v1795 {
            let v1796 = v1792 & 1u;
            let v1797 = (v1796 != 0u);
            p334 = v1797;
          } else {
            p334 = v1795;
          }
          p335 = p334;
        }
        if p335 {
          let v1798 = v1792 + 1u;
          p336 = v1798;
        } else {
          p336 = v1792;
        }
        let v1799 = v1762 | p336;
        p340 = v1799;
        break;
      }
      p341 = p340;
      break;
    }
    let v1800 = (v1758 == 2u);
    if v1800 {
      loop {
        let v1801 = bitcast<u32>(p331);
        let v1802 = v1801 & 2139095040u;
        let v1803 = (v1802 == 2139095040u);
        if v1803 {
          let v1804 = v1801 & 8388607u;
          let v1805 = (v1804 != 0u);
          p332 = v1805;
        } else {
          p332 = v1803;
        }
        if p332 {
          let v1806 = v1801 >> 16u;
          let v1807 = v1806 | 64u;
          let v1808 = v1807 & 65535u;
          p333 = v1808;
          break;
        }
        let v1809 = v1801 + 32767u;
        let v1810 = v1801 >> 16u;
        let v1811 = v1810 & 1u;
        let v1812 = v1809 + v1811;
        let v1813 = v1812 >> 16u;
        p333 = v1813;
        break;
      }
      p341 = p333;
      break;
    }
    let v1814 = bitcast<u32>(p331);
    p341 = v1814;
    break;
  }
  return p341;
}

@compute @workgroup_size(256, 1, 1)
fn RsResize(@builtin(workgroup_id) a_RsResize_gid: vec3<u32>, @builtin(local_invocation_id) a_RsResize_tid: vec3<u32>) {
  var p1816: bool;
  var p1817: bool;
  var p1818: u32;
  var p1819: u32;
  var p1820: u32;
  var p1821: u32;
  var p1822: bool;
  var p1823: u32;
  var p1824: u32;
  var p1825: u32;
  var v1874: u32;
  let v1825 = array<f32, 80>(0.33333334f, 0.2f, 0.14285715f, 0.11111111f, 0.09090909f, 0.07692308f, 0.06666667f, 0.05882353f, 0.05263158f, 0.04761905f, 0.04347826f, 0.04f, 0.037037037f, 0.03448276f, 0.032258064f, 0.030303031f, 0.028571429f, 0.027027028f, 0.025641026f, 0.024390243f, 0.023255814f, 0.022222223f, 0.021276595f, 0.020408163f, 0.019607844f, 0.018867925f, 0.018181818f, 0.01754386f, 0.016949153f, 0.016393442f, 0.015873017f, 0.015384615f, 0.014925373f, 0.014492754f, 0.014084507f, 0.01369863f, 0.013333334f, 0.012987013f, 0.012658228f, 0.012345679f, 0.012048192f, 0.011764706f, 0.011494253f, 0.011235955f, 0.010989011f, 0.010752688f, 0.010526316f, 0.010309278f, 0.01010101f, 0.00990099f, 0.009708738f, 0.00952381f, 0.009345794f, 0.0091743115f, 0.009009009f, 0.0088495575f, 0.008695652f, 0.008547009f, 0.008403362f, 0.008264462f, 0.008130081f, 0.008f, 0.007874016f, 0.007751938f, 0.007633588f, 0.007518797f, 0.0074074073f, 0.00729927f, 0.007194245f, 0.0070921984f, 0.006993007f, 0.0068965517f, 0.006802721f, 0.0067114094f, 0.0066225166f, 0.006535948f, 0.006451613f, 0.006369427f, 0.006289308f, 0.0062111802f);
  kErfInv = v1825;
  let v1826 = a_RsResize_gid;
  let v1827 = a_RsResize_tid;
  loop {
    let v1828 = rp[0][3];
    let v1829 = v1826[1];
    let v1830 = v1829 * v1828;
    let v1831 = v1826[0];
    let v1832 = v1830 + v1831;
    let v1833 = v1832 * 256u;
    let v1834 = v1827[0];
    let v1835 = v1833 + v1834;
    let v1836 = rp[0][1];
    loop {
      let v1837 = (v1836 == 1u);
      if v1837 {
        p1816 = v1837;
      } else {
        let v1838 = (v1836 == 2u);
        p1816 = v1838;
      }
      if p1816 {
        p1818 = 2u;
        break;
      }
      let v1839 = (v1836 == 6u);
      if v1839 {
        p1817 = v1839;
      } else {
        let v1840 = (v1836 == 7u);
        p1817 = v1840;
      }
      if p1817 {
        p1818 = 1u;
        break;
      }
      let v1841 = (v1836 == 5u);
      if v1841 {
        p1818 = 8u;
        break;
      }
      p1818 = 4u;
      break;
    }
    let v1842 = 4u / p1818;
    let v1843 = rp[3][1];
    let v1844 = v1843 / v1842;
    let v1845 = v1835 + v1844;
    let v1846 = v1845 * v1842;
    let v1847 = rp[0][0];
    let v1848 = v1843 + v1847;
    let v1849 = (v1846 >= v1848);
    if v1849 {
      break;
    }
    let v1850 = (v1842 > 1u);
    if v1850 {
      let v1851 = v1845 * 4u;
      let v1852 = v1851 >> 2u;
      let v1853 = RO[(v1852 * 4u) >> 2u];
      p1819 = v1853;
    } else {
      p1819 = 0u;
    }
    p1820 = p1819;
    p1821 = 0u;
    loop {
      let v1854 = (p1821 < v1842);
      if !(v1854) {
        break;
      }
      let v1855 = v1846 + p1821;
      let v1856 = i32(v1855);
      let v1857 = i32(v1843);
      let v1858 = v1856 - v1857;
      let v1859 = (v1858 < 0i);
      if v1859 {
        p1822 = v1859;
      } else {
        let v1860 = i32(v1847);
        let v1861 = (v1858 >= v1860);
        p1822 = v1861;
      }
      if p1822 {
        p1825 = p1820;
        continue;
      }
      let v1862 = u32(v1858);
      let v1863 = OneResize(v1862);
      if v1850 {
        let v1864 = p1818 * 8u;
        let v1865 = p1821 * v1864;
        let v1866 = (p1818 == 2u);
        if v1866 {
          p1823 = 65535u;
        } else {
          p1823 = 255u;
        }
        let v1867 = v1865 & 31u;
        let v1868 = p1823 << v1867;
        let v1869 = ~v1868;
        let v1870 = p1820 & v1869;
        let v1871 = v1863 << v1867;
        let v1872 = v1871 & v1868;
        let v1873 = v1870 | v1872;
        p1824 = v1873;
      } else {
        p1824 = v1863;
      }
      p1825 = p1824;
      continuing {
        v1874 = p1821 + 1u;
        p1820 = p1825;
        p1821 = v1874;
      }
    }
    let v1875 = v1845 * 4u;
    let v1876 = v1875 >> 2u;
    RO[(v1876 * 4u) >> 2u] = p1820;
    break;
  }
  return;
}

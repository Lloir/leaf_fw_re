0x11000: mov      r2, r0
0x11004: mov      r0, #0
0x11008: b        #0x11020
0x1100c: ldrb     r3, [r2], #1
0x11010: add      r0, r3, r0, lsl #4
0x11014: ands     r3, r0, #0xf0000000
0x11018: eorne    r3, r3, r3, lsr #24
0x1101c: eorne    r0, r3, r0
0x11020: ldrsb    r3, [r2]
0x11024: cmp      r3, #0
0x11028: bne      #0x1100c
0x1102c: mov      pc, lr
0x11030: push     {r4, r5, r6, lr}
0x11034: mov      r6, r0
0x11038: ldr      r5, [pc, #0x54]
0x1103c: mov      r4, #0
0x11040: ldr      r3, [r5]
0x11044: cmp      r3, #0
0x11048: beq      #0x11070
0x1104c: mov      r1, r6
0x11050: mov      r0, r3
0x11054: bl       #0x14134
0x11058: movs     r0, r0
0x1105c: beq      #0x11078
0x11060: add      r4, r4, #1
0x11064: ldr      r3, [r5, r4, lsl #3]
0x11068: movs     r3, r3
0x1106c: bne      #0x1104c
0x11070: mov      r0, #0
0x11074: pop      {r4, r5, r6, pc}
0x11078: add      r3, r5, r4, lsl #3
0x1107c: ldr      r2, [r3, #4]
0x11080: ldr      r3, [pc, #8]
0x11084: mov      r0, #1
0x11088: str      r2, [r3]
0x1108c: pop      {r4, r5, r6, pc}
0x11090: andeq    ip, r1, r0, lsl fp
0x11094: muleq    r1, r8, r5
0x11098: push     {r4, r5, lr}
0x1109c: mov      r5, r0
0x110a0: ldr      r3, [pc, #0x64]
0x110a4: ldr      r4, [r3]
0x110a8: cmp      r4, #0
0x110ac: beq      #0x11104
0x110b0: bl       #0x11000
0x110b4: ldr      r3, [r4]
0x110b8: mov      r2, #0
0x110bc: movs     r3, r3
0x110c0: beq      #0x11104
0x110c4: mov      r1, r4
0x110c8: cmp      r0, r3
0x110cc: bne      #0x110e0
0x110d0: ldr      r3, [r1, #4]
0x110d4: ldrsb    r3, [r3]
0x110d8: cmp      r3, #0
0x110dc: bne      #0x110fc
0x110e0: add      r2, r2, #1
0x110e4: mov      r1, r4
0x110e8: ldr      r3, [r1, r2, lsl #3]!
0x110ec: movs     r3, r3
0x110f0: bne      #0x110c8
0x110f4: mov      r0, r5
0x110f8: pop      {r4, r5, pc}
0x110fc: add      r3, r4, r2, lsl #3
0x11100: ldr      r5, [r3, #4]
0x11104: mov      r0, r5
0x11108: pop      {r4, r5, pc}
0x1110c: andeq    ip, r1, r0, lsl fp
0x11110: mov      ip, sp
0x11114: push     {r0, r1, r2, r3}
0x11118: push     {ip, lr}
0x1111c: sub      sp, sp, #0x800
0x11120: str      r0, [sp, #0x808]
0x11124: bl       #0x11098
0x11128: mov      r1, r0
0x1112c: add      r0, sp, #0
0x11130: mov      r2, #0x800
0x11134: orr      r2, r2, #0xc
0x11138: add      r2, sp, r2
0x1113c: bl       #0x14144
0x11140: add      r0, sp, #0
0x11144: bl       #0x14110
0x11148: ldr      r1, [sp, #0x808]
0x1114c: mov      r2, #0x800
0x11150: orr      r2, r2, #0xc
0x11154: add      r2, sp, r2
0x11158: add      r0, sp, #0
0x1115c: bl       #0x14144
0x11160: add      r0, sp, #0
0x11164: bl       #0x14528
0x11168: add      sp, sp, #0x800
0x1116c: ldm      sp, {sp, pc}
0x11170: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x11174: sub      sp, sp, #0x30
0x11178: mov      r7, r3
0x1117c: mov      r8, r2
0x11180: mov      r6, r1
0x11184: mov      r5, r0
0x11188: mov      r3, #0x46
0x1118c: mov      r2, #0x4d
0x11190: mov      r1, #0x44
0x11194: mov      r0, #0x31
0x11198: strh     r3, [sp, #0x14]
0x1119c: strh     r2, [sp, #0x16]
0x111a0: strh     r1, [sp, #0x18]
0x111a4: strh     r0, [sp, #0x1a]
0x111a8: mov      lr, #0x3a
0x111ac: mov      r4, #0
0x111b0: mov      sb, #0x80
0x111b4: mov      sl, #3
0x111b8: mov      fp, #0
0x111bc: mov      r3, #0
0x111c0: mov      r2, #0
0x111c4: mov      r1, #0xc0000000
0x111c8: add      r0, sp, #0x14
0x111cc: strh     lr, [sp, #0x1c]
0x111d0: strh     r4, [sp, #0x1e]
0x111d4: str      sb, [sp, #4]
0x111d8: str      sl, [sp]
0x111dc: str      fp, [sp, #8]
0x111e0: bl       #0x14174
0x111e4: mov      r4, r0
0x111e8: cmn      r4, #1
0x111ec: mvneq    r0, #0
0x111f0: addeq    sp, sp, #0x30
0x111f4: popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x111f8: ldr      r1, [pc, #0x8c]
0x111fc: mvn      sb, #0
0x11200: mov      r3, #8
0x11204: add      r2, sp, #0x20
0x11208: mov      r0, r4
0x1120c: str      r5, [sp, #0x20]
0x11210: str      r6, [sp, #0x24]
0x11214: str      sb, [sp, #0x10]
0x11218: str      fp, [sp, #0xc]
0x1121c: str      fp, [sp, #8]
0x11220: str      fp, [sp, #4]
0x11224: str      fp, [sp]
0x11228: bl       #0x14164
0x1122c: movs     r0, r0
0x11230: beq      #0x11274
0x11234: ldr      r1, [pc, #0x4c]
0x11238: add      lr, sp, #0x10
0x1123c: mov      r3, #0x10
0x11240: add      r2, sp, #0x20
0x11244: mov      r0, r4
0x11248: str      r5, [sp, #0x20]
0x1124c: str      r7, [sp, #0x24]
0x11250: str      r8, [sp, #0x28]
0x11254: str      lr, [sp, #0x2c]
0x11258: str      fp, [sp, #0xc]
0x1125c: str      fp, [sp, #8]
0x11260: str      fp, [sp, #4]
0x11264: str      fp, [sp]
0x11268: bl       #0x14164
0x1126c: movs     r0, r0
0x11270: streq    sb, [sp, #0x10]
0x11274: mov      r0, r4
0x11278: bl       #0x14154
0x1127c: ldr      r0, [sp, #0x10]
0x11280: add      sp, sp, #0x30
0x11284: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x11288: tsteq    r1, r4
0x1128c: tsteq    r1, ip
0x11290: push     {r4, r5, r6, r7, r8, sb, sl, lr}
0x11294: sub      sp, sp, #0x28
0x11298: mov      r5, r2
0x1129c: mov      r6, r1
0x112a0: mov      r7, r0
0x112a4: mov      r3, #0x46
0x112a8: mov      r2, #0x4d
0x112ac: mov      r1, #0x44
0x112b0: mov      r0, #0x31
0x112b4: strh     r3, [sp, #0x1c]
0x112b8: strh     r2, [sp, #0x1e]
0x112bc: strh     r1, [sp, #0x20]
0x112c0: strh     r0, [sp, #0x22]
0x112c4: mov      lr, #0x3a
0x112c8: mov      r4, #0
0x112cc: mov      r8, #0x80
0x112d0: mov      sb, #3
0x112d4: mov      sl, #0
0x112d8: mov      r3, #0
0x112dc: mov      r2, #0
0x112e0: mov      r1, #0xc0000000
0x112e4: add      r0, sp, #0x1c
0x112e8: strh     lr, [sp, #0x24]
0x112ec: strh     r4, [sp, #0x26]
0x112f0: str      r8, [sp, #4]
0x112f4: str      sb, [sp]
0x112f8: str      sl, [sp, #8]
0x112fc: bl       #0x14174
0x11300: mov      r4, r0
0x11304: cmn      r4, #1
0x11308: mvneq    r0, #0
0x1130c: addeq    sp, sp, #0x28
0x11310: popeq    {r4, r5, r6, r7, r8, sb, sl, pc}
0x11314: mov      r3, #0x1100000
0x11318: mov      r8, #0
0x1131c: mov      sb, #0
0x11320: add      lr, sp, #0x10
0x11324: orr      r1, r3, #0x12000
0x11328: mov      r3, #8
0x1132c: add      r2, sp, #0x14
0x11330: mov      r0, r4
0x11334: str      r7, [sp, #0x14]
0x11338: str      r8, [sp, #0x18]
0x1133c: str      sb, [sp, #0x10]
0x11340: str      sl, [sp, #0xc]
0x11344: str      lr, [sp, #8]
0x11348: str      r5, [sp, #4]
0x1134c: str      r6, [sp]
0x11350: bl       #0x14164
0x11354: movs     r0, r0
0x11358: mvneq    r3, #0
0x1135c: streq    r3, [sp, #0x10]
0x11360: mov      r0, r4
0x11364: bl       #0x14154
0x11368: ldr      r0, [sp, #0x10]
0x1136c: add      sp, sp, #0x28
0x11370: pop      {r4, r5, r6, r7, r8, sb, sl, pc}
0x11374: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x11378: ldr      ip, [pc, #0x154]
0x1137c: add      sp, sp, ip
0x11380: mov      r7, r2
0x11384: mov      r4, r1
0x11388: mov      r5, r0
0x1138c: mov      lr, #0x31
0x11390: mov      r3, #0
0x11394: mov      r2, #0x46
0x11398: mov      r1, #0x4d
0x1139c: mov      r0, #0x44
0x113a0: strh     lr, [sp, #0x1a]
0x113a4: mov      lr, #0
0x113a8: mov      r6, #0x3a
0x113ac: mov      r8, #0
0x113b0: mov      sb, #0x80
0x113b4: mov      sl, #3
0x113b8: str      r3, [sp, #0x10]
0x113bc: strh     r2, [sp, #0x14]
0x113c0: strh     r1, [sp, #0x16]
0x113c4: strh     r0, [sp, #0x18]
0x113c8: mov      r3, #0
0x113cc: mov      r2, #0
0x113d0: mov      r1, #0xc0000000
0x113d4: add      r0, sp, #0x14
0x113d8: str      lr, [sp, #8]
0x113dc: strh     r6, [sp, #0x1c]
0x113e0: strh     r8, [sp, #0x1e]
0x113e4: str      sb, [sp, #4]
0x113e8: str      sl, [sp]
0x113ec: bl       #0x14174
0x113f0: mov      r6, r0
0x113f4: cmn      r6, #1
0x113f8: mvneq    r0, #0
0x113fc: beq      #0x114c0
0x11400: ldr      r1, [pc, #0xc8]
0x11404: mov      r0, r5
0x11408: bl       #0x141a4
0x1140c: movs     r5, r0
0x11410: beq      #0x114a8
0x11414: cmp      r4, r7
0x11418: bgt      #0x114a0
0x1141c: mov      sl, #0x1100000
0x11420: mov      fp, #0
0x11424: mov      lr, #0
0x11428: add      r8, sp, #0x10
0x1142c: add      sb, sp, #0x28
0x11430: str      lr, [sp, #0x10]
0x11434: mov      lr, #0
0x11438: str      lr, [sp, #0xc]
0x1143c: mov      lr, #0x20000
0x11440: mov      r3, #8
0x11444: add      r2, sp, #0x20
0x11448: orr      r1, sl, #0x12000
0x1144c: mov      r0, r6
0x11450: str      lr, [sp, #4]
0x11454: str      r4, [sp, #0x20]
0x11458: str      fp, [sp, #0x24]
0x1145c: str      r8, [sp, #8]
0x11460: str      sb, [sp]
0x11464: bl       #0x14164
0x11468: movs     r0, r0
0x1146c: beq      #0x11498
0x11470: mov      r3, r5
0x11474: mov      r2, #0x20000
0x11478: mov      r1, #1
0x1147c: add      r0, sp, #0x28
0x11480: bl       #0x14194
0x11484: add      r4, r4, #1
0x11488: cmp      r4, r7
0x1148c: mov      lr, #0
0x11490: ble      #0x11430
0x11494: b        #0x114a0
0x11498: mov      r3, #0
0x1149c: str      r3, [sp, #0x10]
0x114a0: mov      r0, r5
0x114a4: bl       #0x14184
0x114a8: mov      r0, r6
0x114ac: bl       #0x14154
0x114b0: ldr      r3, [sp, #0x10]
0x114b4: cmp      r3, #0
0x114b8: movne    r0, #1
0x114bc: moveq    r0, #0
0x114c0: mov      ip, #0x20000
0x114c4: orr      ip, ip, #0x28
0x114c8: add      sp, sp, ip
0x114cc: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x114d0: muleq    r1, r0, r3

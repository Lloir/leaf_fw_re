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
0x114d8: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x114dc: sub      sp, sp, #0x3c
0x114e0: mov      r6, r2
0x114e4: mov      r7, r1
0x114e8: mov      r3, #0x44
0x114ec: tst      r0, #1
0x114f0: strh     r3, [sp, #0x14]
0x114f4: movne    r3, #7
0x114f8: mov      r2, #0x53
0x114fc: mov      r1, #0x4b
0x11500: moveq    r3, #0
0x11504: strh     r2, [sp, #0x16]
0x11508: strh     r1, [sp, #0x18]
0x1150c: add      r3, r3, #0x31
0x11510: mov      r2, #0x3a
0x11514: mov      r1, #0
0x11518: mov      r0, #4
0x1151c: strh     r3, [sp, #0x1a]
0x11520: mov      lr, #3
0x11524: strh     r2, [sp, #0x1c]
0x11528: strh     r1, [sp, #0x1e]
0x1152c: mov      r5, #0
0x11530: str      r0, [sp, #4]
0x11534: mov      r3, #0
0x11538: mov      r2, #3
0x1153c: mov      r1, #0x80000000
0x11540: add      r0, sp, #0x14
0x11544: mov      r4, #0
0x11548: str      lr, [sp]
0x1154c: str      r5, [sp, #8]
0x11550: bl       #0x14174
0x11554: mov      r5, r0
0x11558: cmn      r5, #1
0x1155c: moveq    r4, #0
0x11560: beq      #0x115e8
0x11564: mov      r2, #0x1c
0x11568: mov      r1, #0
0x1156c: add      r0, sp, #0x20
0x11570: bl       #0x141b4
0x11574: str      r6, [sp, #0x34]
0x11578: mov      r6, #0x200
0x1157c: mov      r3, #0x76000
0x11580: str      r6, [sp, #0x38]
0x11584: mov      r6, #0
0x11588: mov      r8, #1
0x1158c: mov      sb, #1
0x11590: mov      sl, #0
0x11594: mov      fp, #0
0x11598: add      lr, sp, #0x10
0x1159c: sub      r1, r3, #0x3f8
0x115a0: mov      r3, #0x1c
0x115a4: add      r2, sp, #0x20
0x115a8: mov      r0, r5
0x115ac: str      r6, [sp, #0xc]
0x115b0: str      r6, [sp, #4]
0x115b4: str      r6, [sp]
0x115b8: str      r7, [sp, #0x20]
0x115bc: str      r8, [sp, #0x24]
0x115c0: str      sb, [sp, #0x28]
0x115c4: str      sl, [sp, #0x2c]
0x115c8: str      fp, [sp, #0x30]
0x115cc: str      lr, [sp, #8]
0x115d0: bl       #0x14164
0x115d4: ldr      r3, [sp, #0x2c]
0x115d8: mov      r0, r5
0x115dc: cmp      r3, #0
0x115e0: moveq    r4, #0x200
0x115e4: bl       #0x14154
0x115e8: mov      r0, r4
0x115ec: add      sp, sp, #0x3c
0x115f0: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x115f4: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x115f8: sub      sp, sp, #0x3c
0x115fc: mov      r6, r2
0x11600: mov      r7, r1
0x11604: mov      r3, #0x44
0x11608: tst      r0, #1
0x1160c: strh     r3, [sp, #0x14]
0x11610: movne    r3, #7
0x11614: mov      r2, #0x53
0x11618: mov      r1, #0x4b
0x1161c: moveq    r3, #0
0x11620: strh     r2, [sp, #0x16]
0x11624: strh     r1, [sp, #0x18]
0x11628: add      r3, r3, #0x31
0x1162c: mov      r2, #0x3a
0x11630: mov      r1, #0
0x11634: mov      r0, #4
0x11638: strh     r3, [sp, #0x1a]
0x1163c: mov      lr, #3
0x11640: strh     r2, [sp, #0x1c]
0x11644: strh     r1, [sp, #0x1e]
0x11648: mov      r5, #0
0x1164c: str      r0, [sp, #4]
0x11650: mov      r3, #0
0x11654: mov      r2, #3
0x11658: mov      r1, #0x80000000
0x1165c: add      r0, sp, #0x14
0x11660: mov      r4, #0
0x11664: str      lr, [sp]
0x11668: str      r5, [sp, #8]
0x1166c: bl       #0x14174
0x11670: mov      r5, r0
0x11674: cmn      r5, #1
0x11678: moveq    r4, #0
0x1167c: beq      #0x11704
0x11680: mov      r2, #0x1c
0x11684: mov      r1, #0
0x11688: add      r0, sp, #0x20
0x1168c: bl       #0x141b4
0x11690: str      r6, [sp, #0x34]
0x11694: mov      r6, #0x200
0x11698: mov      r3, #0x7a000
0x1169c: str      r6, [sp, #0x38]
0x116a0: mov      r6, #0
0x116a4: mov      r8, #1
0x116a8: mov      sb, #1
0x116ac: mov      sl, #0
0x116b0: mov      fp, #0
0x116b4: add      lr, sp, #0x10
0x116b8: sub      r1, r3, #0x3f4
0x116bc: mov      r3, #0x1c
0x116c0: add      r2, sp, #0x20
0x116c4: mov      r0, r5
0x116c8: str      r6, [sp, #0xc]
0x116cc: str      r6, [sp, #4]
0x116d0: str      r6, [sp]
0x116d4: str      r7, [sp, #0x20]
0x116d8: str      r8, [sp, #0x24]
0x116dc: str      sb, [sp, #0x28]
0x116e0: str      sl, [sp, #0x2c]
0x116e4: str      fp, [sp, #0x30]
0x116e8: str      lr, [sp, #8]
0x116ec: bl       #0x14164
0x116f0: ldr      r3, [sp, #0x2c]
0x116f4: mov      r0, r5
0x116f8: cmp      r3, #0
0x116fc: moveq    r4, #0x200
0x11700: bl       #0x14154
0x11704: mov      r0, r4
0x11708: add      sp, sp, #0x3c
0x1170c: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x11710: push     {r4, r5, r6, r7, r8, sb, lr}
0x11714: sub      sp, sp, #0xc
0x11718: mov      r5, r1
0x1171c: mov      r6, r0
0x11720: mov      r4, #0
0x11724: cmp      r5, #0
0x11728: ble      #0x11774
0x1172c: mov      r7, #0
0x11730: mov      r8, #4
0x11734: mov      sb, #3
0x11738: mov      r0, #0x3e8
0x1173c: bl       #0x141c4
0x11740: mov      r3, #0
0x11744: mov      r2, #3
0x11748: mov      r1, #0x80000000
0x1174c: mov      r0, r6
0x11750: str      r7, [sp, #8]
0x11754: str      r8, [sp, #4]
0x11758: str      sb, [sp]
0x1175c: bl       #0x14174
0x11760: cmn      r0, #1
0x11764: bne      #0x11780
0x11768: add      r4, r4, #1
0x1176c: cmp      r4, r5
0x11770: blt      #0x11738
0x11774: mov      r0, #0
0x11778: add      sp, sp, #0xc
0x1177c: pop      {r4, r5, r6, r7, r8, sb, pc}
0x11780: bl       #0x14154
0x11784: mov      r0, #1
0x11788: add      sp, sp, #0xc
0x1178c: pop      {r4, r5, r6, r7, r8, sb, pc}
0x11790: push     {r4, r5, r6, r7, r8, lr}
0x11794: sub      sp, sp, #0x218
0x11798: mov      r7, r0
0x1179c: mov      r4, #0
0x117a0: mov      r5, #0
0x117a4: mov      r0, r7
0x117a8: bl       #0x145b8
0x117ac: mov      r6, r0
0x117b0: cmn      r6, #1
0x117b4: bne      #0x117d4
0x117b8: mov      r0, #0x14
0x117bc: bl       #0x141c4
0x117c0: add      r5, r5, #1
0x117c4: cmp      r5, #0x64
0x117c8: blt      #0x117a4
0x117cc: mov      r4, #0
0x117d0: b        #0x118a4
0x117d4: mov      r2, #0xf0
0x117d8: mov      r1, #0
0x117dc: add      r0, sp, #0x128
0x117e0: bl       #0x141b4
0x117e4: mov      r3, #0xf0
0x117e8: add      r1, sp, #0x128
0x117ec: mov      r0, r6
0x117f0: str      r3, [sp, #0x128]
0x117f4: bl       #0x145ac
0x117f8: movs     r0, r0
0x117fc: beq      #0x117cc
0x11800: mov      r2, #0x128
0x11804: mov      r1, #0
0x11808: add      r0, sp, #0
0x1180c: bl       #0x141b4
0x11810: mov      r3, #0x128
0x11814: add      r1, sp, #0
0x11818: mov      r0, r6
0x1181c: str      r3, [sp]
0x11820: bl       #0x145a0
0x11824: mov      r7, r0
0x11828: cmn      r7, #1
0x1182c: beq      #0x1189c
0x11830: mov      r8, #0x128
0x11834: ldr      r3, [sp, #0x120]
0x11838: tst      r3, #0x10
0x1183c: bne      #0x1186c
0x11840: add      r1, sp, #4
0x11844: mov      r0, r6
0x11848: bl       #0x14594
0x1184c: mov      r5, r0
0x11850: cmn      r5, #1
0x11854: beq      #0x1186c
0x11858: bl       #0x14588
0x1185c: movs     r0, r0
0x11860: mov      r0, r5
0x11864: addne    r4, r4, #1
0x11868: bl       #0x14154
0x1186c: mov      r2, #0x128
0x11870: mov      r1, #0
0x11874: add      r0, sp, #0
0x11878: bl       #0x141b4
0x1187c: add      r1, sp, #0
0x11880: mov      r0, r7
0x11884: str      r8, [sp]
0x11888: bl       #0x1457c
0x1188c: movs     r0, r0
0x11890: bne      #0x11834
0x11894: mov      r0, r7
0x11898: bl       #0x14570
0x1189c: mov      r0, r6
0x118a0: bl       #0x14154
0x118a4: mov      r0, r4
0x118a8: add      sp, sp, #0x218
0x118ac: pop      {r4, r5, r6, r7, r8, pc}
0x118b0: push     {r4, r5, r6, lr}
0x118b4: mov      r6, r1
0x118b8: mov      r5, r0
0x118bc: mov      r1, r2
0x118c0: mov      r4, #0
0x118c4: bl       #0x11710
0x118c8: movs     r0, r0
0x118cc: beq      #0x118e0
0x118d0: mov      r1, r6
0x118d4: mov      r0, r5
0x118d8: bl       #0x11790
0x118dc: mov      r4, r0
0x118e0: mov      r0, r4
0x118e4: pop      {r4, r5, r6, pc}
0x118e8: push     {r4, r5, r6, r7, lr}
0x118ec: sub      sp, sp, #0x10
0x118f0: mov      lr, r1
0x118f4: add      r2, sp, #0
0x118f8: add      r1, r2, #0x10
0x118fc: ldr      r3, [r0], #4
0x11900: str      r3, [r2], #4
0x11904: cmp      r2, r1
0x11908: bne      #0x118fc
0x1190c: ldr      r2, [lr]
0x11910: ldr      r0, [lr, #4]
0x11914: ldr      r6, [sp, #0xc]
0x11918: ldr      r7, [sp, #8]
0x1191c: ldr      r3, [sp, #4]
0x11920: ldr      r4, [sp]
0x11924: mov      r5, #0
0x11928: add      r3, r4, r3, ror #8
0x1192c: add      r2, r0, r2, ror #8
0x11930: mov      r1, r6
0x11934: eor      r6, r3, r5
0x11938: add      r5, r5, #1
0x1193c: eor      r2, r2, r4
0x11940: mov      r3, r7
0x11944: cmp      r5, #0x1b
0x11948: eor      r0, r2, r0, ror #29
0x1194c: eor      r4, r6, r4, ror #29
0x11950: mov      r7, r1
0x11954: blo      #0x11928
0x11958: str      r2, [lr]
0x1195c: str      r0, [lr, #4]
0x11960: add      sp, sp, #0x10
0x11964: pop      {r4, r5, r6, r7, pc}
0x11968: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x1196c: sub      sp, sp, #0x208
0x11970: mov      r7, r0
0x11974: str      r7, [sp]
0x11978: str      r3, [sp, #4]
0x1197c: mov      r6, r2
0x11980: mov      r5, r1
0x11984: mov      r0, #0
0x11988: ldr      fp, [sp, #0x230]
0x1198c: str      r0, [r5]
0x11990: str      r0, [r6]
0x11994: ldr      r3, [pc, #0x14c]
0x11998: str      r0, [fp]
0x1199c: mov      r4, #0
0x119a0: ldr      r3, [r3]
0x119a4: cmp      r4, #0
0x119a8: moveq    r4, #1
0x119ac: cmp      r3, #0
0x119b0: addne    r3, r3, r4, lsl #4
0x119b4: subne    r3, r3, #0x10
0x119b8: strne    r3, [fp]
0x119bc: ldr      r1, [r5]
0x119c0: mov      r2, #0
0x119c4: mov      r0, r7
0x119c8: bl       #0x141f4
0x119cc: ldr      sl, [fp]
0x119d0: mov      r3, r7
0x119d4: mov      r2, #0x200
0x119d8: mov      r1, #1
0x119dc: add      r0, sp, #8
0x119e0: bl       #0x141e4
0x119e4: mov      r8, r0
0x119e8: cmp      sl, #0
0x119ec: beq      #0x11a20
0x119f0: mov      r7, #0
0x119f4: bics     sb, r8, #7
0x119f8: beq      #0x11a1c
0x119fc: add      fp, sp, #8
0x11a00: add      r1, r7, fp
0x11a04: mov      r0, sl
0x11a08: bl       #0x118e8
0x11a0c: add      r7, r7, #8
0x11a10: cmp      r7, sb
0x11a14: blo      #0x11a00
0x11a18: ldr      fp, [sp, #0x230]
0x11a1c: ldr      r7, [sp]
0x11a20: cmp      r8, #0x200
0x11a24: bne      #0x11ad4
0x11a28: mov      r2, #4
0x11a2c: add      r1, sp, #0x14
0x11a30: add      r0, sp, #8
0x11a34: bl       #0x14204
0x11a38: movs     r0, r0
0x11a3c: beq      #0x11a54
0x11a40: add      r4, r4, #1
0x11a44: ldr      r3, [pc, #0x9c]
0x11a48: cmp      r4, #4
0x11a4c: ble      #0x119a0
0x11a50: b        #0x11a94
0x11a54: ldr      r4, [sp, #0xc]
0x11a58: ldr      r1, [sp, #4]
0x11a5c: mov      r2, #4
0x11a60: add      r0, sp, #8
0x11a64: str      r4, [r6]
0x11a68: bl       #0x14204
0x11a6c: movs     r0, r0
0x11a70: bne      #0x11a94
0x11a74: ldr      r3, [sp, #0x10]
0x11a78: ldr      r1, [sp, #0x22c]
0x11a7c: cmp      r3, r1
0x11a80: beq      #0x11a8c
0x11a84: cmn      r1, #1
0x11a88: bne      #0x11a94
0x11a8c: cmp      r4, #0x10
0x11a90: bhi      #0x11ab4
0x11a94: ldr      r3, [r6]
0x11a98: movs     r2, r3
0x11a9c: beq      #0x11adc
0x11aa0: ldr      r3, [r5]
0x11aa4: mov      r0, #0
0x11aa8: add      r3, r3, r2
0x11aac: str      r3, [r5]
0x11ab0: b        #0x11994
0x11ab4: sub      r3, r4, #0x10
0x11ab8: str      r3, [r6]
0x11abc: ldr      r3, [r5]
0x11ac0: mov      r0, #1
0x11ac4: add      r3, r3, #0x10
0x11ac8: str      r3, [r5]
0x11acc: add      sp, sp, #0x208
0x11ad0: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x11ad4: mov      r3, #0
0x11ad8: str      r3, [r6]
0x11adc: mov      r0, #0
0x11ae0: add      sp, sp, #0x208
0x11ae4: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x11ae8: andeq    ip, r1, r4, lsl fp
0x11aec: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x11af0: ldr      ip, [pc, #0x2f4]
0x11af4: add      sp, sp, ip
0x11af8: mov      r5, r3
0x11afc: mov      r6, r2
0x11b00: mov      r7, r1
0x11b04: mov      sl, r0
0x11b08: str      r5, [sp, #0x2c]
0x11b0c: str      r6, [sp, #0x4c]
0x11b10: str      r7, [sp, #0x38]
0x11b14: str      sl, [sp, #0x30]
0x11b18: add      lr, sp, #0x1c
0x11b1c: mov      r3, r6
0x11b20: add      r2, sp, #0x10
0x11b24: add      r1, sp, #0x14
0x11b28: mov      r0, r7
0x11b2c: str      lr, [sp, #4]
0x11b30: str      r5, [sp]
0x11b34: bl       #0x11968
0x11b38: movs     r4, r0
0x11b3c: str      r4, [sp, #0x34]
0x11b40: bne      #0x11b5c
0x11b44: ldr      r0, [pc, #0x29c]
0x11b48: mov      r2, r5
0x11b4c: mov      r1, r6
0x11b50: bl       #0x11110
0x11b54: mov      r4, #0
0x11b58: b        #0x11dc0
0x11b5c: ldr      r1, [sp, #0x14]
0x11b60: mov      r2, #0
0x11b64: mov      r0, r7
0x11b68: bl       #0x141f4
0x11b6c: mov      lr, #0x3a
0x11b70: mov      r3, #0x46
0x11b74: mov      r2, #0x4d
0x11b78: mov      r1, #0x44
0x11b7c: mov      r0, #0x31
0x11b80: strh     lr, [sp, #0x28]
0x11b84: mov      lr, #0
0x11b88: mov      r7, #0
0x11b8c: mov      r8, #0x80
0x11b90: mov      sb, #3
0x11b94: strh     r3, [sp, #0x20]
0x11b98: strh     r2, [sp, #0x22]
0x11b9c: strh     r1, [sp, #0x24]
0x11ba0: strh     r0, [sp, #0x26]
0x11ba4: mov      r3, #0
0x11ba8: mov      r2, #0
0x11bac: mov      r1, #0xc0000000
0x11bb0: add      r0, sp, #0x20
0x11bb4: str      lr, [sp, #8]
0x11bb8: strh     r7, [sp, #0x2a]
0x11bbc: str      r8, [sp, #4]
0x11bc0: str      sb, [sp]
0x11bc4: bl       #0x14174
0x11bc8: mov      r7, r0
0x11bcc: cmn      r7, #1
0x11bd0: mvneq    r4, #0
0x11bd4: str      r7, [sp, #0x14]
0x11bd8: beq      #0x11dc0
0x11bdc: ldr      r8, [sp, #0x10]
0x11be0: mvn      r3, #0xff000000
0x11be4: eor      r3, r3, #0xfe0000
0x11be8: add      r3, r8, r3
0x11bec: lsr      r3, r3, #0x11
0x11bf0: str      r3, [sp, #0x10]
0x11bf4: cmp      r3, #0
0x11bf8: mov      fp, #0
0x11bfc: ble      #0x11d78
0x11c00: mov      sb, sl
0x11c04: rsb      r3, sl, #1
0x11c08: str      sb, [sp, #0x18]
0x11c0c: str      r3, [sp, #0x50]
0x11c10: cmp      r8, #0x20000
0x11c14: ldr      r3, [sp, #0x38]
0x11c18: mov      sl, r8
0x11c1c: movgt    sl, #0x20000
0x11c20: mov      r2, sl
0x11c24: mov      r1, #1
0x11c28: add      r0, sp, #0x5c
0x11c2c: bl       #0x141e4
0x11c30: ldr      r3, [sp, #0x1c]
0x11c34: mov      r7, r0
0x11c38: cmp      r3, #0
0x11c3c: beq      #0x11c84
0x11c40: bics     r3, r7, #7
0x11c44: str      r3, [sp, #0x54]
0x11c48: mov      sb, #0
0x11c4c: beq      #0x11c80
0x11c50: ldr      r6, [sp, #0x1c]
0x11c54: mov      r4, r3
0x11c58: add      r5, sp, #0x5c
0x11c5c: add      r1, sb, r5
0x11c60: mov      r0, r6
0x11c64: bl       #0x118e8
0x11c68: add      sb, sb, #8
0x11c6c: cmp      sb, r4
0x11c70: blo      #0x11c5c
0x11c74: ldr      r4, [sp, #0x34]
0x11c78: ldr      r5, [sp, #0x2c]
0x11c7c: ldr      r6, [sp, #0x4c]
0x11c80: ldr      sb, [sp, #0x18]
0x11c84: cmp      r7, sl
0x11c88: bne      #0x11d9c
0x11c8c: cmp      r7, #0x20000
0x11c90: addlo    r3, sp, #0x5c
0x11c94: addlo    r0, r7, r3
0x11c98: rsblo    r2, r7, #0x20000
0x11c9c: movlo    r1, #0xff
0x11ca0: bllo     #0x141b4
0x11ca4: cmp      sb, #2
0x11ca8: blt      #0x11d5c
0x11cac: cmp      sb, #3
0x11cb0: beq      #0x11d5c
0x11cb4: mov      lr, #1
0x11cb8: ldr      r3, [sp, #0x50]
0x11cbc: str      lr, [sp, #0x40]
0x11cc0: ldr      lr, [sp, #0x10]
0x11cc4: ldr      r0, [pc, #0x118]
0x11cc8: add      r3, r3, sb
0x11ccc: mov      r2, r5
0x11cd0: mov      r1, r6
0x11cd4: str      lr, [sp]
0x11cd8: str      sb, [sp, #0x3c]
0x11cdc: bl       #0x11110
0x11ce0: ldr      r7, [sp, #0x14]
0x11ce4: ldr      r1, [pc, #0xf4]
0x11ce8: mov      sl, #0
0x11cec: mov      r0, r7
0x11cf0: mov      r3, #8
0x11cf4: add      r2, sp, #0x3c
0x11cf8: str      sl, [sp, #0xc]
0x11cfc: str      sl, [sp, #8]
0x11d00: str      sl, [sp, #4]
0x11d04: str      sl, [sp]
0x11d08: bl       #0x14164
0x11d0c: movs     r0, r0
0x11d10: beq      #0x11d94
0x11d14: mov      lr, #0x20000
0x11d18: str      lr, [sp, #0x40]
0x11d1c: add      lr, sp, #0x5c
0x11d20: ldr      r1, [pc, #0xb4]
0x11d24: str      lr, [sp, #0x44]
0x11d28: add      lr, sp, #0x58
0x11d2c: mov      r3, #0x10
0x11d30: add      r2, sp, #0x3c
0x11d34: mov      r0, r7
0x11d38: str      lr, [sp, #0x48]
0x11d3c: str      sb, [sp, #0x3c]
0x11d40: str      sl, [sp, #0xc]
0x11d44: str      sl, [sp, #8]
0x11d48: str      sl, [sp, #4]
0x11d4c: str      sl, [sp]
0x11d50: bl       #0x14164
0x11d54: movs     r0, r0
0x11d58: beq      #0x11d9c
0x11d5c: ldr      r3, [sp, #0x10]
0x11d60: add      fp, fp, #1
0x11d64: add      sb, sb, #1
0x11d68: cmp      fp, r3
0x11d6c: sub      r8, r8, #0x20000
0x11d70: str      sb, [sp, #0x18]
0x11d74: blt      #0x11c10
0x11d78: cmp      r4, #0
0x11d7c: beq      #0x11da0
0x11d80: ldr      r0, [pc, #0x50]
0x11d84: mov      r2, r5
0x11d88: mov      r1, r6
0x11d8c: bl       #0x11110
0x11d90: b        #0x11db8
0x11d94: mov      r4, #0
0x11d98: b        #0x11d78
0x11d9c: mov      r4, #0
0x11da0: ldr      r3, [sp, #0x30]
0x11da4: ldr      r0, [pc, #0x28]
0x11da8: mov      r2, r5
0x11dac: add      r3, fp, r3
0x11db0: mov      r1, r6
0x11db4: bl       #0x11110
0x11db8: ldr      r0, [sp, #0x14]
0x11dbc: bl       #0x14154
0x11dc0: mov      r0, r4
0x11dc4: mov      ip, #0x20000
0x11dc8: orr      ip, ip, #0x5c
0x11dcc: add      sp, sp, ip
0x11dd0: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x11dd4: muleq    r1, r4, r3
0x11dd8: andeq    r6, r1, r0, asr #7
0x11ddc: tsteq    r1, r4
0x11de0: tsteq    r1, ip
0x11de4: andeq    r6, r1, r8, ror #7
0x11de8: andeq    r6, r1, r8, lsl #8
0x11df0: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x11df4: sub      sp, sp, #0x250
0x11df8: mov      sb, r3
0x11dfc: mov      r8, r2
0x11e00: str      sb, [sp, #0x28]
0x11e04: str      r8, [sp, #0x1c]
0x11e08: mov      r5, r1
0x11e0c: mov      r4, r0
0x11e10: bl       #0x14224
0x11e14: ldr      sl, [sp, #0x274]
0x11e18: str      r0, [sp, #0x2c]
0x11e1c: add      lr, sp, #0x24
0x11e20: mov      r3, sb
0x11e24: add      r2, sp, #0x14
0x11e28: add      r1, sp, #0x10
0x11e2c: mov      r0, r8
0x11e30: str      sl, [sp]
0x11e34: str      lr, [sp, #4]
0x11e38: bl       #0x11968
0x11e3c: movs     r0, r0
0x11e40: bne      #0x11e5c
0x11e44: ldr      r0, [pc, #0x2e4]
0x11e48: mov      r2, sl
0x11e4c: mov      r1, sb
0x11e50: bl       #0x11110
0x11e54: mov      r5, #0
0x11e58: b        #0x120f8
0x11e5c: ldr      r1, [sp, #0x10]
0x11e60: mov      r2, #0
0x11e64: mov      r0, r8
0x11e68: bl       #0x141f4
0x11e6c: cmp      r4, #0
0x11e70: ldrne    r0, [pc, #0x2b4]
0x11e74: ldreq    r0, [pc, #0x2ac]
0x11e78: mov      r3, #4
0x11e7c: mov      r2, #3
0x11e80: mov      lr, #0
0x11e84: str      r3, [sp, #4]
0x11e88: str      r2, [sp]
0x11e8c: mov      r3, #0
0x11e90: mov      r2, #3
0x11e94: mov      r1, #0x80000000
0x11e98: str      lr, [sp, #8]
0x11e9c: bl       #0x14174
0x11ea0: mov      r3, r0
0x11ea4: str      r3, [sp, #0x10]
0x11ea8: cmn      r3, #1
0x11eac: bne      #0x11ed4
0x11eb0: bl       #0x14214
0x11eb4: cmp      r4, #0
0x11eb8: mov      r2, r0
0x11ebc: ldrne    r0, [pc, #0x260]
0x11ec0: movne    r1, #8
0x11ec4: bne      #0x11e50
0x11ec8: ldr      r0, [pc, #0x254]
0x11ecc: mov      r1, #1
0x11ed0: b        #0x11e50
0x11ed4: mov      r2, #0x1c
0x11ed8: mov      r1, #0
0x11edc: add      r0, sp, #0x34
0x11ee0: bl       #0x141b4
0x11ee4: ldr      r6, [sp, #0x14]
0x11ee8: add      r3, sp, #0x50
0x11eec: str      r3, [sp, #0x48]
0x11ef0: mov      r3, #0
0x11ef4: mov      r2, #1
0x11ef8: mov      r1, #1
0x11efc: mov      r0, #0
0x11f00: mov      lr, #0
0x11f04: mov      r4, #0x200
0x11f08: str      r5, [sp, #0x34]
0x11f0c: str      r3, [sp, #0x20]
0x11f10: str      r2, [sp, #0x38]
0x11f14: str      r1, [sp, #0x3c]
0x11f18: str      r0, [sp, #0x40]
0x11f1c: str      lr, [sp, #0x44]
0x11f20: str      r4, [sp, #0x4c]
0x11f24: mov      r5, #1
0x11f28: cmp      r6, #0
0x11f2c: beq      #0x120a4
0x11f30: mov      r3, #0
0x11f34: str      r3, [sp, #0x18]
0x11f38: mov      fp, r6
0x11f3c: cmp      fp, #0x200
0x11f40: mov      r7, fp
0x11f44: movgt    r7, #0x200
0x11f48: mov      r2, r7
0x11f4c: mov      r3, r8
0x11f50: mov      r1, #1
0x11f54: add      r0, sp, #0x50
0x11f58: bl       #0x141e4
0x11f5c: ldr      r3, [sp, #0x24]
0x11f60: mov      r4, r0
0x11f64: cmp      r3, #0
0x11f68: beq      #0x11fa8
0x11f6c: mov      r6, #0
0x11f70: bics     r8, r4, #7
0x11f74: beq      #0x11fa0
0x11f78: mov      sl, r3
0x11f7c: add      sb, sp, #0x50
0x11f80: add      r1, r6, sb
0x11f84: mov      r0, sl
0x11f88: bl       #0x118e8
0x11f8c: add      r6, r6, #8
0x11f90: cmp      r6, r8
0x11f94: blo      #0x11f80
0x11f98: ldr      sb, [sp, #0x28]
0x11f9c: ldr      sl, [sp, #0x274]
0x11fa0: ldr      r8, [sp, #0x1c]
0x11fa4: ldr      r6, [sp, #0x14]
0x11fa8: cmp      r4, r7
0x11fac: bne      #0x120a0
0x11fb0: cmp      r4, #0x200
0x11fb4: addlo    r3, sp, #0x50
0x11fb8: addlo    r0, r4, r3
0x11fbc: rsblo    r2, r4, #0x200
0x11fc0: movlo    r1, #0xff
0x11fc4: bllo     #0x141b4
0x11fc8: ldr      r0, [sp, #0x10]
0x11fcc: mov      r1, #0x7a000
0x11fd0: add      lr, sp, #0x30
0x11fd4: mov      r4, #0
0x11fd8: sub      r1, r1, #0x3f4
0x11fdc: mov      r3, #0x1c
0x11fe0: add      r2, sp, #0x34
0x11fe4: str      lr, [sp, #8]
0x11fe8: str      r4, [sp, #0xc]
0x11fec: str      r4, [sp, #4]
0x11ff0: str      r4, [sp]
0x11ff4: bl       #0x14164
0x11ff8: movs     r0, r0
0x11ffc: beq      #0x1208c
0x12000: ldr      r1, [sp, #0x40]
0x12004: cmp      r1, #0
0x12008: bne      #0x1207c
0x1200c: ldr      r3, [sp, #0x34]
0x12010: mov      r1, #0x100
0x12014: orr      r2, r1, #0xff
0x12018: tst      r3, r2
0x1201c: bne      #0x1204c
0x12020: ldr      r3, [pc, #0xf8]
0x12024: ldr      r1, [sp, #0x18]
0x12028: mov      r0, r6
0x1202c: mov      lr, pc
0x12030: ldr      pc, [r3]
0x12034: mov      r3, r0
0x12038: ldr      r0, [pc, #0xdc]
0x1203c: mov      r2, sl
0x12040: mov      r1, sb
0x12044: bl       #0x11110
0x12048: ldr      r3, [sp, #0x34]
0x1204c: add      r3, r3, #1
0x12050: ldr      r2, [sp, #0x20]
0x12054: str      r3, [sp, #0x34]
0x12058: ldr      r3, [sp, #0x18]
0x1205c: add      r2, r2, #0x200
0x12060: str      r2, [sp, #0x20]
0x12064: add      r3, r3, #0xc800
0x12068: str      r3, [sp, #0x18]
0x1206c: cmp      r2, r6
0x12070: sub      fp, fp, #0x200
0x12074: blo      #0x11f3c
0x12078: b        #0x120a4
0x1207c: ldr      r0, [pc, #0x94]
0x12080: bl       #0x11110
0x12084: mov      r5, #0
0x12088: b        #0x120f8
0x1208c: bl       #0x14214
0x12090: ldr      r1, [sp, #0x30]
0x12094: mov      r2, r0
0x12098: ldr      r0, [pc, #0x74]
0x1209c: b        #0x11e50
0x120a0: mov      r5, #0
0x120a4: bl       #0x14224
0x120a8: ldr      r2, [sp, #0x2c]
0x120ac: ldr      r3, [pc, #0x5c]
0x120b0: sub      r0, r0, r2
0x120b4: mov      lr, pc
0x120b8: ldr      pc, [r3]
0x120bc: ldr      lr, [pc, #0x48]
0x120c0: ldr      r3, [pc, #0x40]
0x120c4: mov      r2, #0
0x120c8: ldr      r4, [lr]
0x120cc: mov      lr, pc
0x120d0: mov      pc, r4
0x120d4: mov      r3, r0
0x120d8: ldr      r0, [pc, #0x24]
0x120dc: mov      lr, r1
0x120e0: mov      r2, sl
0x120e4: mov      r1, sb
0x120e8: str      lr, [sp]
0x120ec: bl       #0x11110
0x120f0: ldr      r0, [sp, #0x10]
0x120f4: bl       #0x14154
0x120f8: mov      r0, r5
0x120fc: add      sp, sp, #0x250
0x12100: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x12104: andeq    r6, r1, ip, lsl r4
0x12108: rscmi    r4, sp, r0, lsl #24
0x1210c: andeq    r7, r1, r8, asr #32
0x12110: andeq    r7, r1, r4, asr #32
0x12114: andeq    r6, r1, r0, ror r4
0x12118: andeq    r6, r1, ip, asr #8
0x1211c: andeq    r6, r1, ip, lsl #9
0x12120: andeq    r7, r1, r0, asr #32
0x12124: andeq    r6, r1, r4, lsr #9
0x12128: andeq    r6, r1, r0, asr #9
0x1212c: andeq    r6, r1, ip, asr #9
0x12130: andeq    r6, r1, r8, lsl #8
0x12134: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x12138: ldr      ip, [pc, #0x1fc]
0x1213c: add      sp, sp, ip
0x12140: mov      r5, r0
0x12144: ldr      r1, [pc, #0x1ec]
0x12148: bl       #0x141a4
0x1214c: movs     r6, r0
0x12150: ldreq    r0, [pc, #0x1dc]
0x12154: moveq    r1, r5
0x12158: bleq     #0x11110
0x1215c: mov      r2, #0
0x12160: mov      r1, #0x60000
0x12164: mov      r0, r6
0x12168: bl       #0x141f4
0x1216c: mov      lr, #0x3a
0x12170: mov      r3, #0x46
0x12174: mov      r2, #0x4d
0x12178: mov      r1, #0x44
0x1217c: mov      r0, #0x31
0x12180: strh     lr, [sp, #0x18]
0x12184: mov      lr, #0
0x12188: mov      r4, #0
0x1218c: mov      r7, #0x80
0x12190: mov      r8, #3
0x12194: strh     r3, [sp, #0x10]
0x12198: strh     r2, [sp, #0x12]
0x1219c: strh     r1, [sp, #0x14]
0x121a0: strh     r0, [sp, #0x16]
0x121a4: mov      r3, #0
0x121a8: mov      r2, #0
0x121ac: mov      r1, #0xc0000000
0x121b0: add      r0, sp, #0x10
0x121b4: str      lr, [sp, #8]
0x121b8: strh     r4, [sp, #0x1a]
0x121bc: str      r7, [sp, #4]
0x121c0: str      r8, [sp]
0x121c4: bl       #0x14174
0x121c8: mov      r8, r0
0x121cc: cmn      r8, #1
0x121d0: mvneq    r4, #0
0x121d4: beq      #0x1230c
0x121d8: mov      r3, #0x100
0x121dc: orr      sl, r3, #0xfd
0x121e0: mov      r7, #0
0x121e4: mov      r4, #1
0x121e8: add      sb, sp, #0x30
0x121ec: mov      r3, r6
0x121f0: mov      r2, #0x20000
0x121f4: mov      r1, #1
0x121f8: add      r0, sp, #0x30
0x121fc: bl       #0x141e4
0x12200: movs     r0, r0
0x12204: beq      #0x122d8
0x12208: cmp      r0, #0x20000
0x1220c: rsblo    r2, r0, #0x20000
0x12210: addlo    r0, r0, sb
0x12214: movlo    r1, #0xff
0x12218: bllo     #0x141b4
0x1221c: ldr      r0, [pc, #0x10c]
0x12220: add      sb, r7, #1
0x12224: mov      lr, #1
0x12228: add      fp, r7, #3
0x1222c: mov      r2, sb
0x12230: mov      r3, sl
0x12234: mov      r1, r5
0x12238: str      lr, [sp, #0x20]
0x1223c: str      fp, [sp, #0x1c]
0x12240: bl       #0x11110
0x12244: ldr      r1, [pc, #0xe0]
0x12248: mov      lr, #0
0x1224c: mov      r3, #8
0x12250: add      r2, sp, #0x1c
0x12254: mov      r0, r8
0x12258: str      lr, [sp, #0xc]
0x1225c: str      lr, [sp, #8]
0x12260: str      lr, [sp, #4]
0x12264: str      lr, [sp]
0x12268: bl       #0x14164
0x1226c: movs     r0, r0
0x12270: beq      #0x122d4
0x12274: mov      lr, #0x20000
0x12278: str      lr, [sp, #0x20]
0x1227c: add      lr, sp, #0x30
0x12280: ldr      r1, [pc, #0xa0]
0x12284: str      lr, [sp, #0x24]
0x12288: str      fp, [sp, #0x1c]
0x1228c: add      lr, sp, #0x2c
0x12290: mov      fp, #0
0x12294: mov      r3, #0x10
0x12298: add      r2, sp, #0x1c
0x1229c: mov      r0, r8
0x122a0: str      lr, [sp, #0x28]
0x122a4: str      fp, [sp, #0xc]
0x122a8: str      fp, [sp, #8]
0x122ac: str      fp, [sp, #4]
0x122b0: str      fp, [sp]
0x122b4: bl       #0x14164
0x122b8: movs     r0, r0
0x122bc: beq      #0x122d4
0x122c0: mov      r7, sb
0x122c4: cmp      sb, sl
0x122c8: add      sb, sp, #0x30
0x122cc: blt      #0x121ec
0x122d0: b        #0x122d8
0x122d4: mov      r4, #0
0x122d8: mov      r0, r8
0x122dc: bl       #0x14154
0x122e0: mov      r0, r6
0x122e4: bl       #0x14184
0x122e8: cmp      r4, #0
0x122ec: mov      r1, r5
0x122f0: beq      #0x12300
0x122f4: ldr      r0, [pc, #0x28]
0x122f8: bl       #0x11110
0x122fc: b        #0x1230c
0x12300: ldr      r0, [pc, #0x18]
0x12304: add      r2, r7, #3
0x12308: bl       #0x11110
0x1230c: mov      r0, r4
0x12310: mov      ip, #0x20000
0x12314: orr      ip, ip, #0x30
0x12318: add      sp, sp, ip
0x1231c: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x12320: ldrdeq   r6, r7, [r1], -r8
0x12324: andeq    r6, r1, r0, lsl #10
0x12328: tsteq    r1, r4
0x1232c: tsteq    r1, ip
0x12330: andeq    r6, r1, r4, lsr #10
0x12334: andeq    r6, r1, r0, asr #10
0x12338: andeq    r6, r1, r0, asr r5
0x12340: push     {r4, r5, r6, r7, r8, sb, sl, lr}
0x12344: ldr      ip, [pc, #0xa0]
0x12348: add      sp, sp, ip
0x1234c: mov      sl, r0
0x12350: mov      r3, #0x4300
0x12354: orr      r2, r3, #0x12
0x12358: add      r1, sp, #0x18
0x1235c: mov      r0, #2
0x12360: bl       #0x11290
0x12364: ldrb     lr, [sp, #0x6b]
0x12368: ldrb     r4, [sp, #0x6a]
0x1236c: ldrb     r5, [sp, #0x69]
0x12370: ldrb     r6, [sp, #0x68]
0x12374: ldrb     r7, [sp, #0x5d]
0x12378: ldrb     r8, [sp, #0x5c]
0x1237c: ldrb     r3, [sp, #0x5b]
0x12380: ldrb     r2, [sp, #0x5a]
0x12384: ldr      r1, [pc, #0x5c]
0x12388: mov      sb, r0
0x1238c: mov      r0, sl
0x12390: str      lr, [sp, #0x14]
0x12394: str      r4, [sp, #0x10]
0x12398: str      r5, [sp, #0xc]
0x1239c: str      r6, [sp, #8]
0x123a0: str      r7, [sp, #4]
0x123a4: str      r8, [sp]
0x123a8: bl       #0x14234
0x123ac: ldrb     r3, [sp, #0x5a]
0x123b0: and      r3, r3, #0xf0
0x123b4: cmp      r3, #0x30
0x123b8: bne      #0x123c4
0x123bc: cmp      sb, #0
0x123c0: bne      #0x123d4
0x123c4: ldr      r1, [pc, #0x18]
0x123c8: mov      r2, #0x13
0x123cc: mov      r0, sl
0x123d0: bl       #0x14244
0x123d4: mov      ip, #0x4300
0x123d8: orr      ip, ip, #0x2c
0x123dc: add      sp, sp, ip
0x123e0: pop      {r4, r5, r6, r7, r8, sb, sl, pc}
0x123e4: andeq    r6, r1, r4, asr r5
0x123e8: andeq    r6, r1, r8, ror #10
0x123f0: push     {r4, r5, r6, r7, lr}
0x123f4: sub      sp, sp, #8
0x123f8: mov      r7, r3
0x123fc: mov      r4, r2
0x12400: mov      r6, r1
0x12404: mov      r5, r0
0x12408: cmp      r4, #0x31
0x1240c: moveq    r0, #0
0x12410: addeq    sp, sp, #8
0x12414: popeq    {r4, r5, r6, r7, pc}
0x12418: mov      r2, #2
0x1241c: add      r1, sp, #4
0x12420: mov      r0, #1
0x12424: bl       #0x14564
0x12428: movs     r0, r0
0x1242c: bmi      #0x12524
0x12430: ldrh     r2, [sp, #4]
0x12434: mov      r3, #0xff00
0x12438: orr      r3, r3, #0xff
0x1243c: cmp      r2, r3
0x12440: bne      #0x124e8
0x12444: cmp      r5, #0x14
0x12448: ldreq    r0, [pc, #0xe0]
0x1244c: beq      #0x1245c
0x12450: cmp      r5, #0x18
0x12454: bne      #0x124e8
0x12458: ldr      r0, [pc, #0xcc]
0x1245c: mov      r1, r7
0x12460: bl       #0x14558
0x12464: movs     r0, r0
0x12468: bmi      #0x12524
0x1246c: mov      r3, #2
0x12470: mov      r2, #1
0x12474: strb     r3, [sp, #1]
0x12478: strb     r2, [sp, #2]
0x1247c: cmp      r6, #0x30
0x12480: beq      #0x124b4
0x12484: mov      r3, #0
0x12488: mov      r2, #1
0x1248c: add      r1, sp, #0
0x12490: mov      r0, #0xf
0x12494: strb     r3, [sp]
0x12498: bl       #0x1454c
0x1249c: tst      r4, #1
0x124a0: movne    r3, #1
0x124a4: strbne   r3, [sp, #1]
0x124a8: mov      r3, #0
0x124ac: strb     r3, [sp, #2]
0x124b0: b        #0x124c0
0x124b4: cmp      r4, #0x43
0x124b8: moveq    r3, #1
0x124bc: strbeq   r3, [sp, #1]
0x124c0: mov      r2, #1
0x124c4: add      r1, sp, #1
0x124c8: mov      r0, #0x3b
0x124cc: bl       #0x1454c
0x124d0: movs     r0, r0
0x124d4: bmi      #0x12524
0x124d8: mov      r2, #1
0x124dc: add      r1, sp, #2
0x124e0: mov      r0, #0x46
0x124e4: bl       #0x1454c
0x124e8: cmp      r0, #0
0x124ec: bmi      #0x12524
0x124f0: mov      r3, #3
0x124f4: mov      r2, #1
0x124f8: add      r1, sp, #0
0x124fc: mov      r0, #2
0x12500: strb     r3, [sp]
0x12504: bl       #0x1454c
0x12508: movs     r0, r0
0x1250c: movpl    r3, #0
0x12510: movpl    r2, #1
0x12514: addpl    r1, sp, #0
0x12518: movpl    r0, #0xf
0x1251c: strbpl   r3, [sp]
0x12520: blpl     #0x1454c
0x12524: add      sp, sp, #8
0x12528: pop      {r4, r5, r6, r7, pc}
0x1252c: andeq    r8, r1, r8, lsl r1
0x12530: strheq   r7, [r1], -r0
0x12534: push     {r4, r5, r6, lr}
0x12538: sub      sp, sp, #8
0x1253c: mov      r4, r1
0x12540: mov      r5, r0
0x12544: add      r6, r2, r2, lsl #2
0x12548: b        #0x12578
0x1254c: mov      r0, #1
0x12550: bl       #0x14264
0x12554: movs     r0, r0
0x12558: bpl      #0x1256c
0x1255c: add      r0, sp, #0
0x12560: bl       #0x14254
0x12564: movs     r0, r0
0x12568: bne      #0x1258c
0x1256c: mov      r0, #0xc8
0x12570: bl       #0x141c4
0x12574: sub      r6, r6, #1
0x12578: cmp      r6, #0
0x1257c: bgt      #0x1254c
0x12580: mov      r0, #0
0x12584: add      sp, sp, #8
0x12588: pop      {r4, r5, r6, pc}
0x1258c: cmp      r5, #0
0x12590: ldrne    r3, [sp, #4]
0x12594: mov      r0, #1
0x12598: strne    r3, [r5]
0x1259c: cmp      r4, #0
0x125a0: ldrne    r3, [sp]
0x125a4: strne    r3, [r4]
0x125a8: add      sp, sp, #8
0x125ac: pop      {r4, r5, r6, pc}
0x125b0: push     {r4, r5, r6, r7, r8, sb, sl, lr}
0x125b4: sub      sp, sp, #8
0x125b8: mov      r5, r1
0x125bc: mov      sb, r0
0x125c0: bl       #0x13e4c
0x125c4: mov      r8, r0
0x125c8: ldr      r0, [pc, #0xd8]
0x125cc: bl       #0x11110
0x125d0: ldr      sl, [pc, #0xcc]
0x125d4: mov      r4, #0
0x125d8: mov      r6, #0
0x125dc: cmp      r5, #0
0x125e0: ble      #0x1262c
0x125e4: mov      r7, sb
0x125e8: ldr      r0, [r7]
0x125ec: bl       #0x14274
0x125f0: ldr      r3, [r8, #0xc]
0x125f4: ldr      r2, [r7]
0x125f8: str      sl, [sp]
0x125fc: sub      r3, r3, r0
0x12600: subs     r3, r3, #4
0x12604: movmi    r3, #0
0x12608: cmp      r4, r6
0x1260c: ldreq    r1, [pc, #0x8c]
0x12610: ldrne    r1, [pc, #0x84]
0x12614: ldr      r0, [pc, #0x7c]
0x12618: bl       #0x11110
0x1261c: add      r6, r6, #1
0x12620: cmp      r6, r5
0x12624: add      r7, r7, #4
0x12628: blt      #0x125e8
0x1262c: mov      r2, #0xa
0x12630: mov      r1, #0
0x12634: add      r0, sp, #4
0x12638: bl       #0x12534
0x1263c: movs     r0, r0
0x12640: beq      #0x12680
0x12644: mov      r0, #0xfa
0x12648: bl       #0x141c4
0x1264c: ldr      r3, [r8, #0x10]
0x12650: ldr      r2, [sp, #4]
0x12654: mov      r0, r5
0x12658: add      r3, r3, r3, lsr #31
0x1265c: cmp      r2, r3, asr #1
0x12660: addgt    r4, r4, #1
0x12664: suble    r4, r4, #1
0x12668: cmp      r4, r5
0x1266c: movge    r4, #0
0x12670: cmp      r4, #0
0x12674: submi    r4, r5, #1
0x12678: bl       #0x14114
0x1267c: b        #0x125d8
0x12680: ldr      r0, [pc, #0xc]
0x12684: bl       #0x11110
0x12688: mov      r0, r4
0x1268c: add      sp, sp, #8
0x12690: pop      {r4, r5, r6, r7, r8, sb, sl, pc}
0x12694: muleq    r1, r0, r5
0x12698: andeq    r6, r1, r0, asr #32
0x1269c: muleq    r1, r8, r5
0x126a0: muleq    r1, ip, r5
0x126a4: muleq    r1, r4, r5
0x126a8: andeq    r6, r1, r0, lsr #11
0x126ac: push     {r4, r5, lr}
0x126b0: sub      sp, sp, #0x20000
0x126b4: mov      r4, r1
0x126b8: mov      r5, r0
0x126bc: mov      r2, #0x20000
0x126c0: add      r1, sp, #0
0x126c4: mov      r0, #2
0x126c8: bl       #0x11290
0x126cc: cmp      r0, #0
0x126d0: movle    r0, #0
0x126d4: addle    sp, sp, #0x20000
0x126d8: pople    {r4, r5, pc}
0x126dc: add      lr, sp, #0x8000
0x126e0: ldr      lr, [lr, #0x20]
0x126e4: lsr      r3, lr, #8
0x126e8: lsr      r2, lr, #0x10
0x126ec: lsr      r1, lr, #0x18
0x126f0: add      r0, sp, #0x8000
0x126f4: ldr      r0, [r0, #0x30]
0x126f8: strb     r3, [r5, #1]
0x126fc: strb     r2, [r5, #2]
0x12700: strb     r1, [r5, #3]
0x12704: lsr      r3, r0, #8
0x12708: lsr      r2, r0, #0x10
0x1270c: lsr      r1, r0, #0x18
0x12710: strb     lr, [r5]
0x12714: strb     r0, [r4]
0x12718: strb     r3, [r4, #1]
0x1271c: strb     r2, [r4, #2]
0x12720: strb     r1, [r4, #3]
0x12724: mov      r0, #1
0x12728: add      sp, sp, #0x20000
0x1272c: pop      {r4, r5, pc}
0x12730: push     {r4, r5, r6, r7, r8, lr}
0x12734: sub      sp, sp, #0x208
0x12738: mov      r5, r0
0x1273c: mov      r1, #0x5c
0x12740: add      r0, r5, #2
0x12744: bl       #0x14294
0x12748: movs     r0, r0
0x1274c: beq      #0x127ac
0x12750: mov      r1, #0x5c
0x12754: add      r0, r0, #2
0x12758: bl       #0x14294
0x1275c: movs     r7, r0
0x12760: beq      #0x127ac
0x12764: add      r6, sp, #0
0x12768: mov      r8, #0
0x1276c: sub      r3, r7, r5
0x12770: asr      r4, r3, #1
0x12774: lsl      r2, r4, #1
0x12778: mov      r1, r5
0x1277c: add      r0, sp, #0
0x12780: bl       #0x14244
0x12784: add      r3, r6, r4, lsl #1
0x12788: mov      r1, #0
0x1278c: add      r0, sp, #0
0x12790: strh     r8, [r3]
0x12794: bl       #0x14284
0x12798: mov      r1, #0x5c
0x1279c: add      r0, r7, #2
0x127a0: bl       #0x14294
0x127a4: movs     r7, r0
0x127a8: bne      #0x1276c
0x127ac: add      sp, sp, #0x208
0x127b0: pop      {r4, r5, r6, r7, r8, pc}
0x127b4: push     {r4, r5, r6, lr}
0x127b8: sub      sp, sp, #8
0x127bc: movs     r0, r0
0x127c0: ldreq    r0, [pc, #0x110]
0x127c4: ldr      r1, [pc, #0x108]
0x127c8: mvn      r4, #0
0x127cc: bl       #0x141a4
0x127d0: movs     r5, r0
0x127d4: beq      #0x128c4
0x127d8: mov      r2, #0
0x127dc: mov      r1, #0x184
0x127e0: mov      r0, r5
0x127e4: bl       #0x141f4
0x127e8: mov      r3, r5
0x127ec: mov      r2, #8
0x127f0: mov      r1, #1
0x127f4: add      r0, sp, #0
0x127f8: bl       #0x141e4
0x127fc: cmp      r0, #8
0x12800: bne      #0x128bc
0x12804: ldrb     r2, [sp, #1]
0x12808: ldrsb    r3, [sp]
0x1280c: ldrb     r0, [sp, #5]
0x12810: ldrsb    r1, [sp, #4]
0x12814: orr      r4, r2, r3, lsl #8
0x12818: ldr      r2, [pc, #0xb0]
0x1281c: orr      r0, r0, r1, lsl #8
0x12820: smull    lr, r3, r4, r2
0x12824: smull    r1, r2, r0, r2
0x12828: add      r3, r3, r4
0x1282c: asr      r3, r3, #5
0x12830: add      r2, r2, r0
0x12834: add      r6, r3, r3, lsr #31
0x12838: asr      r3, r2, #5
0x1283c: add      r3, r3, r3, lsr #31
0x12840: cmp      r6, #0x2d
0x12844: ble      #0x12880
0x12848: cmn      r3, #0x14
0x1284c: movlt    r4, #0x20
0x12850: blt      #0x128bc
0x12854: cmp      r3, #4
0x12858: movlt    r4, #0x30
0x1285c: blt      #0x128bc
0x12860: cmp      r3, #0x3c
0x12864: movlt    r4, #0x40
0x12868: blt      #0x128bc
0x1286c: cmp      r3, #0x78
0x12870: movlt    r4, #0x50
0x12874: blt      #0x128bc
0x12878: mov      r4, #0x10
0x1287c: b        #0x128bc
0x12880: cmp      r6, #0x25
0x12884: blt      #0x1289c
0x12888: cmp      r3, #0
0x1288c: movmi    r4, #0x21
0x12890: bmi      #0x128bc
0x12894: mov      r4, #0x62
0x12898: b        #0x128bc
0x1289c: cmp      r6, #0
0x128a0: bgt      #0x128b8
0x128a4: cmp      r3, #0x64
0x128a8: movlt    r4, #0x63
0x128ac: blt      #0x128bc
0x128b0: mov      r4, #0x70
0x128b4: b        #0x128bc
0x128b8: mov      r4, #0x60
0x128bc: mov      r0, r5
0x128c0: bl       #0x14184
0x128c4: mov      r0, r4
0x128c8: add      sp, sp, #8
0x128cc: pop      {r4, r5, r6, pc}
0x128d0: stmhi    r8, {r0, r3, r7, fp, pc}
0x128d4: andeq    r6, r1, r0, asr r5
0x128d8: ldrdeq   r6, r7, [r1], -ip
0x128dc: push     {r4, r5, r6, r7, r8, sb, lr}
0x128e0: mov      sb, r3
0x128e4: mov      r6, r0
0x128e8: ldr      r7, [pc, #0x88]
0x128ec: mov      r5, #0
0x128f0: mov      r0, #0
0x128f4: ldr      lr, [r7, #0xc]
0x128f8: cmp      lr, #0
0x128fc: beq      #0x12974
0x12900: ldr      r8, [sp, #0x1c]
0x12904: mov      r4, #0
0x12908: mov      lr, r7
0x1290c: ldr      r4, [r4, r7]
0x12910: cmn      r4, #1
0x12914: beq      #0x12920
0x12918: cmp      r1, r4
0x1291c: bne      #0x12958
0x12920: ldr      r3, [lr, #4]
0x12924: cmn      r3, #1
0x12928: beq      #0x12934
0x1292c: cmp      r2, r3
0x12930: bne      #0x12958
0x12934: ldr      r3, [lr, #8]
0x12938: cmn      r3, #1
0x1293c: beq      #0x12948
0x12940: cmp      sb, r3
0x12944: bne      #0x12958
0x12948: ldr      r3, [lr, #0x10]
0x1294c: tst      r3, r8
0x12950: strne    r5, [r6], #4
0x12954: addne    r0, r0, #1
0x12958: add      r5, r5, #1
0x1295c: add      r3, r5, r5, lsl #2
0x12960: lsl      r4, r3, #2
0x12964: add      lr, r4, r7
0x12968: ldr      r3, [lr, #0xc]
0x1296c: cmp      r3, #0
0x12970: bne      #0x1290c
0x12974: pop      {r4, r5, r6, r7, r8, sb, pc}
0x12978: andeq    sb, r1, r8, asr #24
0x1297c: push     {r4, r5, lr}
0x12980: sub      sp, sp, #4
0x12984: mov      r4, r2
0x12988: movs     r1, r1
0x1298c: mov      r5, r0
0x12990: beq      #0x12ab0
0x12994: ldr      r3, [r4, #0xc]
0x12998: ldr      r2, [pc, #0x138]
0x1299c: mov      r1, r5
0x129a0: mov      r0, #0xc
0x129a4: bl       #0x11aec
0x129a8: movs     r1, r0
0x129ac: beq      #0x12ab0
0x129b0: ldr      r3, [r4, #0x10]
0x129b4: ldr      r2, [pc, #0x118]
0x129b8: mov      r1, r5
0x129bc: mov      r0, #0xd
0x129c0: bl       #0x11aec
0x129c4: movs     r1, r0
0x129c8: beq      #0x12ab0
0x129cc: ldr      r3, [r4, #0x14]
0x129d0: ldr      r2, [pc, #0xf8]
0x129d4: mov      r1, #0x100
0x129d8: orr      r0, r1, #0x57
0x129dc: mov      r1, r5
0x129e0: bl       #0x11aec
0x129e4: movs     r1, r0
0x129e8: beq      #0x12ab0
0x129ec: ldr      r3, [r4]
0x129f0: ldr      r2, [pc, #0xd4]
0x129f4: mov      r1, r5
0x129f8: mov      r0, #0xe
0x129fc: bl       #0x11aec
0x12a00: movs     r1, r0
0x12a04: beq      #0x12ab0
0x12a08: ldr      r3, [r4, #4]
0x12a0c: ldr      r2, [pc, #0xb0]
0x12a10: mov      r1, r5
0x12a14: mov      r0, #0x56
0x12a18: bl       #0x11aec
0x12a1c: movs     r1, r0
0x12a20: beq      #0x12ab0
0x12a24: ldr      r3, [r4, #0x18]
0x12a28: ldr      r2, [pc, #0x98]
0x12a2c: mov      r1, #0x100
0x12a30: orr      r0, r1, #0x7f
0x12a34: mov      r1, r5
0x12a38: bl       #0x11aec
0x12a3c: movs     r1, r0
0x12a40: beq      #0x12ab0
0x12a44: ldr      r1, [r4, #4]
0x12a48: ldr      r3, [pc, #0x74]
0x12a4c: mov      r2, r5
0x12a50: str      r1, [sp]
0x12a54: mov      r1, #0x26800
0x12a58: mov      r0, #0
0x12a5c: bl       #0x11df0
0x12a60: movs     r1, r0
0x12a64: beq      #0x12ab0
0x12a68: ldr      r1, [r4, #8]
0x12a6c: ldr      r3, [pc, #0x4c]
0x12a70: mov      r2, r5
0x12a74: str      r1, [sp]
0x12a78: mov      r1, #0x10000
0x12a7c: mov      r0, #0
0x12a80: bl       #0x11df0
0x12a84: movs     r1, r0
0x12a88: beq      #0x12ab0
0x12a8c: ldr      r2, [r4, #0x1c]
0x12a90: ldr      r3, [pc, #0x24]
0x12a94: mov      r1, #0xc3000
0x12a98: str      r2, [sp]
0x12a9c: mov      r2, r5
0x12aa0: orr      r1, r1, #0x800
0x12aa4: mov      r0, #0
0x12aa8: bl       #0x11df0
0x12aac: mov      r1, r0
0x12ab0: mov      r0, r1
0x12ab4: add      sp, sp, #4
0x12ab8: pop      {r4, r5, pc}
0x12abc: andeq    r6, r1, ip, lsl r6
0x12ac0: andeq    r6, r1, r4, lsr #12
0x12ac4: andeq    r6, r1, r0, lsr r6
0x12ac8: andeq    r6, r1, r8, lsr #12
0x12acc: andeq    r6, r1, r4, lsr r6
0x12ad0: andeq    r6, r1, r8, lsr r6
0x12ad4: andeq    r6, r1, ip, lsr r6
0x12ad8: andeq    r6, r1, r0, asr #12
0x12adc: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x12ae0: sub      sp, sp, #0x100
0x12ae4: mov      r6, r2
0x12ae8: mov      r7, r0
0x12aec: str      r6, [sp, #0x18]
0x12af0: str      r7, [sp, #0x1c]
0x12af4: mov      r5, r3
0x12af8: str      r1, [sp, #0xc]
0x12afc: ldr      sb, [sp, #0x128]
0x12b00: ldr      sl, [sp, #0x124]
0x12b04: ldr      r4, [pc, #0x4f4]
0x12b08: mov      r3, #0
0x12b0c: str      r3, [sb]
0x12b10: str      r3, [sl]
0x12b14: ldr      lr, [r4]
0x12b18: mov      fp, #0
0x12b1c: cmp      lr, #0
0x12b20: beq      #0x12b60
0x12b24: mov      lr, r4
0x12b28: ldr      r2, [lr]
0x12b2c: ldr      r1, [pc, #0x4c8]
0x12b30: add      r0, sp, #0x20
0x12b34: bl       #0x14234
0x12b38: ldr      r1, [pc, #0x4b8]
0x12b3c: add      r0, sp, #0x20
0x12b40: bl       #0x141a4
0x12b44: movs     r8, r0
0x12b48: bne      #0x12b78
0x12b4c: add      fp, fp, #1
0x12b50: mov      lr, r4
0x12b54: ldr      r3, [lr, fp, lsl #3]!
0x12b58: cmp      r3, #0
0x12b5c: bne      #0x12b28
0x12b60: ldr      r0, [pc, #0x48c]
0x12b64: bl       #0x11110
0x12b68: mov      r4, #0
0x12b6c: mov      r0, r4
0x12b70: add      sp, sp, #0x100
0x12b74: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x12b78: ldr      r0, [pc, #0x470]
0x12b7c: bl       #0x11110
0x12b80: add      r3, r4, fp, lsl #3
0x12b84: ldr      r1, [r3, #4]
0x12b88: ldr      r0, [pc, #0x45c]
0x12b8c: bl       #0x11110
0x12b90: mov      r0, #0
0x12b94: bl       #0x127b4
0x12b98: mov      r4, r0
0x12b9c: cmp      r5, #0xa0
0x12ba0: cmpeq    r4, #0x30
0x12ba4: moveq    r4, #0xa0
0x12ba8: cmp      r4, #0x40
0x12bac: bgt      #0x12bfc
0x12bb0: beq      #0x12bf4
0x12bb4: cmp      r4, #0x10
0x12bb8: beq      #0x12bec
0x12bbc: cmp      r4, #0x20
0x12bc0: beq      #0x12be4
0x12bc4: cmp      r4, #0x21
0x12bc8: beq      #0x12bdc
0x12bcc: cmp      r4, #0x30
0x12bd0: bne      #0x12c1c
0x12bd4: mov      r5, #4
0x12bd8: b        #0x12c40
0x12bdc: mov      r5, #0x40
0x12be0: b        #0x12c40
0x12be4: mov      r5, #2
0x12be8: b        #0x12c40
0x12bec: mov      r5, #1
0x12bf0: b        #0x12c40
0x12bf4: mov      r5, #8
0x12bf8: b        #0x12c40
0x12bfc: cmp      r4, #0x62
0x12c00: beq      #0x12c3c
0x12c04: cmp      r4, #0x63
0x12c08: beq      #0x12c34
0x12c0c: cmp      r4, #0x70
0x12c10: beq      #0x12c2c
0x12c14: cmp      r4, #0xa0
0x12c18: beq      #0x12c24
0x12c1c: mvn      r5, #0
0x12c20: b        #0x12c40
0x12c24: mov      r5, #0x100
0x12c28: b        #0x12c40
0x12c2c: mov      r5, #0x10
0x12c30: b        #0x12c40
0x12c34: mov      r5, #0x80
0x12c38: b        #0x12c40
0x12c3c: mov      r5, #0x20
0x12c40: ldr      r0, [pc, #0x3a0]
0x12c44: bl       #0x142c4
0x12c48: add      lr, sp, #8
0x12c4c: ldr      r3, [pc, #0x390]
0x12c50: str      lr, [sp, #4]
0x12c54: mov      lr, #0
0x12c58: cmn      r0, #1
0x12c5c: add      r2, sp, #0x14
0x12c60: add      r1, sp, #0x10
0x12c64: mov      r0, r8
0x12c68: str      lr, [sp]
0x12c6c: orrne    r5, r5, #0x8000
0x12c70: bl       #0x11968
0x12c74: movs     r0, r0
0x12c78: beq      #0x12d04
0x12c7c: ldr      r0, [sp, #0x14]
0x12c80: bl       #0x141d4
0x12c84: movs     r7, r0
0x12c88: beq      #0x12d00
0x12c8c: ldr      r1, [sp, #0x10]
0x12c90: mov      r2, #0
0x12c94: mov      r0, r8
0x12c98: bl       #0x141f4
0x12c9c: ldr      r2, [sp, #0x14]
0x12ca0: mov      r3, r8
0x12ca4: mov      r1, #1
0x12ca8: mov      r0, r7
0x12cac: bl       #0x141e4
0x12cb0: ldr      sl, [sp, #8]
0x12cb4: cmp      sl, #0
0x12cb8: beq      #0x12ce8
0x12cbc: bics     sb, r0, #7
0x12cc0: mov      r6, #0
0x12cc4: beq      #0x12ce0
0x12cc8: add      r1, r6, r7
0x12ccc: mov      r0, sl
0x12cd0: bl       #0x118e8
0x12cd4: add      r6, r6, #8
0x12cd8: cmp      r6, sb
0x12cdc: blo      #0x12cc8
0x12ce0: ldr      sb, [sp, #0x128]
0x12ce4: ldr      r6, [sp, #0x18]
0x12ce8: ldr      r0, [pc, #0x2f0]
0x12cec: mov      r1, r7
0x12cf0: bl       #0x11110
0x12cf4: mov      r0, r7
0x12cf8: bl       #0x142b4
0x12cfc: ldr      sl, [sp, #0x124]
0x12d00: ldr      r7, [sp, #0x1c]
0x12d04: cmp      r4, #0x40
0x12d08: bgt      #0x12d58
0x12d0c: beq      #0x12d50
0x12d10: cmp      r4, #0x10
0x12d14: beq      #0x12d48
0x12d18: cmp      r4, #0x20
0x12d1c: beq      #0x12d40
0x12d20: cmp      r4, #0x21
0x12d24: beq      #0x12d38
0x12d28: cmp      r4, #0x30
0x12d2c: bne      #0x12d78
0x12d30: ldr      r1, [pc, #0x2a4]
0x12d34: b        #0x12d9c
0x12d38: ldr      r1, [pc, #0x298]
0x12d3c: b        #0x12d9c
0x12d40: ldr      r1, [pc, #0x28c]
0x12d44: b        #0x12d9c
0x12d48: ldr      r1, [pc, #0x280]
0x12d4c: b        #0x12d9c
0x12d50: ldr      r1, [pc, #0x274]
0x12d54: b        #0x12d9c
0x12d58: cmp      r4, #0x62
0x12d5c: beq      #0x12d98
0x12d60: cmp      r4, #0x63
0x12d64: beq      #0x12d90
0x12d68: cmp      r4, #0x70
0x12d6c: beq      #0x12d88
0x12d70: cmp      r4, #0xa0
0x12d74: beq      #0x12d80
0x12d78: ldr      r1, [pc, #0x248]
0x12d7c: b        #0x12d9c
0x12d80: ldr      r1, [pc, #0x23c]
0x12d84: b        #0x12d9c
0x12d88: ldr      r1, [pc, #0x230]
0x12d8c: b        #0x12d9c
0x12d90: ldr      r1, [pc, #0x224]
0x12d94: b        #0x12d9c
0x12d98: ldr      r1, [pc, #0x218]
0x12d9c: ldr      r0, [pc, #0x210]
0x12da0: mov      r2, r4
0x12da4: bl       #0x11110
0x12da8: mov      r1, #0xf
0x12dac: cmp      r6, #0x30
0x12db0: beq      #0x12dcc
0x12db4: cmp      r6, #0x31
0x12db8: beq      #0x12dcc
0x12dbc: cmp      r7, #0x14
0x12dc0: beq      #0x12dd0
0x12dc4: mov      r1, #8
0x12dc8: b        #0x12dd0
0x12dcc: mov      r1, #0xa
0x12dd0: ldr      r0, [pc, #0x1d8]
0x12dd4: bl       #0x11110
0x12dd8: ldr      r0, [pc, #0x1cc]
0x12ddc: bl       #0x142a4
0x12de0: ldr      r0, [pc, #0x1c0]
0x12de4: bl       #0x142a4
0x12de8: ldr      r0, [pc, #0x1bc]
0x12dec: bl       #0x12730
0x12df0: ldr      r0, [pc, #0x1b0]
0x12df4: bl       #0x12730
0x12df8: ldr      r2, [sp, #0xc]
0x12dfc: mov      r3, r6
0x12e00: mov      r1, r7
0x12e04: add      r0, sp, #0x80
0x12e08: str      r5, [sp]
0x12e0c: bl       #0x128dc
0x12e10: movs     r0, r0
0x12e14: beq      #0x12ebc
0x12e18: ldr      r3, [sp, #0x80]
0x12e1c: ldr      r4, [pc, #0x180]
0x12e20: cmp      r0, #1
0x12e24: ble      #0x12e70
0x12e28: mov      r1, #0
0x12e2c: cmp      r0, #0
0x12e30: ble      #0x12e60
0x12e34: add      r2, sp, #0x80
0x12e38: add      lr, sp, #0x40
0x12e3c: ldr      r3, [r2, r1, lsl #2]
0x12e40: add      r3, r3, r3, lsl #2
0x12e44: add      r3, r4, r3, lsl #2
0x12e48: ldr      r3, [r3, #0xc]
0x12e4c: ldr      r3, [r3, #0x28]
0x12e50: str      r3, [lr, r1, lsl #2]
0x12e54: add      r1, r1, #1
0x12e58: cmp      r1, r0
0x12e5c: blt      #0x12e3c
0x12e60: add      r0, sp, #0x40
0x12e64: bl       #0x125b0
0x12e68: add      r3, sp, #0x80
0x12e6c: ldr      r3, [r3, r0, lsl #2]
0x12e70: add      r3, r3, r3, lsl #2
0x12e74: add      r5, r4, r3, lsl #2
0x12e78: ldr      r3, [r5, #0xc]
0x12e7c: ldr      r0, [pc, #0x11c]
0x12e80: ldr      r1, [r3, #0x28]
0x12e84: bl       #0x11110
0x12e88: ldr      r2, [r5, #0xc]
0x12e8c: mov      r1, #1
0x12e90: mov      r0, r8
0x12e94: bl       #0x1297c
0x12e98: movs     r4, r0
0x12e9c: beq      #0x12f34
0x12ea0: ldr      r3, [r5, #0xc]
0x12ea4: ldr      r3, [r3, #0x20]
0x12ea8: str      r3, [sl]
0x12eac: ldr      r3, [r5, #0xc]
0x12eb0: ldr      r3, [r3, #0x24]
0x12eb4: str      r3, [sb]
0x12eb8: b        #0x12ec8
0x12ebc: ldr      r0, [pc, #0xd8]
0x12ec0: bl       #0x11110
0x12ec4: mov      r4, #0
0x12ec8: cmp      r4, #0
0x12ecc: beq      #0x12f34
0x12ed0: ldr      r2, [pc, #0xc0]
0x12ed4: mov      r3, #0
0x12ed8: mov      r1, r8
0x12edc: mov      r0, #0xb
0x12ee0: bl       #0x11aec
0x12ee4: movs     r4, r0
0x12ee8: beq      #0x12f34
0x12eec: ldr      r3, [pc, #0xa0]
0x12ef0: add      lr, sp, #0xc
0x12ef4: mov      r5, #0
0x12ef8: add      r2, sp, #8
0x12efc: add      r1, sp, #0x10
0x12f00: mov      r0, r8
0x12f04: str      lr, [sp, #4]
0x12f08: str      r5, [sp]
0x12f0c: bl       #0x11968
0x12f10: movs     r0, r0
0x12f14: beq      #0x12f34
0x12f18: ldr      r3, [pc, #0x74]
0x12f1c: mov      r2, r8
0x12f20: mov      r1, #0xc1000
0x12f24: mov      r0, #0
0x12f28: str      r5, [sp]
0x12f2c: bl       #0x11df0
0x12f30: mov      r4, r0
0x12f34: cmp      fp, #0
0x12f38: bne      #0x12f84
0x12f3c: ldr      r3, [pc, #0x4c]
0x12f40: add      lr, sp, #0xc
0x12f44: mov      r5, #0x8000
0x12f48: add      r2, sp, #8
0x12f4c: add      r1, sp, #0x10
0x12f50: mov      r0, r8
0x12f54: str      lr, [sp, #4]
0x12f58: str      r5, [sp]
0x12f5c: bl       #0x11968
0x12f60: movs     r0, r0
0x12f64: beq      #0x12f84
0x12f68: ldr      r3, [pc, #0x20]
0x12f6c: mov      r2, r8
0x12f70: mov      r1, #0xa3000
0x12f74: mov      r0, #0
0x12f78: str      r5, [sp]
0x12f7c: bl       #0x11df0
0x12f80: mov      r4, r0
0x12f84: mov      r0, r8
0x12f88: bl       #0x14184
0x12f8c: b        #0x12b6c
0x12f90: andeq    r6, r1, r4, asr #12
0x12f94: andeq    r6, r1, ip, asr #12
0x12f98: andeq    r6, r1, r4, asr r6
0x12f9c: andeq    r6, r1, ip, asr r6
0x12fa0: andeq    r6, r1, r4, ror r6
0x12fa4: andeq    sb, r1, r8, asr #24
0x12fa8: andeq    r6, r1, r0, lsl r7
0x12fac: andeq    r6, r1, r0, asr #13
0x12fb0: andeq    r6, r1, r8, lsl #13
0x12fb4: andeq    r6, r1, r0, ror #14
0x12fb8: strdeq   r6, r7, [r1], -r4
0x12fbc: strdeq   r6, r7, [r1], -r8
0x12fc0: strdeq   r6, r7, [r1], -ip
0x12fc4: andeq    r6, r1, r0, lsl #12
0x12fc8: andeq    r6, r1, r4, lsl #12
0x12fcc: andeq    r6, r1, r8, lsl #12
0x12fd0: andeq    r6, r1, ip, lsl #12
0x12fd4: andeq    r6, r1, r0, lsl r6
0x12fd8: andeq    r6, r1, r4, lsl r6
0x12fdc: andeq    r6, r1, r8, lsl r6
0x12fe0: andeq    r6, r1, r4, ror r7
0x12fe4: andeq    r6, r1, r0, lsl #15
0x12fe8: andeq    r6, r1, r8, lsl #15
0x12fec: andeq    r6, r1, ip, lsr #15
0x12ff0: muleq    r1, r0, r5
0x12ff4: andeq    r6, r1, r8, asr #15
0x12ff8: andeq    r6, r1, r0, asr r5
0x12ffc: andeq    r6, r1, r0, ror #15
0x13000: andeq    sl, r1, r0, asr #8
0x13004: push     {r4, r5, r6, r7, r8, lr}
0x13008: ldr      ip, [pc, #0x1bc]
0x1300c: add      sp, sp, ip
0x13010: mov      r5, r1
0x13014: mov      r4, r0
0x13018: mov      r2, #0x20000
0x1301c: add      r1, sp, #4
0x13020: mov      r0, #2
0x13024: bl       #0x11290
0x13028: cmp      r0, #0
0x1302c: movle    r0, #0
0x13030: ble      #0x1311c
0x13034: cmp      r4, #0
0x13038: bne      #0x1312c
0x1303c: ldrb     r3, [sp, #0x2c]
0x13040: cmp      r3, #0xff
0x13044: ldrne    r3, [sp, #0x2c]
0x13048: movne    r2, #0xff
0x1304c: strbne   r2, [sp, #0x2c]
0x13050: strbne   r2, [sp, #0x2d]
0x13054: strne    r3, [sp, #0x24]
0x13058: ldrb     lr, [sp, #0x27]
0x1305c: ldrb     r6, [sp, #0x26]
0x13060: ldrb     r7, [sp, #0x25]
0x13064: ldrb     r8, [sp, #0x24]
0x13068: strbne   r2, [sp, #0x2e]
0x1306c: strbne   r2, [sp, #0x2f]
0x13070: ldr      r3, [sp, #0x24]
0x13074: str      r3, [sp, #0x34]
0x13078: ldr      r0, [pc, #0x148]
0x1307c: mov      r3, r6
0x13080: mov      r2, r7
0x13084: mov      r1, r8
0x13088: str      lr, [sp]
0x1308c: bl       #0x11110
0x13090: ldrb     lr, [sp, #0x37]
0x13094: ldrb     r3, [sp, #0x36]
0x13098: ldrb     r2, [sp, #0x35]
0x1309c: ldrb     r1, [sp, #0x34]
0x130a0: ldr      r0, [pc, #0x11c]
0x130a4: str      lr, [sp]
0x130a8: bl       #0x11110
0x130ac: add      r3, sp, #0x8000
0x130b0: ldr      r3, [r3, #0xa4]
0x130b4: mov      r2, #0
0x130b8: strb     r2, [sp, #0x187]
0x130bc: str      r3, [sp, #0xa4]
0x130c0: mov      r3, #0x4300
0x130c4: orr      r2, r3, #0x10
0x130c8: mov      r4, #0
0x130cc: mov      r5, #0
0x130d0: add      r1, sp, #4
0x130d4: ldrb     r3, [r4, r1]
0x130d8: add      r4, r4, #1
0x130dc: cmp      r4, r2
0x130e0: add      r3, r3, r5
0x130e4: lsl      r5, r3, #0x10
0x130e8: lsr      r5, r5, #0x10
0x130ec: blt      #0x130d4
0x130f0: add      r3, sp, #4
0x130f4: add      r2, r4, r3
0x130f8: lsr      r3, r5, #8
0x130fc: strb     r3, [r2, #1]
0x13100: add      lr, sp, #4
0x13104: mov      r3, #0x20000
0x13108: add      r2, sp, #4
0x1310c: mov      r1, #1
0x13110: mov      r0, #2
0x13114: strb     r5, [r4, lr]
0x13118: bl       #0x11170
0x1311c: mov      ip, #0x20000
0x13120: orr      ip, ip, #4
0x13124: add      sp, sp, ip
0x13128: pop      {r4, r5, r6, r7, r8, pc}
0x1312c: add      r3, sp, #0x8000
0x13130: ldr      r3, [r3, #0x24]
0x13134: cmp      r4, #1
0x13138: addeq    r2, sp, #0x8000
0x1313c: ldreq    r2, [r2, #0x34]
0x13140: streq    r3, [sp, #0x24]
0x13144: ldrbeq   lr, [sp, #0x27]
0x13148: ldrbeq   r6, [sp, #0x26]
0x1314c: ldrbeq   r7, [sp, #0x25]
0x13150: ldrbeq   r8, [sp, #0x24]
0x13154: streq    r2, [sp, #0x34]
0x13158: beq      #0x13078
0x1315c: add      r2, sp, #0x8000
0x13160: ldrb     r2, [r2, #0x24]
0x13164: str      r3, [sp, #0x2c]
0x13168: lsr      r8, r4, #0x18
0x1316c: cmp      r2, #0xff
0x13170: ldreq    r3, [sp, #0x24]
0x13174: lsr      r2, r4, #8
0x13178: and      r6, r2, #0xff
0x1317c: streq    r3, [sp, #0x2c]
0x13180: lsr      r3, r4, #0x10
0x13184: and      r7, r3, #0xff
0x13188: and      lr, r4, #0xff
0x1318c: strb     r7, [sp, #0x25]
0x13190: strb     r8, [sp, #0x24]
0x13194: strb     r6, [sp, #0x26]
0x13198: strb     lr, [sp, #0x27]
0x1319c: cmp      r5, #0
0x131a0: beq      #0x13070
0x131a4: lsr      r3, r5, #0x18
0x131a8: lsr      r2, r5, #0x10
0x131ac: lsr      r1, r5, #8
0x131b0: strb     r3, [sp, #0x34]
0x131b4: strb     r2, [sp, #0x35]
0x131b8: strb     r1, [sp, #0x36]
0x131bc: strb     r5, [sp, #0x37]
0x131c0: b        #0x13078
0x131c4: andeq    r5, r1, r8, ror #28
0x131c8: strdeq   r6, r7, [r1], -r0
0x131d0: str      lr, [sp, #-4]!
0x131d4: sub      sp, sp, #0x200
0x131d8: mov      r2, #0x200
0x131dc: mov      r1, #0xff
0x131e0: add      r0, sp, #0
0x131e4: bl       #0x141b4
0x131e8: ldr      r2, [pc, #0x84]
0x131ec: ldr      lr, [pc, #0x7c]
0x131f0: ldr      r1, [pc, #0x74]
0x131f4: ldrb     r0, [r2, #4]
0x131f8: ldr      r3, [r2]
0x131fc: add      r2, sp, #0
0x13200: strb     r0, [sp, #4]
0x13204: mov      r0, #0
0x13208: str      r3, [sp]
0x1320c: str      lr, [sp, #0x40]
0x13210: bl       #0x115f4
0x13214: movs     r0, r0
0x13218: ldreq    r0, [pc, #0x48]
0x1321c: bleq     #0x11110
0x13220: ldr      r1, [pc, #0x3c]
0x13224: add      r2, sp, #0
0x13228: mov      r0, #0
0x1322c: bl       #0x115f4
0x13230: movs     r0, r0
0x13234: ldreq    r0, [pc, #0x24]
0x13238: bleq     #0x11110
0x1323c: ldr      r1, [pc, #0x18]
0x13240: ldr      r0, [pc, #0x10]
0x13244: bl       #0x141a4
0x13248: movs     r0, r0
0x1324c: blne     #0x14184
0x13250: add      sp, sp, #0x200
0x13254: pop      {pc}
0x13258: andeq    r6, r1, ip, lsl #16
0x1325c: muleq    r1, r0, r3
0x13260: andeq    r6, r1, r0, lsr #16
0x13264: andeq    r3, ip, r7, lsl #16
0x13268: andeq    r6, r1, r4, lsr r8
0x1326c: andeq    r3, ip, r6, lsl #16
0x13270: subspl   r4, r5, pc, lsr pc
0x13274: andeq    r6, r1, r8, asr #16
0x13278: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x1327c: sub      sp, sp, #0x30
0x13280: mov      sb, r2
0x13284: mov      r7, r1
0x13288: mov      r4, r0
0x1328c: ldr      r0, [pc, #0x13c]
0x13290: mov      lr, #4
0x13294: mov      r5, #3
0x13298: mov      fp, #0
0x1329c: mov      r3, #0
0x132a0: mov      r2, #3
0x132a4: mov      r1, #0x80000000
0x132a8: str      fp, [sp, #8]
0x132ac: str      lr, [sp, #4]
0x132b0: str      r5, [sp]
0x132b4: bl       #0x14174
0x132b8: mov      r5, r0
0x132bc: cmn      r5, #1
0x132c0: bne      #0x132dc
0x132c4: bl       #0x14214
0x132c8: mov      r1, r0
0x132cc: ldr      r0, [pc, #0xf8]
0x132d0: bl       #0x11110
0x132d4: mov      r4, #0
0x132d8: b        #0x13394
0x132dc: mov      r2, #0x1c
0x132e0: mov      r1, #0
0x132e4: add      r0, sp, #0x14
0x132e8: bl       #0x141b4
0x132ec: mov      lr, #0x200
0x132f0: mov      r3, #1
0x132f4: mov      r2, #1
0x132f8: mov      r1, #0
0x132fc: mov      r0, #0
0x13300: str      r4, [sp, #0x14]
0x13304: str      lr, [sp, #0x2c]
0x13308: str      r3, [sp, #0x18]
0x1330c: str      r2, [sp, #0x1c]
0x13310: str      r1, [sp, #0x20]
0x13314: str      r0, [sp, #0x24]
0x13318: mov      r6, #0
0x1331c: mov      r4, #0
0x13320: cmp      sb, #0
0x13324: ble      #0x1338c
0x13328: mov      sl, #0x7a000
0x1332c: add      r8, sp, #0x10
0x13330: mov      r3, #0x1c
0x13334: add      r2, sp, #0x14
0x13338: sub      r1, sl, #0x3f4
0x1333c: mov      r0, r5
0x13340: str      r7, [sp, #0x28]
0x13344: str      fp, [sp, #0xc]
0x13348: str      r8, [sp, #8]
0x1334c: str      fp, [sp, #4]
0x13350: str      fp, [sp]
0x13354: bl       #0x14164
0x13358: movs     r0, r0
0x1335c: beq      #0x133a8
0x13360: ldr      r1, [sp, #0x20]
0x13364: cmp      r1, #0
0x13368: bne      #0x133a0
0x1336c: ldr      r3, [sp, #0x14]
0x13370: add      r6, r6, #1
0x13374: add      r7, r7, #0x200
0x13378: add      r3, r3, #1
0x1337c: str      r3, [sp, #0x14]
0x13380: add      r4, r4, #0x200
0x13384: cmp      r6, sb
0x13388: blt      #0x13330
0x1338c: mov      r0, r5
0x13390: bl       #0x14154
0x13394: mov      r0, r4
0x13398: add      sp, sp, #0x30
0x1339c: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x133a0: ldr      r0, [pc, #0x20]
0x133a4: b        #0x132d0
0x133a8: bl       #0x14214
0x133ac: ldr      r1, [sp, #0x10]
0x133b0: mov      r2, r0
0x133b4: ldr      r0, [pc, #8]
0x133b8: bl       #0x11110
0x133bc: mov      r4, #0
0x133c0: b        #0x13394
0x133c4: andeq    r6, r1, r0, ror r4
0x133c8: andeq    r6, r1, ip, asr #8
0x133cc: andeq    r6, r1, r0, asr r8
0x133d0: andeq    r6, r1, r0, asr #9
0x133d4: push     {r4, r5, r6, r7, r8, lr}
0x133d8: mov      r5, r0
0x133dc: ldr      r0, [pc, #0x18c]
0x133e0: mov      r1, r5
0x133e4: mov      r4, #0
0x133e8: bl       #0x11110
0x133ec: ldr      r1, [pc, #0x178]
0x133f0: mov      r0, r5
0x133f4: bl       #0x141a4
0x133f8: movs     r6, r0
0x133fc: bne      #0x13418
0x13400: ldr      r0, [pc, #0x160]
0x13404: mov      r1, r5
0x13408: bl       #0x11110
0x1340c: mov      r4, #0
0x13410: mov      r0, r4
0x13414: pop      {r4, r5, r6, r7, r8, pc}
0x13418: mov      r2, #2
0x1341c: mov      r1, #0
0x13420: mov      r0, r6
0x13424: bl       #0x141f4
0x13428: mov      r0, r6
0x1342c: bl       #0x142d4
0x13430: mov      r8, r0
0x13434: add      r3, r8, #0x100
0x13438: add      r2, r3, #0xff
0x1343c: asr      r3, r2, #8
0x13440: add      r3, r2, r3, lsr #23
0x13444: mov      r2, #0
0x13448: mov      r1, #0
0x1344c: mov      r0, r6
0x13450: asr      r7, r3, #9
0x13454: bl       #0x141f4
0x13458: cmp      r7, #0x2000
0x1345c: ble      #0x13470
0x13460: ldr      r0, [pc, #0xfc]
0x13464: bl       #0x11110
0x13468: mov      r4, #0
0x1346c: b        #0x13540
0x13470: add      r3, r7, #1
0x13474: lsl      r0, r3, #9
0x13478: bl       #0x141d4
0x1347c: movs     r5, r0
0x13480: beq      #0x1352c
0x13484: add      r0, r5, #0x200
0x13488: mov      r3, r6
0x1348c: mov      r2, r8
0x13490: mov      r1, #1
0x13494: bl       #0x141e4
0x13498: ldr      r1, [pc, #0xc0]
0x1349c: mov      r2, #4
0x134a0: add      r0, r5, #0x200
0x134a4: bl       #0x14204
0x134a8: movs     r0, r0
0x134ac: bne      #0x13524
0x134b0: mov      r2, #0x200
0x134b4: mov      r1, #0
0x134b8: mov      r0, r5
0x134bc: bl       #0x141b4
0x134c0: mov      lr, #0x53
0x134c4: mov      r2, #0x42
0x134c8: mov      r0, #0x41
0x134cc: mov      r3, r5
0x134d0: strb     lr, [r5, #2]
0x134d4: strb     lr, [r5, #3]
0x134d8: strb     r2, [r5]
0x134dc: strb     r0, [r5, #1]
0x134e0: strb     r2, [r3, #0x1fc]!
0x134e4: add      r2, r7, #1
0x134e8: mov      r1, r5
0x134ec: strb     r0, [r3, #1]
0x134f0: mov      r0, #0xc1000
0x134f4: strb     lr, [r3, #2]
0x134f8: strb     lr, [r3, #3]
0x134fc: str      r7, [r5, #4]
0x13500: bl       #0x13278
0x13504: movs     r0, r0
0x13508: beq      #0x1351c
0x1350c: ldr      r0, [pc, #0x48]
0x13510: bl       #0x11110
0x13514: mov      r4, #1
0x13518: b        #0x13534
0x1351c: ldr      r0, [pc, #0x34]
0x13520: b        #0x13530
0x13524: ldr      r0, [pc, #0x28]
0x13528: b        #0x13530
0x1352c: ldr      r0, [pc, #0x1c]
0x13530: bl       #0x11110
0x13534: cmp      r5, #0
0x13538: movne    r0, r5
0x1353c: blne     #0x142b4
0x13540: mov      r0, r6
0x13544: bl       #0x14184
0x13548: mov      r0, r4
0x1354c: pop      {r4, r5, r6, r7, r8, pc}
0x13550: andeq    r6, r1, ip, ror #16
0x13554: andeq    r6, r1, r4, lsl #17
0x13558: muleq    r1, r8, r8
0x1355c: strheq   r6, [r1], -r0
0x13560: strheq   r6, [r1], -r8
0x13564: andeq    r6, r1, r0, asr #17
0x13568: andeq    r6, r1, r4, ror #17
0x1356c: andeq    r6, r1, r0, asr r5
0x13570: strdeq   r6, r7, [r1], -r8
0x13574: push     {r4, r5, r6, lr}
0x13578: sub      sp, sp, #0x3b4
0x1357c: ldr      r4, [pc, #0xa4]
0x13580: mov      r6, #0
0x13584: ldr      r3, [r4]
0x13588: cmp      r3, #0
0x1358c: beq      #0x135f4
0x13590: mov      r2, r4
0x13594: ldr      r2, [r2]
0x13598: ldr      r1, [pc, #0x84]
0x1359c: add      r0, sp, #0x84
0x135a0: bl       #0x14304
0x135a4: add      r1, sp, #0x184
0x135a8: add      r0, sp, #0x84
0x135ac: bl       #0x142f4
0x135b0: mov      r5, r0
0x135b4: cmn      r5, #1
0x135b8: bne      #0x135dc
0x135bc: add      r6, r6, #1
0x135c0: mov      r2, r4
0x135c4: ldr      r3, [r2, r6, lsl #2]!
0x135c8: cmp      r3, #0
0x135cc: bne      #0x13594
0x135d0: mov      r0, #0
0x135d4: add      sp, sp, #0x3b4
0x135d8: pop      {r4, r5, r6, pc}
0x135dc: ldr      r2, [r4, r6, lsl #2]
0x135e0: ldr      r1, [pc, #0x38]
0x135e4: add      r3, sp, #0x1ac
0x135e8: add      r0, sp, #4
0x135ec: bl       #0x14234
0x135f0: b        #0x135f8
0x135f4: ldr      r5, [sp]
0x135f8: cmn      r5, #1
0x135fc: moveq    r0, #0
0x13600: addeq    sp, sp, #0x3b4
0x13604: popeq    {r4, r5, r6, pc}
0x13608: mov      r0, r5
0x1360c: bl       #0x142e4
0x13610: add      r0, sp, #4
0x13614: bl       #0x133d4
0x13618: add      sp, sp, #0x3b4
0x1361c: pop      {r4, r5, r6, pc}
0x13620: andeq    r6, r1, ip, lsl #18
0x13624: andeq    r6, r1, r4, lsl sb
0x13628: andeq    sl, r1, r0, ror #8
0x1362c: mov      r1, r0
0x13630: ldr      r0, [pc]
0x13634: b        #0x11110
0x13638: andeq    r6, r1, r8, lsr #18
0x1363c: push     {r4, r5, r6, r7, r8, sb, lr}
0x13640: sub      sp, sp, #0x400
0x13644: add      r2, sp, #0
0x13648: mov      r1, #0
0x1364c: mov      r0, #0
0x13650: bl       #0x114d8
0x13654: cmp      r0, #0x200
0x13658: beq      #0x13668
0x1365c: mov      r0, #0
0x13660: add      sp, sp, #0x400
0x13664: pop      {r4, r5, r6, r7, r8, sb, pc}
0x13668: ldr      sb, [sp, #0x1b8]
0x1366c: mov      r7, #0
0x13670: mov      r6, #0x100
0x13674: orr      r6, r6, #0xbe
0x13678: add      r6, sp, r6
0x1367c: mov      r8, #4
0x13680: ldrb     r0, [r6, #0xc]
0x13684: ldrb     r2, [r6, #0xd]
0x13688: ldrb     r1, [r6, #8]
0x1368c: ldrb     r3, [r6, #9]
0x13690: ldrb     r4, [r6, #0xe]
0x13694: ldrb     r5, [r6, #0xa]
0x13698: orr      r2, r0, r2, lsl #8
0x1369c: ldrb     r0, [r6, #0xf]
0x136a0: ldrb     lr, [r6, #0xb]
0x136a4: orr      r1, r1, r3, lsl #8
0x136a8: orr      r3, r2, r4, lsl #16
0x136ac: orr      r2, r1, r5, lsl #16
0x136b0: orr      r1, r3, r0, lsl #24
0x136b4: orr      r3, r2, lr, lsl #24
0x136b8: add      r3, r1, r3
0x136bc: cmp      r7, r3
0x136c0: movlo    r7, r3
0x136c4: subs     r8, r8, #1
0x136c8: add      r6, r6, #0x10
0x136cc: bne      #0x13680
0x136d0: add      r2, sp, #0x200
0x136d4: mov      r1, r7
0x136d8: mov      r0, #0
0x136dc: bl       #0x114d8
0x136e0: cmp      r0, #0x200
0x136e4: bne      #0x1365c
0x136e8: ldr      r3, [sp, #0x3b8]
0x136ec: cmp      sb, r3
0x136f0: bne      #0x1365c
0x136f4: mov      r0, #1
0x136f8: add      sp, sp, #0x400
0x136fc: pop      {r4, r5, r6, r7, r8, sb, pc}
0x13700: push     {r4, r5, r6, r7, r8, sb, lr}
0x13704: ldr      ip, [pc, #0x4b0]
0x13708: add      sp, sp, ip
0x1370c: ldr      r7, [pc, #0x4a4]
0x13710: ldr      r0, [pc, #0x49c]
0x13714: mov      r3, #0
0x13718: str      r3, [r7]
0x1371c: mov      r8, #0
0x13720: mov      sb, #3
0x13724: mov      r3, #0
0x13728: mov      r2, #0
0x1372c: mov      r1, #0xc0000000
0x13730: str      r8, [sp, #8]
0x13734: str      r8, [sp, #4]
0x13738: str      sb, [sp]
0x1373c: bl       #0x14174
0x13740: mov      r4, r0
0x13744: cmn      r4, #1
0x13748: beq      #0x13780
0x1374c: ldr      r1, [pc, #0x45c]
0x13750: mov      lr, #0
0x13754: mov      r3, #1
0x13758: add      r2, sp, #0x10
0x1375c: strb     lr, [sp, #0x10]
0x13760: str      r8, [sp, #0xc]
0x13764: str      r8, [sp, #8]
0x13768: str      r8, [sp, #4]
0x1376c: str      r8, [sp]
0x13770: bl       #0x14164
0x13774: mov      r0, r4
0x13778: bl       #0x14154
0x1377c: b        #0x13788
0x13780: ldr      r0, [pc, #0x424]
0x13784: bl       #0x14528
0x13788: bl       #0x13bc0
0x1378c: add      r1, sp, #0x2c
0x13790: add      r0, sp, #0x28
0x13794: bl       #0x126ac
0x13798: mov      r3, #0x4300
0x1379c: ldrb     r6, [sp, #0x2b]
0x137a0: orr      r2, r3, #0x12
0x137a4: add      r1, sp, #0x278
0x137a8: mov      r0, #2
0x137ac: bl       #0x11290
0x137b0: ldr      r2, [sp, #0x2b8]
0x137b4: ldr      r1, [sp, #0x2bc]
0x137b8: ldr      r3, [pc, #0x3e8]
0x137bc: ldr      r0, [pc, #0x3e0]
0x137c0: str      r2, [sp, #0x1c]
0x137c4: str      r1, [sp, #0x20]
0x137c8: mov      lr, #0
0x137cc: mov      r2, #0
0x137d0: mov      r1, #1
0x137d4: strb     lr, [sp, #0x24]
0x137d8: bl       #0x11110
0x137dc: ldr      r0, [pc, #0x3bc]
0x137e0: add      r1, sp, #0x1c
0x137e4: bl       #0x11110
0x137e8: ldrb     r3, [sp, #0x2a]
0x137ec: ldrb     r1, [sp, #0x28]
0x137f0: ldr      r0, [pc, #0x3a4]
0x137f4: ldrb     r2, [sp, #0x29]
0x137f8: str      r6, [sp]
0x137fc: bl       #0x11110
0x13800: ldrb     r1, [sp, #0x2f]
0x13804: ldrb     r3, [sp, #0x2e]
0x13808: ldrb     r2, [sp, #0x2d]
0x1380c: ldr      r0, [pc, #0x384]
0x13810: str      r1, [sp]
0x13814: ldrb     r1, [sp, #0x2c]
0x13818: bl       #0x11110
0x1381c: ldrb     lr, [sp, #0x2cb]
0x13820: ldrb     r3, [sp, #0x2ca]
0x13824: ldrb     r2, [sp, #0x2c9]
0x13828: ldrb     r1, [sp, #0x2c8]
0x1382c: ldr      r0, [pc, #0x360]
0x13830: str      lr, [sp]
0x13834: bl       #0x11110
0x13838: ldr      r0, [pc, #0x33c]
0x1383c: mov      r2, #0x2d
0x13840: mov      r1, #0
0x13844: bl       #0x118b0
0x13848: mov      r5, r0
0x1384c: mov      r4, #0
0x13850: ldr      r0, [pc, #0x338]
0x13854: bl       #0x142c4
0x13858: cmn      r0, #1
0x1385c: bne      #0x13874
0x13860: mov      r0, #0x64
0x13864: bl       #0x141c4
0x13868: add      r4, r4, #1
0x1386c: cmp      r4, #0xfa
0x13870: blt      #0x13850
0x13874: cmp      r5, #1
0x13878: ble      #0x138a4
0x1387c: mov      r4, #0
0x13880: ldr      r0, [pc, #0x304]
0x13884: bl       #0x142c4
0x13888: cmn      r0, #1
0x1388c: bne      #0x138a4
0x13890: mov      r0, #0x64
0x13894: bl       #0x141c4
0x13898: add      r4, r4, #1
0x1389c: cmp      r4, #0xfa
0x138a0: blt      #0x13880
0x138a4: mov      r4, #0
0x138a8: ldr      r0, [pc, #0x2d8]
0x138ac: bl       #0x142c4
0x138b0: cmn      r0, #1
0x138b4: bne      #0x138cc
0x138b8: mov      r0, #0x64
0x138bc: bl       #0x141c4
0x138c0: add      r4, r4, #1
0x138c4: cmp      r4, #0x64
0x138c8: blt      #0x138a8
0x138cc: mov      r0, #0
0x138d0: bl       #0x127b4
0x138d4: cmp      r0, #0x40
0x138d8: ldreq    r0, [pc, #0x2a4]
0x138dc: beq      #0x138ec
0x138e0: cmp      r0, #0xa0
0x138e4: bne      #0x138f0
0x138e8: ldr      r0, [pc, #0x290]
0x138ec: bl       #0x11030
0x138f0: ldr      r0, [pc, #0x284]
0x138f4: mov      r3, #4
0x138f8: str      r3, [sp, #4]
0x138fc: mov      r3, #0
0x13900: mov      r2, #3
0x13904: mov      r1, #0x80000000
0x13908: str      r8, [sp, #8]
0x1390c: str      sb, [sp]
0x13910: bl       #0x14174
0x13914: mov      r5, r0
0x13918: cmn      r5, #1
0x1391c: beq      #0x13964
0x13920: mov      r3, #0x80000010
0x13924: orr      r1, r3, #0x32000
0x13928: mov      r4, #0x50
0x1392c: add      lr, sp, #0x128
0x13930: mov      r3, #0
0x13934: mov      r2, #0
0x13938: str      r8, [sp, #0xc]
0x1393c: str      r8, [sp, #8]
0x13940: str      r4, [sp, #4]
0x13944: str      lr, [sp]
0x13948: bl       #0x14164
0x1394c: movs     r0, r0
0x13950: ldrbne   r4, [sp, #0x13c]
0x13954: ldreq    r4, [sp, #0x14]
0x13958: mov      r0, r5
0x1395c: bl       #0x14154
0x13960: b        #0x13968
0x13964: ldr      r4, [sp, #0x14]
0x13968: cmp      r4, #0
0x1396c: beq      #0x1397c
0x13970: ldr      r0, [pc, #0x200]
0x13974: bl       #0x11110
0x13978: b        #0x13978
0x1397c: add      r0, sp, #0x178
0x13980: bl       #0x12340
0x13984: ldr      r1, [pc, #0x1e8]
0x13988: add      r0, sp, #0x178
0x1398c: bl       #0x141a4
0x13990: movs     r0, r0
0x13994: beq      #0x13a10
0x13998: bl       #0x14184
0x1399c: ldr      r0, [pc, #0x1cc]
0x139a0: bl       #0x142c4
0x139a4: cmn      r0, #1
0x139a8: beq      #0x139b8
0x139ac: ldr      r0, [pc, #0x1bc]
0x139b0: bl       #0x142a4
0x139b4: b        #0x139f4
0x139b8: ldr      r0, [pc, #0x1ac]
0x139bc: bl       #0x142c4
0x139c0: cmn      r0, #1
0x139c4: beq      #0x139d4
0x139c8: ldr      r0, [pc, #0x19c]
0x139cc: bl       #0x142a4
0x139d0: b        #0x139f4
0x139d4: ldr      r0, [pc, #0x18c]
0x139d8: bl       #0x11110
0x139dc: mov      r2, #0xa
0x139e0: mov      r1, #0
0x139e4: mov      r0, #0
0x139e8: bl       #0x12534
0x139ec: movs     r0, r0
0x139f0: beq      #0x13a44
0x139f4: add      r0, sp, #0x178
0x139f8: bl       #0x12134
0x139fc: mov      r1, #0
0x13a00: mov      r0, #1
0x13a04: bl       #0x13004
0x13a08: bl       #0x131d0
0x13a0c: b        #0x13ae0
0x13a10: ldr      r0, [pc, #0x14c]
0x13a14: add      r1, sp, #0x178
0x13a18: bl       #0x11110
0x13a1c: mov      r3, #0x100
0x13a20: orr      r2, r3, #0xff
0x13a24: mov      r1, #0
0x13a28: add      r0, sp, #0x178
0x13a2c: bl       #0x11374
0x13a30: cmp      r0, #1
0x13a34: ldreq    r1, [pc, #0x124]
0x13a38: ldrne    r1, [pc, #0x11c]
0x13a3c: ldr      r0, [pc, #0x114]
0x13a40: bl       #0x11110
0x13a44: bl       #0x1363c
0x13a48: movs     r0, r0
0x13a4c: bne      #0x13a68
0x13a50: ldr      r0, [pc, #0xfc]
0x13a54: bl       #0x11110
0x13a58: mov      r2, #0x384
0x13a5c: mov      r1, #0
0x13a60: mov      r0, #0
0x13a64: bl       #0x12534
0x13a68: mov      r0, #0x40
0x13a6c: bl       #0x141d4
0x13a70: mov      r3, r0
0x13a74: mov      r2, #0x40
0x13a78: mov      r1, #0
0x13a7c: str      r3, [r7]
0x13a80: bl       #0x141b4
0x13a84: ldrb     r1, [sp, #0x29]
0x13a88: ldrb     r0, [sp, #0x2c]
0x13a8c: add      r3, sp, #0x18
0x13a90: add      r2, sp, #0x14
0x13a94: str      r3, [sp, #4]
0x13a98: str      r2, [sp]
0x13a9c: mvn      r3, #0
0x13aa0: mov      r2, r6
0x13aa4: bl       #0x12adc
0x13aa8: movs     r0, r0
0x13aac: beq      #0x13b34
0x13ab0: ldr      r0, [sp, #0x14]
0x13ab4: cmp      r0, #0
0x13ab8: ldrne    r1, [sp, #0x18]
0x13abc: blne     #0x13004
0x13ac0: ldr      r3, [pc, #0x88]
0x13ac4: ldrb     r1, [sp, #0x29]
0x13ac8: ldrb     r0, [sp, #0x2c]
0x13acc: mov      r2, r6
0x13ad0: bl       #0x123f0
0x13ad4: bl       #0x131d0
0x13ad8: mov      r0, r6
0x13adc: bl       #0x13574
0x13ae0: mov      r4, #7
0x13ae4: ldr      r0, [pc, #0x60]
0x13ae8: mov      r1, r4
0x13aec: bl       #0x11110
0x13af0: mov      r0, #0x3e8
0x13af4: bl       #0x141c4
0x13af8: sub      r4, r4, #1
0x13afc: cmp      r4, #0
0x13b00: bgt      #0x13ae4
0x13b04: mov      r0, #0
0x13b08: bl       #0x14540
0x13b0c: bl       #0x14534
0x13b10: mov      r3, #0x1300
0x13b14: orr      r0, r3, #0x88
0x13b18: bl       #0x141c4
0x13b1c: bl       #0x13dd0
0x13b20: mov      r0, #0
0x13b24: mov      ip, #0x4500
0x13b28: orr      ip, ip, #0x8c
0x13b2c: add      sp, sp, ip
0x13b30: pop      {r4, r5, r6, r7, r8, sb, pc}
0x13b34: mov      r0, #0
0x13b38: bl       #0x14540
0x13b3c: ldr      r0, [pc, #4]
0x13b40: bl       #0x11110
0x13b44: b        #0x13b44
0x13b48: andeq    r6, r1, r8, ror #19
0x13b4c: strdeq   r6, r7, [r1], -r8
0x13b50: andeq    r3, r1, ip, lsr #12
0x13b54: andeq    r6, r1, r8, lsr #20
0x13b58: andeq    r6, r1, r4, lsl #4
0x13b5c: andeq    r6, r1, r4, asr #18
0x13b60: andeq    r6, r1, ip, asr #18
0x13b64: andeq    r6, r1, r0, asr sb
0x13b68: andeq    r6, r1, r4, ror #18
0x13b6c: andeq    r6, r1, r4, lsr #19
0x13b70: andeq    r6, r1, r4, asr #19
0x13b74: andeq    r6, r1, r0, asr r5
0x13b78: andeq    r6, r1, r8, asr sl
0x13b7c: andeq    r6, r1, r0, asr #9
0x13b80: muleq    r1, r4, r0
0x13b84: muleq    r1, r8, r0
0x13b88: strheq   r6, [r1], -r4
0x13b8c: andeq    r6, r1, ip, asr #21
0x13b90: andeq    r6, r1, r4, ror #21
0x13b94: andeq    r6, r1, r0, ror fp
0x13b98: andeq    r6, r1, ip, asr #22
0x13b9c: andeq    r6, r1, r8, lsr #22
0x13ba0: andeq    r6, r1, ip, lsl fp
0x13ba4: andeq    r6, r1, r4, lsl #22
0x13ba8: strdeq   r6, r7, [r1], -ip
0x13bac: andeq    r6, r1, r0, ror r3
0x13bb0: andhi    r2, ip, r0, ror #1
0x13bb4: andeq    r6, r1, r4, lsl #7
0x13bb8: andeq    ip, r1, r4, lsl fp
0x13bc0: push     {r4, r5, r6, r7, r8, lr}
0x13bc4: sub      sp, sp, #0x84
0x13bc8: ldr      r8, [pc, #0x1fc]
0x13bcc: mov      r2, #0
0x13bd0: mov      r0, #0
0x13bd4: add      r1, r8, #0x30
0x13bd8: bl       #0x145c4
0x13bdc: movs     r0, r0
0x13be0: beq      #0x13bf0
0x13be4: mov      r0, #0
0x13be8: add      sp, sp, #0x84
0x13bec: pop      {r4, r5, r6, r7, r8, pc}
0x13bf0: ldr      r0, [r8, #0x30]
0x13bf4: mov      r2, #0
0x13bf8: mov      r1, #0
0x13bfc: ldr      r3, [r0]
0x13c00: mov      lr, pc
0x13c04: ldr      pc, [r3, #0x44]
0x13c08: movs     r0, r0
0x13c0c: bne      #0x13be4
0x13c10: mov      r2, #0x6c
0x13c14: mov      r1, #0
0x13c18: add      r0, sp, #0x18
0x13c1c: bl       #0x141b4
0x13c20: ldr      r0, [r8, #0x30]
0x13c24: mov      r3, #0x6c
0x13c28: mov      r2, #1
0x13c2c: mov      r1, #0x40
0x13c30: str      r3, [sp, #0x18]
0x13c34: str      r2, [sp, #0x1c]
0x13c38: str      r1, [sp, #0x7c]
0x13c3c: ldr      r2, [r0]
0x13c40: add      r1, r8, #0x30
0x13c44: mov      r3, #0
0x13c48: ldr      r4, [r2, #0x14]
0x13c4c: add      r2, r1, #4
0x13c50: add      r1, sp, #0x18
0x13c54: mov      lr, pc
0x13c58: mov      pc, r4
0x13c5c: movs     r0, r0
0x13c60: bne      #0x13be4
0x13c64: mov      r2, #0
0x13c68: mov      r1, #0x320
0x13c6c: mov      r0, #0x1e0
0x13c70: str      r2, [sp, #0xc]
0x13c74: str      r1, [sp, #0x10]
0x13c78: str      r0, [sp, #0x14]
0x13c7c: mov      r3, #0
0x13c80: mov      r2, #0x6c
0x13c84: mov      r1, #0
0x13c88: add      r0, sp, #0x18
0x13c8c: str      r3, [sp, #8]
0x13c90: bl       #0x141b4
0x13c94: ldr      r1, [pc, #0x12c]
0x13c98: mov      r3, #0x1000
0x13c9c: orr      r3, r3, #7
0x13ca0: mov      lr, #0x6c
0x13ca4: mov      r4, #0x110
0x13ca8: mov      r5, #0
0x13cac: mov      r6, #0x320
0x13cb0: mov      r7, #0x1e0
0x13cb4: add      r0, sp, #0x5c
0x13cb8: mov      r2, #0x20
0x13cbc: str      r3, [sp, #0x1c]
0x13cc0: str      lr, [sp, #0x18]
0x13cc4: str      r4, [sp, #0x7c]
0x13cc8: str      r5, [sp, #0x30]
0x13ccc: str      r6, [sp, #0x24]
0x13cd0: str      r7, [sp, #0x20]
0x13cd4: bl       #0x14244
0x13cd8: ldr      r0, [r8, #0x30]
0x13cdc: mov      r3, #0x11
0x13ce0: str      r3, [sp, #0x28]
0x13ce4: ldr      r2, [r0]
0x13ce8: add      r1, r8, #0x30
0x13cec: mov      r3, #0
0x13cf0: ldr      r4, [r2, #0x14]
0x13cf4: add      r2, r1, #8
0x13cf8: add      r1, sp, #0x18
0x13cfc: mov      lr, pc
0x13d00: mov      pc, r4
0x13d04: movs     r0, r0
0x13d08: bne      #0x13be4
0x13d0c: ldr      r0, [r8, #0x38]
0x13d10: ldr      r2, [r8, #0x34]
0x13d14: mov      r6, #0
0x13d18: ldr      r1, [r0]
0x13d1c: mov      r5, #0x400
0x13d20: add      r3, sp, #8
0x13d24: ldr      r4, [r1, #0x6c]
0x13d28: add      r1, sp, #8
0x13d2c: str      r6, [sp, #4]
0x13d30: str      r5, [sp]
0x13d34: mov      lr, pc
0x13d38: mov      pc, r4
0x13d3c: movs     r0, r0
0x13d40: bne      #0x13be4
0x13d44: ldr      r7, [sp, #0x24]
0x13d48: ldr      r3, [pc, #0x74]
0x13d4c: ldr      r5, [sp, #0x20]
0x13d50: mov      r1, #0xb
0x13d54: umull    r6, r2, r7, r3
0x13d58: umull    r4, r3, r5, r3
0x13d5c: lsr      r2, r2, #3
0x13d60: lsr      r3, r3, #4
0x13d64: sub      lr, r2, #2
0x13d68: mov      r2, #0x16
0x13d6c: sub      r0, r3, #1
0x13d70: add      r3, lr, lr, lsl #2
0x13d74: add      r3, lr, r3, lsl #1
0x13d78: sub      r3, r7, r3
0x13d7c: str      r2, [r8, #0x20]
0x13d80: str      r1, [r8, #0x1c]
0x13d84: ldr      r1, [sp, #0x28]
0x13d88: str      r0, [r8, #8]
0x13d8c: add      r2, r0, r0, lsl #2
0x13d90: str      lr, [r8, #0xc]
0x13d94: str      r5, [r8, #0x10]
0x13d98: add      r2, r0, r2, lsl #1
0x13d9c: lsr      r3, r3, #1
0x13da0: str      r7, [r8, #0x14]
0x13da4: str      r1, [r8, #0x18]
0x13da8: sub      r2, r5, r2, lsl #1
0x13dac: str      r3, [r8, #0x24]
0x13db0: lsr      r3, r2, #1
0x13db4: str      r3, [r8, #0x28]
0x13db8: mov      r0, #1
0x13dbc: add      sp, sp, #0x84
0x13dc0: pop      {r4, r5, r6, r7, r8, pc}
0x13dc4: blt      #0xbb6c58
0x13dc8: strdeq   ip, sp, [r1], -r0
0x13dcc: andeq    ip, r1, r8, lsl fp
0x13dd0: mov      r0, #1
0x13dd4: mov      pc, lr
0x13dd8: push     {r4, r5, r6, r7, lr}
0x13ddc: sub      sp, sp, #0x70
0x13de0: mov      r2, #0x6c
0x13de4: mov      r1, #0
0x13de8: add      r0, sp, #4
0x13dec: mov      r5, #0
0x13df0: bl       #0x141b4
0x13df4: ldr      r6, [pc, #0x4c]
0x13df8: mov      r3, #0x6c
0x13dfc: str      r3, [sp, #4]
0x13e00: ldr      lr, [r6, #0x38]
0x13e04: mov      r7, #0
0x13e08: mov      r3, #8
0x13e0c: ldr      r0, [lr]
0x13e10: add      r2, sp, #4
0x13e14: mov      r1, #0
0x13e18: ldr      r4, [r0, #0x4c]
0x13e1c: mov      r0, lr
0x13e20: str      r7, [sp]
0x13e24: mov      lr, pc
0x13e28: mov      pc, r4
0x13e2c: movs     r0, r0
0x13e30: ldreq    r3, [sp, #0x14]
0x13e34: ldreq    r5, [sp, #0x24]
0x13e38: streq    r3, [r6, #0x18]
0x13e3c: mov      r0, r5
0x13e40: add      sp, sp, #0x70
0x13e44: pop      {r4, r5, r6, r7, pc}
0x13e48: andeq    ip, r1, r8, lsl fp
0x13e4c: ldr      r0, [pc]
0x13e50: mov      pc, lr
0x13e54: andeq    ip, r1, r8, lsl fp
0x13e58: push     {r4, r5, r6, lr}
0x13e5c: bl       #0x13dd8
0x13e60: movs     r6, r0
0x13e64: mvneq    r0, #0
0x13e68: popeq    {r4, r5, r6, pc}
0x13e6c: ldr      r5, [pc, #0x74]
0x13e70: mov      r0, r6
0x13e74: ldr      r1, [r5, #0x20]
0x13e78: ldr      r3, [r5, #0x18]
0x13e7c: ldr      r2, [r5, #0x10]
0x13e80: mul      r4, r1, r3
0x13e84: mul      r3, r2, r3
0x13e88: add      r1, r4, r6
0x13e8c: sub      r2, r3, r4
0x13e90: bl       #0x14314
0x13e94: mov      r2, r4
0x13e98: ldr      lr, [r5, #0x10]
0x13e9c: ldr      r3, [r5, #0x18]
0x13ea0: mov      r1, #0
0x13ea4: mul      r3, lr, r3
0x13ea8: sub      r3, r3, r4
0x13eac: add      r0, r3, r6
0x13eb0: bl       #0x141b4
0x13eb4: ldr      lr, [r5, #0x28]
0x13eb8: ldr      r3, [r5, #0x18]
0x13ebc: mov      r1, #0
0x13ec0: mov      r0, r6
0x13ec4: mul      r2, lr, r3
0x13ec8: bl       #0x141b4
0x13ecc: ldr      r0, [r5, #0x38]
0x13ed0: mov      r1, #0
0x13ed4: ldr      r3, [r0]
0x13ed8: mov      lr, pc
0x13edc: ldr      pc, [r3, #0x68]
0x13ee0: mov      r0, #1
0x13ee4: pop      {r4, r5, r6, pc}
0x13ee8: andeq    ip, r1, r8, lsl fp
0x13eec: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x13ef0: sub      sp, sp, #0x14
0x13ef4: mov      fp, r3
0x13ef8: strh     fp, [sp]
0x13efc: mov      r6, r2
0x13f00: mov      r7, r1
0x13f04: mov      r5, r0
0x13f08: ldr      r4, [sp, #0x3c]
0x13f0c: cmp      r5, #0x20
0x13f10: movlo    r5, #0x20
0x13f14: cmp      r4, #1
0x13f18: movlt    r4, #1
0x13f1c: bl       #0x13dd8
0x13f20: movs     r0, r0
0x13f24: mvneq    r0, #0
0x13f28: addeq    sp, sp, #0x14
0x13f2c: popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x13f30: ldr      r3, [pc, #0xf0]
0x13f34: ldr      lr, [pc, #0xf0]
0x13f38: sub      r5, r5, #0x20
0x13f3c: str      r5, [sp, #0x10]
0x13f40: ldr      r2, [r3, #0x14]
0x13f44: mov      sb, #0x2c
0x13f48: mla      r3, r2, r6, r7
0x13f4c: mul      r1, r2, r4
0x13f50: str      r1, [sp, #4]
0x13f54: add      r8, r0, r3, lsl #1
0x13f58: str      r8, [sp, #8]
0x13f5c: mov      r1, #0xf
0x13f60: mov      r0, #1
0x13f64: lsl      r3, r2, #1
0x13f68: str      r3, [sp, #0xc]
0x13f6c: mla      lr, r5, sb, lr
0x13f70: mov      r5, r8
0x13f74: ldr      r8, [sp, #4]
0x13f78: lsl      sl, r0, r1
0x13f7c: mov      sb, #0x16
0x13f80: ldrh     r3, [lr]
0x13f84: tst      r3, sl
0x13f88: movne    r7, fp
0x13f8c: ldrheq   r7, [sp, #0x38]
0x13f90: cmp      r4, #0
0x13f94: ble      #0x13fcc
0x13f98: ldr      fp, [sp, #0xc]
0x13f9c: mov      r3, r5
0x13fa0: mov      r6, r4
0x13fa4: mov      r2, r3
0x13fa8: mov      r0, r4
0x13fac: strh     r7, [r2], fp
0x13fb0: subs     r0, r0, #1
0x13fb4: bne      #0x13fac
0x13fb8: add      r3, r3, #2
0x13fbc: subs     r6, r6, #1
0x13fc0: bne      #0x13fa4
0x13fc4: ldrh     fp, [sp]
0x13fc8: ldr      r8, [sp, #4]
0x13fcc: add      lr, lr, #2
0x13fd0: add      r5, r5, r8, lsl #1
0x13fd4: subs     sb, sb, #1
0x13fd8: bne      #0x13f80
0x13fdc: ldr      r8, [sp, #8]
0x13fe0: sub      r1, r1, #1
0x13fe4: ldr      lr, [pc, #0x40]
0x13fe8: add      r8, r8, r4, lsl #1
0x13fec: ldr      r5, [sp, #0x10]
0x13ff0: str      r8, [sp, #8]
0x13ff4: cmp      r1, #4
0x13ff8: mov      sb, #0x2c
0x13ffc: mov      r0, #1
0x14000: bgt      #0x13f6c
0x14004: ldr      r3, [pc, #0x1c]
0x14008: mov      r1, #0
0x1400c: ldr      r0, [r3, #0x38]
0x14010: ldr      r3, [r0]
0x14014: mov      lr, pc
0x14018: ldr      pc, [r3, #0x68]
0x1401c: mov      r0, #1
0x14020: add      sp, sp, #0x14
0x14024: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x14028: andeq    ip, r1, r8, lsl fp
0x1402c: andeq    sl, r1, r0, ror r4
0x14030: push     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0x14034: sub      sp, sp, #8
0x14038: mov      r7, r0
0x1403c: ldrsb    r6, [r7]
0x14040: movs     r3, r6
0x14044: beq      #0x14104
0x14048: ldr      r4, [pc, #0xbc]
0x1404c: mov      sl, #0x4700
0x14050: mov      r8, #0
0x14054: ldr      r5, [r4, #4]
0x14058: mov      fp, #1
0x1405c: mov      sb, #0
0x14060: cmp      r3, #0xd
0x14064: streq    r8, [r4]
0x14068: beq      #0x140dc
0x1406c: cmp      r3, #0xa
0x14070: addeq    r5, r5, #1
0x14074: beq      #0x140d8
0x14078: ldr      lr, [r4, #0x20]
0x1407c: ldr      r2, [r4, #0x28]
0x14080: ldr      r0, [r4, #0x1c]
0x14084: ldr      r1, [r4, #0x24]
0x14088: ldr      r3, [r4]
0x1408c: mla      r2, lr, r5, r2
0x14090: mla      r1, r0, r3, r1
0x14094: mov      lr, #0
0x14098: orr      r3, sl, #0xe0
0x1409c: and      r0, r6, #0xff
0x140a0: str      lr, [sp]
0x140a4: str      fp, [sp, #4]
0x140a8: bl       #0x13eec
0x140ac: ldr      r3, [r4, #0xc]
0x140b0: ldr      r2, [r4]
0x140b4: sub      r3, r3, #1
0x140b8: cmp      r2, r3
0x140bc: addlt    r3, r2, #1
0x140c0: strlt    r3, [r4]
0x140c4: ldrlt    r5, [r4, #4]
0x140c8: blt      #0x140dc
0x140cc: str      sb, [r4]
0x140d0: ldr      r3, [r4, #4]
0x140d4: add      r5, r3, #1
0x140d8: str      r5, [r4, #4]
0x140dc: ldr      r3, [r4, #8]
0x140e0: cmp      r5, r3
0x140e4: blt      #0x140f8
0x140e8: sub      r3, r3, #1
0x140ec: str      r3, [r4, #4]
0x140f0: bl       #0x13e58
0x140f4: ldr      r5, [r4, #4]
0x140f8: ldrsb    r6, [r7, #1]!
0x140fc: movs     r3, r6
0x14100: bne      #0x14060
0x14104: add      sp, sp, #8
0x14108: pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0x1410c: andeq    ip, r1, r8, lsl fp
0x14110: b        #0x14030
0x14114: ldr      r2, [pc, #0x14]
0x14118: ldr      r3, [r2, #4]
0x1411c: subs     r3, r3, r0
0x14120: str      r3, [r2, #4]
0x14124: movmi    r3, #0
0x14128: strmi    r3, [r2, #4]
0x1412c: mov      pc, lr
0x14130: andeq    ip, r1, r8, lsl fp
0x14134: ldr      ip, [pc, #4]
0x14138: ldr      ip, [ip]
0x1413c: bx       ip
0x14140: andeq    r7, r1, r0
0x14144: ldr      ip, [pc, #4]
0x14148: ldr      ip, [ip]
0x1414c: bx       ip
0x14150: andeq    r7, r1, r4
0x14154: ldr      ip, [pc, #4]
0x14158: ldr      ip, [ip]
0x1415c: bx       ip
0x14160: andeq    r7, r1, r8
0x14164: ldr      ip, [pc, #4]
0x14168: ldr      ip, [ip]
0x1416c: bx       ip
0x14170: andeq    r7, r1, ip
0x14174: ldr      ip, [pc, #4]
0x14178: ldr      ip, [ip]
0x1417c: bx       ip
0x14180: andeq    r7, r1, r0, lsl r0
0x14184: ldr      ip, [pc, #4]
0x14188: ldr      ip, [ip]
0x1418c: bx       ip
0x14190: andeq    r7, r1, r4, lsl r0
0x14194: ldr      ip, [pc, #4]
0x14198: ldr      ip, [ip]
0x1419c: bx       ip
0x141a0: andeq    r7, r1, r8, lsl r0
0x141a4: ldr      ip, [pc, #4]
0x141a8: ldr      ip, [ip]
0x141ac: bx       ip
0x141b0: andeq    r7, r1, ip, lsl r0
0x141b4: ldr      ip, [pc, #4]
0x141b8: ldr      ip, [ip]
0x141bc: bx       ip
0x141c0: andeq    r7, r1, r0, lsr #32
0x141c4: ldr      ip, [pc, #4]
0x141c8: ldr      ip, [ip]
0x141cc: bx       ip
0x141d0: andeq    r7, r1, r4, lsr #32
0x141d4: ldr      ip, [pc, #4]
0x141d8: ldr      ip, [ip]
0x141dc: bx       ip
0x141e0: andeq    r7, r1, r8, lsr #32
0x141e4: ldr      ip, [pc, #4]
0x141e8: ldr      ip, [ip]
0x141ec: bx       ip
0x141f0: andeq    r7, r1, ip, lsr #32
0x141f4: ldr      ip, [pc, #4]
0x141f8: ldr      ip, [ip]
0x141fc: bx       ip
0x14200: andeq    r7, r1, r0, lsr r0
0x14204: ldr      ip, [pc, #4]
0x14208: ldr      ip, [ip]
0x1420c: bx       ip
0x14210: andeq    r7, r1, r4, lsr r0
0x14214: ldr      ip, [pc, #4]
0x14218: ldr      ip, [ip]
0x1421c: bx       ip
0x14220: andeq    r7, r1, r8, lsr r0
0x14224: ldr      ip, [pc, #4]
0x14228: ldr      ip, [ip]
0x1422c: bx       ip
0x14230: andeq    r7, r1, ip, lsr r0
0x14234: ldr      ip, [pc, #4]
0x14238: ldr      ip, [ip]
0x1423c: bx       ip
0x14240: andeq    r7, r1, ip, asr #32
0x14244: ldr      ip, [pc, #4]
0x14248: ldr      ip, [ip]
0x1424c: bx       ip
0x14250: andeq    r7, r1, r0, asr r0
0x14254: ldr      ip, [pc, #4]
0x14258: ldr      ip, [ip]
0x1425c: bx       ip
0x14260: andeq    r7, r1, r4, asr r0
0x14264: ldr      ip, [pc, #4]
0x14268: ldr      ip, [ip]
0x1426c: bx       ip
0x14270: andeq    r7, r1, r8, asr r0
0x14274: ldr      ip, [pc, #4]
0x14278: ldr      ip, [ip]
0x1427c: bx       ip
0x14280: andeq    r7, r1, ip, asr r0
0x14284: ldr      ip, [pc, #4]
0x14288: ldr      ip, [ip]
0x1428c: bx       ip
0x14290: andeq    r7, r1, r0, rrx
0x14294: ldr      ip, [pc, #4]
0x14298: ldr      ip, [ip]
0x1429c: bx       ip
0x142a0: andeq    r7, r1, r4, rrx
0x142a4: ldr      ip, [pc, #4]
0x142a8: ldr      ip, [ip]
0x142ac: bx       ip
0x142b0: andeq    r7, r1, r8, rrx
0x142b4: ldr      ip, [pc, #4]
0x142b8: ldr      ip, [ip]
0x142bc: bx       ip
0x142c0: andeq    r7, r1, ip, rrx
0x142c4: ldr      ip, [pc, #4]
0x142c8: ldr      ip, [ip]
0x142cc: bx       ip
0x142d0: andeq    r7, r1, r0, ror r0
0x142d4: ldr      ip, [pc, #4]
0x142d8: ldr      ip, [ip]
0x142dc: bx       ip
0x142e0: andeq    r7, r1, r4, ror r0
0x142e4: ldr      ip, [pc, #4]
0x142e8: ldr      ip, [ip]
0x142ec: bx       ip
0x142f0: andeq    r7, r1, r8, ror r0
0x142f4: ldr      ip, [pc, #4]
0x142f8: ldr      ip, [ip]
0x142fc: bx       ip
0x14300: andeq    r7, r1, ip, ror r0
0x14304: ldr      ip, [pc, #4]
0x14308: ldr      ip, [ip]
0x1430c: bx       ip
0x14310: andeq    r7, r1, r0, lsl #1
0x14314: ldr      ip, [pc, #4]
0x14318: ldr      ip, [ip]
0x1431c: bx       ip
0x14320: andeq    r7, r1, r4, lsl #1
0x14324: andeq    r4, r1, r4, ror #11
0x14328: andeq    r6, r1, ip, lsl #23
0x1432c: mov      ip, sp
0x14330: push     {r4, r5, r6, r7, fp, ip, lr}
0x14334: add      fp, sp, #0x1c
0x14338: sub      sp, sp, #4
0x1433c: mov      r4, r3
0x14340: mov      r5, r2
0x14344: mov      r6, r1
0x14348: mov      r7, r0
0x1434c: bl       #0x143a0
0x14350: mov      r3, r4
0x14354: mov      r2, r5
0x14358: mov      r1, r6
0x1435c: mov      r0, r7
0x14360: bl       #0x13700
0x14364: mov      r4, r0
0x14368: str      r4, [fp, #-0x20]
0x1436c: b        #0x14378
0x14370: mov      r4, r0
0x14374: bl       #0x14510
0x14378: mov      r0, r4
0x1437c: bl       #0x14510
0x14380: ldmdb    fp, {r4, r5, r6, r7, fp, sp, lr}
0x14384: bx       lr
0x14388: str      lr, [sp, #-4]!
0x1438c: ldr      r3, [r0]
0x14390: mov      r1, r0
0x14394: ldr      r0, [r3]
0x14398: bl       #0x145d4
0x1439c: pop      {pc}
0x143a0: push     {r4, r5, lr}
0x143a4: ldr      r4, [pc, #0x5c]
0x143a8: ldr      r5, [pc, #0x54]
0x143ac: b        #0x143c4
0x143b0: ldr      r3, [r4]
0x143b4: cmp      r3, #0
0x143b8: movne    lr, pc
0x143bc: bxne     r3
0x143c0: add      r4, r4, #4
0x143c4: cmp      r4, r5
0x143c8: blo      #0x143b0
0x143cc: ldr      r4, [pc, #0x2c]
0x143d0: ldr      r5, [pc, #0x24]
0x143d4: b        #0x143ec
0x143d8: ldr      r3, [r4]
0x143dc: cmp      r3, #0
0x143e0: movne    lr, pc
0x143e4: bxne     r3
0x143e8: add      r4, r4, #4
0x143ec: cmp      r4, r5
0x143f0: blo      #0x143d8
0x143f4: pop      {r4, r5, lr}
0x143f8: bx       lr
0x143fc: andeq    r7, r1, r8, ror #1
0x14400: andeq    r7, r1, r4, ror #1
0x14404: strdeq   r7, r8, [r1], -r0
0x14408: andeq    r7, r1, ip, ror #1
0x1440c: push     {r4, r5, r6, r7, r8, lr}
0x14410: mov      r7, r2
0x14414: cmp      r1, #0
0x14418: mov      r8, r0
0x1441c: ldr      r3, [pc, #0xe8]
0x14420: strb     r7, [r3]
0x14424: bne      #0x144a8
0x14428: ldr      r5, [pc, #0xd8]
0x1442c: ldr      r0, [r5]
0x14430: cmp      r0, #0
0x14434: beq      #0x14480
0x14438: ldr      r6, [pc, #0xc4]
0x1443c: ldr      r3, [r6]
0x14440: sub      r4, r3, #4
0x14444: b        #0x14464
0x14448: ldr      r3, [r4]
0x1444c: cmp      r3, #0
0x14450: beq      #0x14460
0x14454: mov      lr, pc
0x14458: bx       r3
0x1445c: ldr      r0, [r5]
0x14460: sub      r4, r4, #4
0x14464: cmp      r4, r0
0x14468: bhs      #0x14448
0x1446c: bl       #0x145f4
0x14470: mov      r3, #0
0x14474: mov      r2, #0
0x14478: str      r3, [r6]
0x1447c: str      r2, [r5]
0x14480: ldr      r4, [pc, #0x78]
0x14484: ldr      r5, [pc, #0x70]
0x14488: b        #0x144a0
0x1448c: ldr      r3, [r4]
0x14490: cmp      r3, #0
0x14494: movne    lr, pc
0x14498: bxne     r3
0x1449c: add      r4, r4, #4
0x144a0: cmp      r4, r5
0x144a4: blo      #0x1448c
0x144a8: ldr      r4, [pc, #0x48]
0x144ac: ldr      r5, [pc, #0x40]
0x144b0: b        #0x144c8
0x144b4: ldr      r3, [r4]
0x144b8: cmp      r3, #0
0x144bc: movne    lr, pc
0x144c0: bxne     r3
0x144c4: add      r4, r4, #4
0x144c8: cmp      r4, r5
0x144cc: blo      #0x144b4
0x144d0: cmp      r7, #0
0x144d4: ldreq    r3, [pc, #0x14]
0x144d8: moveq    r1, r8
0x144dc: moveq    r0, #0x42
0x144e0: moveq    lr, pc
0x144e4: bxeq     r3
0x144e8: pop      {r4, r5, r6, r7, r8, lr}
0x144ec: bx       lr
0x144f4: andeq    r7, r1, r0, lsl #2
0x144f8: strdeq   r7, r8, [r1], -ip
0x144fc: strdeq   r7, r8, [r1], -r8
0x14500: strdeq   r7, r8, [r1], -r4
0x14504: andeq    ip, r1, r4, asr fp
0x14508: andeq    ip, r1, r8, asr fp
0x1450c: andeq    ip, r1, ip, asr fp
0x14510: str      lr, [sp, #-4]!
0x14514: mov      r2, #0
0x14518: mov      r1, #0
0x1451c: bl       #0x1440c
0x14520: pop      {lr}
0x14524: bx       lr
0x14528: ldr      ip, [pc]
0x1452c: ldr      pc, [ip]
0x14530: andeq    r7, r1, r0, lsr #1
0x14534: ldr      ip, [pc]
0x14538: ldr      pc, [ip]
0x1453c: strheq   r7, [r1], -r8
0x14540: ldr      ip, [pc]
0x14544: ldr      pc, [ip]
0x14548: strheq   r7, [r1], -ip
0x1454c: ldr      ip, [pc]
0x14550: ldr      pc, [ip]
0x14554: strheq   r7, [r1], -r0
0x14558: ldr      ip, [pc]
0x1455c: ldr      pc, [ip]
0x14560: andeq    r7, r1, ip, lsr #1
0x14564: ldr      ip, [pc]
0x14568: ldr      pc, [ip]
0x1456c: andeq    r7, r1, r8, lsr #1
0x14570: ldr      ip, [pc]
0x14574: ldr      pc, [ip]
0x14578: ldrdeq   r7, r8, [r1], -r4
0x1457c: ldr      ip, [pc]
0x14580: ldr      pc, [ip]
0x14584: ldrdeq   r7, r8, [r1], -r0
0x14588: ldr      ip, [pc]
0x1458c: ldr      pc, [ip]
0x14590: andeq    r7, r1, ip, asr #1
0x14594: ldr      ip, [pc]
0x14598: ldr      pc, [ip]
0x1459c: ldrdeq   r7, r8, [r1], -r8
0x145a0: ldr      ip, [pc]
0x145a4: ldr      pc, [ip]
0x145a8: andeq    r7, r1, r8, asr #1
0x145ac: ldr      ip, [pc]
0x145b0: ldr      pc, [ip]
0x145b4: ldrdeq   r7, r8, [r1], -ip
0x145b8: ldr      ip, [pc]
0x145bc: ldr      pc, [ip]
0x145c0: andeq    r7, r1, r4, asr #1
0x145c4: ldr      ip, [pc, #4]
0x145c8: ldr      ip, [ip]
0x145cc: bx       ip
0x145d0: muleq    r1, r8, r0
0x145d4: ldr      ip, [pc, #4]
0x145d8: ldr      ip, [ip]
0x145dc: bx       ip
0x145e0: andeq    r7, r1, ip, lsl #1
0x145e4: ldr      ip, [pc, #4]
0x145e8: ldr      ip, [ip]
0x145ec: bx       ip
0x145f0: andeq    r7, r1, r8, lsl #1
0x145f4: ldr      ip, [pc, #4]
0x145f8: ldr      ip, [ip]
0x145fc: bx       ip
0x14600: muleq    r1, r0, r0
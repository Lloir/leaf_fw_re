import re
carve=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
needles=[b"VerUp",b"Secret",b"DAT8",b".key",b".KEY",b".dat",b".DAT",b"license",b"License",b"LICENSE",
         b"LIC",b"navissan",b"8252",b"825200",b"activ",b"Activ",b"ACTIV",b"SMD",b"serial",b"Serial",
         b"CRC",b"crc",b"qr.nav",b"VerUp Secret KEY"]
for n in needles:
    idxs=[m.start() for m in re.finditer(re.escape(n),carve)]
    if idxs:
        print("%-18s %3d hits  first@0x%x %s"%(n.decode('latin1'),len(idxs),idxs[0], [hex(i) for i in idxs[:6]]))
    else:
        print("%-18s 0"%n.decode('latin1'))
# also UTF-16LE for a few
print("--- UTF-16LE ---")
for n in [b"VerUp",b"license",b"DAT8",b"Secret",b"KEY",b"SecurityCheck",b"activ"]:
    u=n.decode('latin1').encode('utf-16-le')
    idxs=[m.start() for m in re.finditer(re.escape(u),carve)]
    if idxs: print("%-18s %3d hits first@0x%x"%(n.decode('latin1'),len(idxs),idxs[0]))

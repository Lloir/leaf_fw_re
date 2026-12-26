import struct
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
# verify string + table positions
print("extract 0x5b8:",code[0x5b8:0x5c8])  # should be VerUp Secret KEY
print("extract 0xd0 (crc[0..3]):",[hex(x) for x in struct.unpack_from('<4I',code,0xd0)])  # 0,77073096,ee0e612c,990951ba
# decode thunk @0x2ae0 (MakeCRC16) as thumb with capstone
from capstone import *
md=Cs(CS_ARCH_ARM,CS_MODE_THUMB)
BASE=0x03b91000
for off,name in [(0x2ae0,"MakeCRC16"),(0x2b08,"MakeCRC32"),(0x2b30,"GetSecretKeyForVerUp")]:
    print("\n--- %s @0x%08x (40 bytes) raw+thumb ---"%(name,BASE+off))
    print("raw:",code[off:off+40].hex(' '))
    for ins in md.disasm(code[off:off+40],BASE+off):
        print("  0x%08x %-8s %s"%(ins.address,ins.mnemonic,ins.op_str))

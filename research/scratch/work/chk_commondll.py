import struct
from capstone import *
d=open('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/out/commondll.dll..text.bin','rb').read()
print("size",len(d))
# ARM vs thumb prologue counts
w=struct.unpack('<%dI'%(len(d)//4),d[:len(d)//4*4])
arm=sum(1 for x in w if (x&0xFFFF0000)==0xE92D0000 and (x&0x4000))
hw=struct.unpack('<%dH'%(len(d)//2),d[:len(d)//2*2])
th=sum(1 for h in hw if (h&0xFF00)==0xB500)
print("ARM STMFD{..lr}=%d  Thumb PUSH=%d"%(arm,th))
# commondll main-ROM vbase=0x407c0000, .text rva=0x1000 => text starts VA 0x407c1000
# GetSecretKey rva 0x3b30 -> text offset 0x3b30-0x1000=0x2b30
TEXT_VA=0x407c1000
for mode_name,mode in [("ARM",CS_MODE_ARM),("THUMB",CS_MODE_THUMB)]:
    print("\n==== GetSecretKey @ text+0x2b30 as %s ===="%mode_name)
    md=Cs(CS_ARCH_ARM,mode)
    o=0x2b30
    n=0
    for ins in md.disasm(d[o:o+0x50],TEXT_VA+o):
        print("  0x%08x %-8s %s"%(ins.address,ins.mnemonic,ins.op_str)); n+=1
        if n>18: break

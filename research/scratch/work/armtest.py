import struct
from capstone import *
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
cr=code[0x2800:0xd200]  # code region
# ARM prologue STMFD sp!,{..lr} = 0xE92D4xxx ; count
w=struct.unpack('<%dI'%(len(cr)//4),cr[:len(cr)//4*4])
arm_push=sum(1 for x in w if (x&0xFFFF0000)==0xE92D0000 and (x&0x4000))
arm_push_any=sum(1 for x in w if (x&0x0FFF0000)==0x092D0000)
arm_bxlr=sum(1 for x in w if (x&0x0FFFFFFF)==0x012FFF1E)
arm_subsp=sum(1 for x in w if (x&0x0FFFF000)==0x024DD000)
print("ARM in commondll code region: STMFD{..lr}=%d  any STMFD=%d  BX LR=%d  SUB SP=%d"%(arm_push,arm_push_any,arm_bxlr,arm_subsp))
# disasm handler 0x45c0 as ARM
md=Cs(CS_ARCH_ARM,CS_MODE_ARM)
print("\n--- handler 0x45c0 as ARM ---")
o=0x45c0
for ins in md.disasm(code[o:o+0x40],BASE+o):
    print("  0x%08x %-8s %s"%(ins.address,ins.mnemonic,ins.op_str))

import struct
from capstone import *
d=open('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/out74/commondll.dll..text.bin','rb').read()
print("r74 commondll.text size",len(d))
w=struct.unpack('<%dI'%(len(d)//4),d[:len(d)//4*4])
arm=sum(1 for x in w if (x&0xFFFF0000)==0xE92D0000 and (x&0x4000))
print("ARM STMFD prologues:",arm)
# vbase 0x3b90000, text rva 0x1000 -> text off = rva-0x1000
TEXT_VA=0x3b91000
for name,rva in [("GetSecretKey",0x3b30),("MakeCRC32",0x3b08),("MakeCRC16",0x3ae0),("SetKeyArr",0x405c),("GetKeyArr",0x407c)]:
    o=rva-0x1000
    print("\n== %s rva0x%x (textoff 0x%x) ARM =="%(name,rva,o))
    md=Cs(CS_ARCH_ARM,CS_MODE_ARM); n=0
    for ins in md.disasm(d[o:o+0x40],TEXT_VA+o):
        print("  0x%08x %-8s %s"%(ins.address,ins.mnemonic,ins.op_str)); n+=1
        if n>10:break

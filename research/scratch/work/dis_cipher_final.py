import struct
from capstone import *
d=open('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/out/commondll.dll..text.bin','rb').read()
TEXT_VA=0x407c1000
md=Cs(CS_ARCH_ARM,CS_MODE_ARM); md.detail=False
def dis(name,textoff,n=0x70):
    print("\n===== %s @ textoff 0x%x (VA 0x%08x) ====="%(name,textoff,TEXT_VA+textoff))
    for ins in md.disasm(d[textoff:textoff+n],TEXT_VA+textoff):
        print("  0x%08x  %-8s %s"%(ins.address,ins.mnemonic,ins.op_str))
        if ins.mnemonic in ('bx','pop') and 'lr' in ins.op_str.lower(): print("   ^ret"); 
        if ins.mnemonic=='bx' and ins.op_str=='lr': break
dis("CApi_MakeCRC16",0x376c,0x40)
dis("CApi_MakeCRC32",0x37a4,0x40)
dis("CApi_GetSecretKeyForVerUp",0x37d8,0x80)

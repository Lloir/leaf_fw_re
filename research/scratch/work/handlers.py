import struct
from capstone import *
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
md=Cs(CS_ARCH_ARM,CS_MODE_THUMB); md.detail=True
def off(va): return va-BASE
def dis(handler_va,name,n=0x80):
    o=off(handler_va)
    print("\n===== %s handler @0x%08x (off 0x%x) ====="%(name,handler_va,o))
    print("raw:",code[o:o+32].hex(' '))
    for ins in md.disasm(code[o:o+n],handler_va):
        extra=""
        if 'ldr' in ins.mnemonic and '[pc' in ins.op_str:
            import re
            m=re.search(r'\[pc, #(-?0x[0-9a-fA-F]+|-?\d+)\]',ins.op_str)
            if m:
                imm=int(m.group(1),16) if 'x' in m.group(1) else int(m.group(1))
                tgt=((ins.address+4)&~3)+imm; oo=off(tgt)
                if 0<=oo<=len(code)-4:
                    v=struct.unpack_from('<I',code,oo)[0]; extra="  ; =0x%08x"%v
                    if 0x03b91000<=v<0x03b9e200:
                        so=v-BASE
                        if so==0x5b8: extra+=" (VerUp Secret KEY)"
                        elif so==0xd0: extra+=" (CRC32 table)"
        if ins.mnemonic in('pop','bx','b') and ('pc' in ins.op_str or 'lr' in ins.op_str):
            extra+="   <RET?>"
        print("  0x%08x %-8s %s%s"%(ins.address,ins.mnemonic,ins.op_str,extra))
dis(0x03b945c0,"CApi_MakeCRC16",0x60)
dis(0x03b94604,"CApi_MakeCRC32",0x60)
dis(0x03b970a8,"CApi_GetSecretKeyForVerUp",0x60)

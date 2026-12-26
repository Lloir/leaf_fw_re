import struct
from capstone import *
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
SEC_VA=0x03b91000   # extract offset 0 == this VA
md=Cs(CS_ARCH_ARM,CS_MODE_THUMB); md.detail=True
def off(va): return va-SEC_VA
def dis(va_start,length,name):
    print("\n===== %s  (VA 0x%08x) ====="%(name,va_start))
    o=off(va_start)
    for ins in md.disasm(code[o:o+length],va_start):
        extra=""
        if ins.mnemonic.startswith('ldr') and '[pc' in ins.op_str:
            import re
            m=re.search(r'\[pc, #(-?0x[0-9a-fA-F]+|-?\d+)\]',ins.op_str)
            if m:
                imm=int(m.group(1),16) if 'x' in m.group(1) else int(m.group(1))
                tgt=((ins.address+4)&~3)+imm; oo=off(tgt)
                if 0<=oo<=len(code)-4:
                    v=struct.unpack_from('<I',code,oo)[0]; extra="  ; =0x%08x"%v
                    # if points into section, show what
        print("  0x%08x  %-7s %s%s"%(ins.address,ins.mnemonic,ins.op_str,extra))
dis(0x03b93ae0,0x28,"CApi_MakeCRC16")
dis(0x03b93b08,0x28,"CApi_MakeCRC32")
dis(0x03b93b30,0xb4,"CApi_GetSecretKeyForVerUp")
dis(0x03b9405c,0x20,"CApi_SetKeyArrangement")
dis(0x03b9407c,0x60,"CApi_GetKeyArrangement")

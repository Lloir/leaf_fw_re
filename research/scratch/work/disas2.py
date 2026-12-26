from capstone import *
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
md=Cs(CS_ARCH_ARM,CS_MODE_THUMB); md.detail=True
def show(a0,a1,note):
    print("\n===== %s  [0x%08x..0x%08x] ====="%(note,BASE+a0,BASE+a1))
    for ins in md.disasm(code[a0:a1],BASE+a0):
        extra=""
        # resolve pc-relative literal loads
        if ins.mnemonic.startswith('ldr') and '[pc' in ins.op_str:
            import re
            m=re.search(r'#(-?0x[0-9a-f]+|-?\d+)',ins.op_str.split('[pc')[1])
            if m:
                imm=int(m.group(1),16) if 'x' in m.group(1) else int(m.group(1))
                tgt=((ins.address+4)&~3)+imm
                off=tgt-BASE
                if 0<=off<len(code)-3:
                    import struct; val=struct.unpack_from('<I',code,off)[0]
                    extra="   ; =[0x%08x]=0x%08x"%(tgt,val)
        print("0x%08x  %04x  %-8s %s%s"%(ins.address,int.from_bytes(ins.bytes[:2],'little'),ins.mnemonic,ins.op_str,extra))
show(0x3560,0x3640,"CRC-table region (crc ptr @0x3630)")
show(0x6040,0x6104,"KEY region (key ptr @0x60fc)")

import struct
from capstone import *
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
KEYP=0x03b915b8; CRCP=0x03b910d0
words=struct.unpack('<%dI'%(len(code)//4),code[:len(code)//4*4])
# find pool offsets
def find_word(val): return [i*4 for i,w in enumerate(words) if w==val]
keypool=find_word(KEYP); crcpool=find_word(CRCP)
print("key pool off:",[hex(x) for x in keypool],"-> VA",[hex(BASE+x) for x in keypool])
print("crc pool off:",[hex(x) for x in crcpool],"-> VA",[hex(BASE+x) for x in crcpool])
# scan for LDR-literal (16-bit 0x48xx and 32-bit F8DF/F85F) that targets these pools
hw=struct.unpack('<%dH'%(len(code)//2),code[:len(code)//2*2])
def ldr_targets():
    res=[]
    i=0
    while i<len(hw):
        h=hw[i]; pc=i*2
        if 0x4800<=h<=0x4FFF:
            imm8=h&0xFF; tgt=((pc+4)&~3)+imm8*4; res.append((pc,2,tgt,(h>>8)&7)); i+=1; continue
        if h in(0xF85F,0xF8DF) and i+1<len(hw):
            h2=hw[i+1]; imm12=h2&0xFFF; b=(pc+4)&~3
            tgt=b+imm12 if h==0xF8DF else b-imm12; res.append((pc,4,tgt,(h2>>12)&0xF)); i+=2; continue
        i+=1
    return res
lt=ldr_targets()
keyrefs=[x for x in lt if x[2] in keypool]
crcrefs=[x for x in lt if x[2] in crcpool]
print("LDRs loading KEY ptr:",[(hex(BASE+pc),sz,'r%d'%rt) for pc,sz,tgt,rt in keyrefs])
print("LDRs loading CRC ptr:",[(hex(BASE+pc),sz,'r%d'%rt) for pc,sz,tgt,rt in crcrefs])
# disassemble a window around the first key ref (function body)
md=Cs(CS_ARCH_ARM,CS_MODE_THUMB); md.detail=False
if keyrefs:
    kpc=keyrefs[0][0]
    start=max(0,kpc-0x120)
    # align to even
    start&=~1
    print("\n=== disasm around KEY ref @0x%08x ==="%(BASE+kpc))
    for ins in md.disasm(code[start:kpc+0x160],BASE+start):
        mark=" <== KEY LDR" if ins.address==BASE+kpc else ""
        print("0x%08x  %-10s %s%s"%(ins.address,ins.mnemonic,ins.op_str,mark))

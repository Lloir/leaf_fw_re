import struct
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000; N=len(code)
pools={0x3630:"CRCptr->0x3b910d0",0x60fc:"KEYptr->0x3b915b8"}
res=[]
for pc in range(0,N-3,2):
    h=struct.unpack_from('<H',code,pc)[0]
    # LDR16 literal
    if 0x4800<=h<=0x4FFF:
        tgt=((pc+4)&~3)+(h&0xFF)*4
        if tgt in pools: res.append((pc,"LDR16",(h>>8)&7,tgt))
    # LDR32 literal
    if h in(0xF85F,0xF8DF):
        h2=struct.unpack_from('<H',code,pc+2)[0]; imm=h2&0xFFF; b=(pc+4)&~3
        tgt=b+imm if h==0xF8DF else b-imm
        if tgt in pools: res.append((pc,"LDR32",(h2>>12)&0xF,tgt))
for pc,typ,rt,tgt in res:
    print("%-6s @0x%08x (off0x%x) -> r%d = [0x%08x] %s"%(typ,BASE+pc,pc,rt,BASE+tgt,pools[tgt]))
if not res: print("STILL none -> pools not loaded by PC-relative LDR anywhere in section")
# Also: maybe loaded relative to a GP/base register: search for the pool words referenced as offsets.
# And check: is there an EXPORT table pointing at a function? dump e32 exports later.

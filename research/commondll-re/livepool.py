import struct
from collections import Counter,defaultdict
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
hw=struct.unpack('<%dH'%(N//2), d[:N//2*2])
def w32(off):
    if off<0 or off+4>N: return None
    return struct.unpack_from('<I',d,off)[0]
live=Counter(); live_at=defaultdict(list)
M=len(hw)
i=0
while i<M:
    h=hw[i]
    pc=i*2
    # 16-bit LDR literal: 0x4800..0x4FFF
    if 0x4800<=h<=0x4FFF:
        imm8=h&0xFF; tgt=((pc+4)&~3)+imm8*4
        v=w32(tgt)
        if v is not None: live[v]+=1; live_at[v].append(pc)
        i+=1; continue
    # 32-bit LDR.W literal: first hw 0xF85F(U=0) or 0xF8DF(U=1)
    if h in (0xF85F,0xF8DF) and i+1<M:
        h2=hw[i+1]; imm12=h2&0xFFF
        base=(pc+4)&~3
        tgt=base+imm12 if h==0xF8DF else base-imm12
        v=w32(tgt)
        if v is not None: live[v]+=1; live_at[v].append(pc)
        i+=2; continue
    i+=1
print("live literal pointers (distinct values):",len(live))
lset=set(live)
CRC=0x4802d0; KEY=0x4807b8
cands=[B for B in (W-CRC for W in lset) if (B+KEY)&0xffffffff in lset or (B+KEY) in lset]
print("bases referencing BOTH crc-table and key (live):",len(cands))
land={"Flasher":0x622ffc,"UPDATE.DAT":0x6208f8,"license":0x622db5,"Backuping":0x6229dc,"VerUpStr":0x4807b8,"CRCtbl":0x4802d0}
scored=sorted(((sum(1 for o in land.values() if (B+o)&0xffffffff in lset or (B+o) in lset),B) for B in set(cands)),reverse=True)
for sc,B in scored[:15]:
    print("B=0x%08x score=%d"%(B&0xffffffff,sc))
# Also: just list what strings/data the live pointers reference under NO base assumption won't work;
# show top live pointer values
print("top live pointer values:",[ (hex(v),c) for v,c in live.most_common(12)])

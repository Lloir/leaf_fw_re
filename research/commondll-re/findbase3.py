import struct
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d); words=struct.unpack('<%dI'%(N//4), d[:N//4*4])
wset=set(words)
from collections import defaultdict
widx=defaultdict(list)
for i,w in enumerate(words): widx[w].append(i*4)
CRC=0x4802d0; KEY=0x4807b8
cands=[]
for W in wset:
    B=W-CRC
    if (B+KEY)&0xffffffff in wset or (B+KEY) in wset:
        cands.append(B)
print("bases referencing BOTH crc-table and key:",len(cands))
# score each base by how many OTHER known landmarks resolve
land={"Flasher":0x622ffc,"UPDATE.DAT":0x6208f8,"license":0x622db5,"Backuping":0x6229dc,
      "CRCtbl2":0x446728,"VerUpStr":0x4807b8}
scored=[]
for B in cands:
    sc=sum(1 for o in land.values() if (B+o) in wset)
    scored.append((sc,B))
scored.sort(reverse=True)
for sc,B in scored[:20]:
    print("B=0x%08x score=%d  crcPtr@%s keyPtr@%s"%(
        B&0xffffffff,sc,
        [hex(x) for x in widx.get((B+CRC)&0xffffffff,widx.get(B+CRC,[]))[:3]],
        [hex(x) for x in widx.get((B+KEY)&0xffffffff,widx.get(B+KEY,[]))[:3]]))

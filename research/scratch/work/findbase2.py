import struct, collections
data=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(data)
words=struct.unpack('<%dI'%(N//4), data[:N//4*4])
wset=set(words)
anchors=[0x622ffc,0x6208f8,0x6229dc,0x622db5]
# base B valid if (B+rel) in wset for as many anchors as possible
from collections import Counter
cand=Counter()
for R in anchors:
    for W in wset:
        b=W-R
        if 0<b<0x100000000:
            cand[b]+=1
# keep bases hit by >=3 anchors
best=[(b,c) for b,c in cand.items() if c>=3]
best.sort(key=lambda x:-x[1])
print("bases hit by >=3 anchors:",len(best))
for b,c in best[:40]:
    pts=[(R,b+R) for R in anchors if (b+R) in wset]
    print("B=0x%08x anchors=%d -> %s"%(b,c,["0x%x@0x%x"%(v,R) for R,v in pts]))

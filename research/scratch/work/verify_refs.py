import struct
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
DELTA=0x253200   # carve_off = ref + DELTA ; ref = carve_off - DELTA
def ref_of(carve_off): return (carve_off - DELTA)&0xffffffff
words=struct.unpack('<%dI'%(N//4), d[:N//4*4])
# build index: value -> list of carve offsets where that 4-aligned word occurs
from collections import defaultdict
widx=defaultdict(list)
for i,w in enumerate(words): widx[w].append(i*4)
def find_refs(carve_off):
    return widx.get(ref_of(carve_off),[])
for name,off in [("VerUp Secret KEY",0x4807b8),("Flasher",0x622ffc),("UPDATE.DAT",0x6208f8),
                 ("license",0x622db5),("Backuping",0x6229dc)]:
    r=find_refs(off)
    print("%-18s carve0x%06x ref=0x%06x  %d literal-refs: %s"%(name,off,ref_of(off),len(r),[hex(x) for x in r[:8]]))

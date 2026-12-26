import struct
d=open('/tmp/claude-1000/s/259610459525/scratchpad/ru_full_rom.bin','rb').read()
# find ECEC + romhdr
i=d.find(b'ECEC'); lb=struct.unpack_from('<I',d,i+4)[0]; rho=struct.unpack_from('<I',d,i+8)[0]
start=i-0x40; LoadOffset=lb-rho
def off(va): return start+(va-LoadOffset)
hdr=start+rho
nm=struct.unpack_from('<I',d,hdr+0x10)[0]
toc=hdr+0x54
mods=[]
for k in range(nm):
    e=d[toc+k*0x20:toc+k*0x20+0x20]
    attr,t1,t2,fsize,namep,e32,o32,load=struct.unpack('<8I',e)
    no=off(namep); name=d[no:no+64].split(b'\0')[0].decode('latin1','replace') if 0<=no<len(d) else '?'
    mods.append((name,e32,o32,load,fsize))
print("modules:",len(mods))
import re
# flag navissan/licence/carplay/activation modules
for name,e32,o32,load,fsize in mods:
    if re.search('(navi.?ssan|licen|activ|dat8|verup|carplay|iap|adcl|unlock|antithe|updat|prg|screenstate|system)',name,re.I):
        print("  %-28s load=0x%08x size=%d"%(name,load,fsize))
# which module contains the DAT8 rdata 0x8b585a8a? (by load VA range using e32 vsize)
print("\n=== module owning VA 0x8b585a8a (DAT8), 0x89c1c3e1 (RcvSystemActivate) ===")
def e32_vsize(e32):
    b=d[off(e32):off(e32)+0x6c]; return struct.unpack_from('<I',b,0x14)[0], struct.unpack_from('<I',b,8)[0]  # vsize, vbase
for target,tn in [(0x8b585a8a,'DAT8'),(0x89c1c3e1,'RcvSystemActivate'),(0x8a39d114,'ADCL'),(0x8a3994f8,'iAP2')]:
    best=None
    for name,e32,o32,load,fsize in mods:
        try: vsize,vbase=e32_vsize(e32)
        except: continue
        if load and load<=target<load+0x400000: # within 4MB of load
            if best is None or load>best[1]: best=(name,load)
    print("  %-20s -> %s"%(tn,best))
open('/tmp/claude-1000/s/259610459525/scratchpad/ru_full_modnames.txt','w').write('\n'.join(m[0] for m in mods))

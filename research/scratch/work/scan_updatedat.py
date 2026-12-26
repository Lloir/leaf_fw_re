import os,struct,time
IMG='/srv/storage/upload/ru-flash-work/UPDATE.DAT'
sz=os.path.getsize(IMG); f=open(IMG,'rb')
print("UPDATE.DAT size=%d (%.1f MB)"%(sz,sz/1048576))
print("first 16 bytes:",f.read(16).hex(' '))
# entropy sample
import collections,math
f.seek(sz//2); s=f.read(65536); c=collections.Counter(s); e=-sum((v/len(s))*math.log2(v/len(s)) for v in c.values())
print("mid-file entropy: %.2f bits/byte (8=encrypted/compressed)"%e)
# scan for MTCP nav + ECEC + G218 + MTCP
f.seek(0); pos=0; chunk=128*1024*1024; t0=time.time(); hits={'MTCP':[],'ECEC':[],'G218ENNI':[],'G214ELNI':[],'DAT8':[]}
while pos<sz and time.time()-t0<160:
    f.seek(pos); b=f.read(chunk+0x400)
    if not b: break
    for sig in hits:
        i=0
        while len(hits[sig])<8:
            j=b.find(sig.encode(),i)
            if j<0: break
            hits[sig].append(pos+j); i=j+1
    pos+=chunk
for sig,hs in hits.items():
    print("%-10s %d hits: %s"%(sig,len(hs),[hex(x) for x in hs[:6]]))

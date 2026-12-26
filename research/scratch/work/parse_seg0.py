import struct,sys
d=open(sys.argv[1],'rb').read()
# find ECEC with valid romhdr
best=None
o=0
while True:
    i=d.find(b'ECEC',o)
    if i<0: break
    o=i+1
    if i<0x40: continue
    loadBase=struct.unpack_from('<I',d,i+4)[0]; romHdrOff=struct.unpack_from('<I',d,i+8)[0]
    start=i-0x40; hdr=start+romHdrOff
    if 0<=hdr<len(d)-0x40:
        pf,pl,nm=struct.unpack_from('<III',d,hdr+8)
        if 0x88000000<=pf<=0x88ffffff and pf<pl and 0<nm<3000:
            best=(start,loadBase,romHdrOff,pf,pl,nm,hdr); break
if not best: print("no valid ECEC ROM"); sys.exit()
start,loadBase,romHdrOff,pf,pl,nm,hdr=best
LoadOffset=loadBase-romHdrOff
def off(va): return start+(va-LoadOffset)
print("ROM start=0x%x physfirst=0x%08x nummods=%d"%(start,pf,nm))
# TOC entries right after romhdr. romhdr size 0x54. toc at hdr+0x54
toc=hdr+0x54
mods=[]
for k in range(nm):
    e=d[toc+k*0x20:toc+k*0x20+0x20]
    if len(e)<0x20: break
    attr,t1,t2,fsize,namep,e32,o32,load=struct.unpack('<8I',e)
    no=off(namep)
    name=d[no:no+48].split(b'\x00')[0].decode('latin1','replace') if 0<=no<len(d) else '?'
    mods.append(name)
open(sys.argv[2],'w').write('\n'.join(sorted(set(mods))))
print("modules:",len(mods))

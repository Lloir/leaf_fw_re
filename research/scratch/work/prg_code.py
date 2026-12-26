import mmap,struct
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
segs=[(0x324,0x08000000,0x8000000),(0x8000324,0x10000000,0x8000000),(0x10000324,0x18000000,0x800000),
      (0x10800324,0x18800040,0x7fffc0),(0x110002e4,0x40000000,0x40000000),(0x510002e4,0x90000000,0x8000000)]
def off2va(o):
    for po,pv,pf in segs:
        if po<=o<po+pf: return pv+(o-po)
    return None
def va2off(va):
    for po,pv,pf in segs:
        if pv<=va<pv+pf: return po+(va-pv)
    return None
# search for pointers to the watermark strings (absolute refs in code)
for lbl,va in [("Unlicensed",0x0b6d3f5c),("qr.navissan",0x0b6d3f20),("verr",0x0b6d3d68),("fmt_qr",0x0b6d4018)]:
    needle=struct.pack('<I',va); hits=[];o=0
    while len(hits)<10:
        i=mm.find(needle,o)
        if i<0:break
        hits.append(i);o=i+1
    print("%-14s VA0x%08x refs: %s"%(lbl,va,[hex(off2va(h)) for h in hits if off2va(h)]))
# map ARM prologue density near the module (0x0b600000-0x0b700000)
print("\nARM STMFD density per 0x1000 near module:")
for va in range(0x0b680000,0x0b6e0000,0x1000):
    o=va2off(va); 
    if o is None: continue
    c=mm[o:o+0x1000]; w=struct.unpack('<%dI'%(len(c)//4),c[:len(c)//4*4])
    arm=sum(1 for x in w if (x&0xFFFF0000)==0xE92D0000 and (x&0x4000))
    if arm>3: print("  VA 0x%08x STMFD=%d"%(va,arm))
mm.close(); f.close()

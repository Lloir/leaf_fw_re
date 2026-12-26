import mmap,struct
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
segs=[(0x324,0x08000000,0x8000000),(0x8000324,0x10000000,0x8000000),(0x10000324,0x18000000,0x800000),
      (0x10800324,0x18800040,0x7fffc0),(0x110002e4,0x40000000,0x40000000),(0x510002e4,0x90000000,0x8000000)]
def off2va(o):
    for po,pv,pf in segs:
        if po<=o<po+pf: return pv+(o-po)
    return None
for s in ["Unlicensed","nlicensed","LIC Area","<<<",">>>","LIC Area: ","Licensed","licensed",
          "Unlicensed version","LIC Area:"]:
    for enc,tag in [("asc",s.encode('latin1')),("u16",s.encode('utf-16-le'))]:
        hits=[]; o=0
        while len(hits)<6:
            i=mm.find(tag,o)
            if i<0: break
            hits.append(i); o=i+1
        if hits:
            print("%-20s[%s] %d: %s"%(s,enc,len(hits),[(hex(h),hex(off2va(h)) if off2va(h) else '?') for h in hits[:5]]))
mm.close(); f.close()

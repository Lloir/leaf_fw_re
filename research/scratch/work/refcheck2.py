import mmap,struct
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
segs=[(0x324,0x08000000,0x8000000),(0x8000324,0x10000000,0x8000000),(0x10000324,0x18000000,0x800000),
      (0x10800324,0x18800040,0x7fffc0),(0x110002e4,0x40000000,0x40000000),(0x510002e4,0x90000000,0x8000000)]
def off2va(o):
    for po,pv,pf in segs:
        if po<=o<po+pf: return pv+(o-po)
    return None
# find all string copies + their refs
for label,needle in [("Unlicensed",b"<<<Unlicensed version>>>"),("DAT8magic",struct.pack('<I',0x38544144)),("LICfmt",b"LIC Area: %X")]:
    o=0; copies=[]
    while True:
        i=mm.find(needle,o)
        if i<0: break
        copies.append(off2va(i)); o=i+1
    print("%s copies(VA): %s"%(label,[hex(c) for c in copies if c]))
    for va in copies:
        if va is None: continue
        needle2=struct.pack('<I',va); refs=[]; o=0
        while len(refs)<6:
            j=mm.find(needle2,o)
            if j<0: break
            refs.append(off2va(j)); o=j+1
        if refs: print("   -> refs to 0x%08x: %s"%(va,[hex(r) for r in refs if r]))
mm.close(); f.close()

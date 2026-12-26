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
# find distinctive PRGUpdate strings to locate the running module
for s in [b"Remove SD, upload",b"UPDATE.DAT found at",b"version error",b"SystemSD\\MMAIN",
          b"<<<Unlicensed version>>>",b"https://qr.navissan.com/",b"%cv=%X&m=%X&sn=%s"]:
    hits=[];o=0
    while len(hits)<4:
        i=mm.find(s,o)
        if i<0:break
        hits.append(i);o=i+1
    print("%-30s %d: %s"%(s[:28].decode('latin1','replace'),len(hits),[hex(off2va(h)) for h in hits if off2va(h)]))
mm.close(); f.close()

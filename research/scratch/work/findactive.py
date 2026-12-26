import struct,mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
# ELF seg map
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
# find ALL key copies
keys=[]; off=0
while True:
    i=mm.find(b"VerUp Secret KEY",off)
    if i<0: break
    keys.append(i); off=i+1
print("key copies:",[(hex(k),hex(off2va(k)) if off2va(k) else "?") for k in keys])
# for each key VA, search whole dump for a pointer to it
for k in keys:
    va=off2va(k)
    if va is None: continue
    needle=struct.pack('<I',va)
    hits=[]; o=0
    while len(hits)<6:
        j=mm.find(needle,o)
        if j<0: break
        hits.append(j); o=j+1
    print("key VA 0x%08x  ptr-refs: %s"%(va,[(hex(h),hex(off2va(h)) if off2va(h) else "?") for h in hits]))
mm.close(); f.close()

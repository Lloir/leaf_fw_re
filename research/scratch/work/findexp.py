import struct,mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
segs=[(0x324,0x08000000,0x8000000),(0x8000324,0x10000000,0x8000000),(0x10000324,0x18000000,0x800000),
      (0x10800324,0x18800040,0x7fffc0),(0x110002e4,0x40000000,0x40000000),(0x510002e4,0x90000000,0x8000000)]
def off2va(o):
    for po,pv,pf in segs:
        if po<=o<po+pf: return pv+(o-po)
    return None
for name in [b"CApi_GetSecretKeyForVerUp",b"CApi_MakeCRC32",b"CApi_SetKeyArrangement",b"CApi_GetSecretKeyForVerUp\x00"]:
    hits=[]; o=0
    while len(hits)<6:
        i=mm.find(name,o)
        if i<0: break
        hits.append(i); o=i+1
    print("%-30s %d hits: %s"%(name.decode('latin1','replace').strip('\x00'),len(hits),[(hex(h),hex(off2va(h)) if off2va(h) else '?') for h in hits]))
mm.close(); f.close()

import mmap,struct
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
segs=[(0x324,0x08000000,0x8000000),(0x8000324,0x10000000,0x8000000),(0x10000324,0x18000000,0x800000),
      (0x10800324,0x18800040,0x7fffc0),(0x110002e4,0x40000000,0x40000000),(0x510002e4,0x90000000,0x8000000)]
def off2va(o):
    for po,pv,pf in segs:
        if po<=o<po+pf: return pv+(o-po)
    return None
# find ALL copies of VerUp Secret KEY (commondll runtime data)
hits=[]; o=0
while True:
    i=mm.find(b'VerUp Secret KEY',o)
    if i<0: break
    hits.append(i); o=i+1
print("VerUp Secret KEY copies:",[(hex(h),hex(off2va(h)) if off2va(h) else '?') for h in hits])
# also CApi_GetSecretKeyForVerUp export name (to find commondll export table runtime)
o=0;hits2=[]
while len(hits2)<6:
    i=mm.find(b'CApi_GetSecretKeyForVerUp',o)
    if i<0: break
    hits2.append(i);o=i+1
print("export-name copies:",[(hex(h),hex(off2va(h)) if off2va(h) else '?') for h in hits2])
mm.close(); f.close()

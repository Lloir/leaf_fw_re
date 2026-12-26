import mmap,struct
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
segs=[(0x324,0x08000000,0x8000000),(0x8000324,0x10000000,0x8000000),(0x10000324,0x18000000,0x800000),
      (0x10800324,0x18800040,0x7fffc0),(0x110002e4,0x40000000,0x40000000),(0x510002e4,0x90000000,0x8000000)]
def off2va(o):
    for po,pv,pf in segs:
        if po<=o<po+pf: return pv+(o-po)
    return None
# string VAs in the 0x0b6d3xxx copy
strvas={"Unlicensed":0x0b6d3f5f,"LIC Area:%X":0x0b6d3ff4,"navissan_url":0x0b6d3f5f-0x100+0x1,
        "License Expired":0x0b6d3f5f-0x1c}  # approx; compute precisely below
# recompute from the dump copy base 0xb6d3f5f corresponds to "<<<Unlicensed version>>>" start
base_unlic=0x0b6d3f5f
targets={
 "<<<Unlicensed version>>>":base_unlic,
 "<<<License Expired %s>>>":base_unlic-0x1c,      # from dump: License Expired at +0x264, Unlic at +0x280 => -0x1c
 "https://qr.navissan.com/":base_unlic-0x1c-0x40, # at +0x244
 "LIC Area: %X":0x0b6d3f5f+ (0x36d4318-0x36d4283), # +0x95
}
for lbl,va in targets.items():
    needle=struct.pack('<I',va); hits=[]; o=0
    while len(hits)<8:
        i=mm.find(needle,o)
        if i<0: break
        hits.append(i); o=i+1
    print("%-26s VA0x%08x -> %d ptr-refs: %s"%(lbl,va,len(hits),[hex(off2va(h)) for h in hits[:8] if off2va(h)]))
mm.close(); f.close()

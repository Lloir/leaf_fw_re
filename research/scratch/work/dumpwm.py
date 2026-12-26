import mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
def dump(off,n,lbl):
    print("\n=== %s (file 0x%x) ==="%(lbl,off))
    region=mm[off-0x80:off+n]
    # print as text with offsets, showing printable runs
    import re
    for m in re.finditer(rb'[\x20-\x7e]{4,}', region):
        print("  +0x%04x: %s"%(off-0x80+m.start(), m.group().decode('latin1')))
dump(0x36d4283,0x300,"template-copy 0xb6d3f5f")
dump(0x47e30643,0x400,"screenbuf 0x76e3035f")
mm.close(); f.close()

import struct
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); h=f.read(0x40)
assert h[:4]==b'\x7fELF'
is64=h[4]==2
e_phoff=struct.unpack_from('<Q' if is64 else '<I',h,0x20 if is64 else 0x1c)[0]
e_phentsize,e_phnum=struct.unpack_from('<HH',h,0x36 if is64 else 0x2a)
print("ELF%d phoff=0x%x phnum=%d phentsize=%d"%(64 if is64 else 32,e_phoff,e_phnum,e_phentsize))
f.seek(e_phoff); ph=f.read(e_phentsize*e_phnum)
segs=[]
for i in range(e_phnum):
    o=i*e_phentsize
    if is64:
        p_type,p_flags=struct.unpack_from('<II',ph,o)
        p_offset,p_vaddr,p_paddr,p_filesz,p_memsz=struct.unpack_from('<QQQQQ',ph,o+8)
    else:
        p_type,p_offset,p_vaddr,p_paddr,p_filesz,p_memsz,p_flags,p_align=struct.unpack_from('<IIIIIIII',ph,o)
    if p_type==1:
        segs.append((p_offset,p_vaddr,p_filesz))
def off2va(off):
    for po,pv,pf in segs:
        if po<=off<po+pf: return pv+(off-po)
    return None
for off in [0x43cc10,0x43c48c,0x461c10]:
    print("file 0x%x -> VA 0x%s"%(off, ("%08x"%off2va(off)) if off2va(off) else "??"))
# show a few segs
print("segments (off,va,filesz):")
for s in segs[:12]: print("  off0x%x va0x%08x sz0x%x"%s)
f.close()

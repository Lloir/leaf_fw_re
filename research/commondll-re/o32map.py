import struct
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb')
romstart=0x3e00200; physfirst=0x88000000
def va2phys(va): return romstart+(va-physfirst)
def rd(phys,n):
    f.seek(phys); return f.read(n)
def rdva(va,n): return rd(va2phys(va),n)
toc_va=0x88050ff8
h=rdva(toc_va,0x58)
nummods=struct.unpack_from('<I',h,0x10)[0]
SZ=0x54
toc_arr=toc_va+SZ
mods=[]
for i in range(nummods):
    e=rdva(toc_arr+i*0x20,0x20)
    attr,t1,t2,fsize,namep,e32,o32,loadoff=struct.unpack('<8I',e)
    name=rdva(namep,64).split(b'\0')[0].decode('latin1','replace')
    mods.append((name,e32,o32,loadoff,fsize))
# e32_rom has objcnt at some offset; parse e32 to get number of o32 sections
# e32_rom layout: e32_objcnt (USHORT) at 0x00, ... Actually:
# struct e32_rom { unsigned short e32_objcnt; unsigned short e32_imageflags; unsigned long e32_entryrva; unsigned long e32_vbase; unsigned short e32_subsysmajor; unsigned short e32_subsysminor; unsigned long e32_stackmax; unsigned long e32_vsize; unsigned long e32_sect14rva; unsigned long e32_sect14size; unsigned long e32_timestamp; struct info e32_unit[9]; unsigned short e32_subsys; }
def parse_e32(e32va):
    b=rdva(e32va,0x6c)
    objcnt=struct.unpack_from('<H',b,0)[0]
    vbase=struct.unpack_from('<I',b,8)[0]
    return objcnt,vbase
targets={"KEY(VerUp)":0x882805b8,"CRCtbl":0x882800d0,"Flasher":0x88000000+(0x4222ffc-0x3e00200),
         "license":0x88000000+(0x4222db5-0x3e00200),"UPDATE.DAT":0x88000000+(0x42208f8-0x3e00200)}
print("targets(ROM-VA):",{k:hex(v) for k,v in targets.items()})
found={}
for name,e32,o32,loadoff,fsize in mods:
    try: objcnt,vbase=parse_e32(e32)
    except: continue
    for s in range(objcnt):
        o=rdva(o32+s*24,24)
        vsize,rva,psize,dataptr,realaddr,flags=struct.unpack('<6I',o)
        for tn,tva in targets.items():
            if dataptr<=tva<dataptr+psize:
                found[tn]=(name,s,rva,psize,dataptr,loadoff,vbase,flags,tva-dataptr)
for tn,info in found.items():
    name,s,rva,psize,dataptr,loadoff,vbase,flags,delta=info
    va_in_mod=vbase+rva+delta
    print("%-12s in %-18s sect%d rva=0x%x psize=0x%x dataptr=0x%08x vbase=0x%08x flags=0x%x -> VAinModule=0x%08x (loadoff=0x%08x)"%(
        tn,name,s,rva,psize,dataptr,vbase,flags,va_in_mod,loadoff))
for tn in targets:
    if tn not in found: print("%-12s NOT in any XIP o32 section (maybe compressed module)"%tn)
f.close()

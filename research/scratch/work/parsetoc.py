import struct
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb')
def rd(phys,n):
    f.seek(phys); return f.read(n)
# region: sig at phys 0x3e00240, romstart_phys=0x3e00200, TOC VA=0x88050ff8
romstart=0x3e00200
# find physfirst by trying physfirst=0x88000000 mapping
# candidate: ROMHDR phys = romstart + (TOC_VA - physfirst)
for physfirst in [0x88000000]:
    toc_va=0x88050ff8
    hdr_phys=romstart+(toc_va-physfirst)
    h=rd(hdr_phys,0x58)
    (dllfirst,dlllast,pf,pl,nummods,ramstart,ramfree,ramend,ulCopyEntries,ulCopyOffset,
     ulProfileLen,ulProfileOffset,numfiles,ulKernelFlags,ulFSRamPercent,ulDrivglobStart,
     ulDrivglobLen)=struct.unpack_from('<17I',h,0)
    cpu,misc=struct.unpack_from('<HH',h,0x44)
    print("physfirst=0x%08x physlast=0x%08x nummods=%d numfiles=%d cpu=0x%x hdr_phys=0x%08x"%(pf,pl,nummods,numfiles,cpu,hdr_phys))
    if not (0x88000000<=pf<=0x88ffffff and nummods<2000): 
        print("  (implausible, skipping)"); continue
    def va2phys(va): return romstart+(va-physfirst)
    # TOCentry array right after ROMHDR (size 0x54? use 0x54). Actually ROMHDR size up to drivglob = 0x44, then cpu/misc +... Standard sizeof(ROMHDR)=0x54 (84). TOC starts at toc_va+0x54? No: pTOC points AT ROMHDR; TOCentries follow immediately.
    SZ=0x54
    toc_arr_va=toc_va+SZ
    ents=[]
    for i in range(nummods):
        e=rd(va2phys(toc_arr_va+i*0x20),0x20)
        attr,t1,t2,fsize,namep,e32,o32,loadoff=struct.unpack('<IIIIIII I'.replace(' ',''),e)
        name=b''
        try:
            nb=rd(va2phys(namep),64); name=nb.split(b'\0')[0]
        except: pass
        ents.append((name,e32,o32,loadoff,fsize))
    for name,e32,o32,loadoff,fsize in ents:
        n=name.decode('latin1','replace')
        if any(k in n.lower() for k in ['flash','updat','nk','common','navis','coredll','license','ce','dll','exe']) or True:
            pass
    # print all module names + load addr
    for name,e32,o32,loadoff,fsize in ents:
        print("  %-20s load=0x%08x e32=0x%08x o32=0x%08x size=%d"%(name.decode('latin1','replace'),loadoff,e32,o32,fsize))
f.close()

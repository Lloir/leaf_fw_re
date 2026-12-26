import struct
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb')
romstart=0x3e00200; physfirst=0x88000000
def va2phys(va): return romstart+(va-physfirst)
def rd(phys,n): f.seek(phys); return f.read(n)
def rdva(va,n): return rd(va2phys(va),n)
# commondll e32=0x8810cb90 o32=0x8810cb48 loadoff=0x884d4000
e32=0x8810cb90; o32=0x8810cb48; loadoff=0x884d4000
b=rdva(e32,0x6c)
objcnt=struct.unpack_from('<H',b,0)[0]
vbase=struct.unpack_from('<I',b,8)[0]
print("commondll objcnt=%d vbase=0x%08x"%(objcnt,vbase))
# e32_unit[9] starts at offset 0x18? layout: after fixed fields. Standard e32_rom:
# 0x00 objcnt(H),0x02 imageflags(H),0x04 entryrva(I),0x08 vbase(I),0x0c subsysmajor(H),0x0e subsysminor(H),
# 0x10 stackmax(I),0x14 vsize(I),0x18 sect14rva(I),0x1c sect14size(I),0x20 timestamp(I),0x24 e32_unit[9]{rva,size}...
units=[]
for k in range(9):
    rva,size=struct.unpack_from('<II',b,0x24+k*8)
    units.append((rva,size))
expdir_rva,expdir_size=units[0]
print("export dir rva=0x%x size=0x%x (vbase-relative)"%(expdir_rva,expdir_size))
# sections
secs=[]
for s in range(objcnt):
    o=rdva(o32+s*24,24)
    vsize,rva,psize,dataptr,realaddr,flags=struct.unpack('<6I',o)
    secs.append((vsize,rva,psize,dataptr,flags))
    print("  sect%d vsize=0x%x rva=0x%x psize=0x%x dataptr=0x%08x flags=0x%08x"%(s,vsize,rva,psize,dataptr,flags))
def rva2dataptr(rva):
    for vsize,srva,psize,dataptr,flags in secs:
        if srva<=rva<srva+max(vsize,psize): return dataptr+(rva-srva)
    return None
# read export directory (IMAGE_EXPORT_DIRECTORY) at expdir_rva
edp=rva2dataptr(expdir_rva)
ed=rdva(edp,40)
(char,ts,maj,mi,namerva,ordbase,naddr,nname,addrrva,namerva,ordrva)=struct.unpack('<IIHHIIIIIII',ed)
print("export: nfuncs=%d nnames=%d ordbase=%d"%(naddr,nname,ordbase))
nameptrs=struct.unpack('<%dI'%nname, rdva(rva2dataptr(namerva),4*nname))
ords=struct.unpack('<%dH'%nname, rdva(rva2dataptr(ordrva),2*nname))
funcs=struct.unpack('<%dI'%naddr, rdva(rva2dataptr(addrrva),4*naddr))
names=[]
for i in range(nname):
    nm=rdva(rva2dataptr(nameptrs[i]),80).split(b'\0')[0].decode('latin1','replace')
    frva=funcs[ords[i]]
    names.append((nm,frva))
# show interesting ones
import re
for nm,frva in sorted(names,key=lambda x:x[1]):
    if re.search('(VerUp|Secret|Crc|CRC|Key|Cipher|Enc|Dec|License|Licen|Dat|Auth|Act)',nm,re.I):
        print("  %-40s rva=0x%x VA(vbase)=0x%08x VA(load)=0x%08x"%(nm,frva,vbase+frva,loadoff+frva))
print("TOTAL exports:",len(names))
f.close()

import struct,re
IMG='/home/lloir/leaf_fw/firmware/872RU_20230625.img'
f=open(IMG,'rb')
romstart=0x14600200; physfirst=0x88000000; pToc=0x88352000
def phys(va): return romstart+(va-physfirst)
def rdva(va,n): f.seek(phys(va)); return f.read(n)
h=rdva(pToc,0x58); nummods=struct.unpack_from('<I',h,0x10)[0]
arr=pToc+0x54
# find commondll TOC entry
e32=o32=loadoff=None
for i in range(nummods):
    e=rdva(arr+i*0x20,0x20); attr,t1,t2,fsize,namep,_e32,_o32,_load=struct.unpack('<8I',e)
    name=rdva(namep,48).split(b'\0')[0].decode('latin1','replace')
    if name=='commondll.dll':
        e32,o32,loadoff=_e32,_o32,_load; break
b=rdva(e32,0x6c); objcnt=struct.unpack_from('<H',b,0)[0]; vbase=struct.unpack_from('<I',b,8)[0]
units=[struct.unpack_from('<II',b,0x24+k*8) for k in range(9)]
exprva,expsz=units[0]
print("commondll(main) vbase=0x%08x objcnt=%d exportdir rva=0x%x size=0x%x"%(vbase,objcnt,exprva,expsz))
secs=[]
for s in range(objcnt):
    o=rdva(o32+s*24,24); vsize,rva,psize,dp,ra,fl=struct.unpack('<6I',o); secs.append((vsize,rva,psize,dp,fl))
    print("  sect%d rva=0x%x vsize=0x%x psize=0x%x flags=0x%08x comp=%s"%(s,rva,vsize,psize,fl,'C' if psize<vsize else '.'))
def rva2dp(rva):
    for vsize,srva,psize,dp,fl in secs:
        if srva<=rva<srva+max(vsize,psize): return dp+(rva-srva)
    return None
# export dir is in a section; but sections may be compressed -> need decompressed. Use the decompressed PE instead.
# read export dir from decompressed PE file (main_commondll.dll) which Ghidra said has it at RVA? bogus.
# Instead parse from decompressed sections on disk mapped by rva.
import glob,os
# map decompressed sections by (name) - we know rva from secs above; load section bytes
# sections files: out/commondll.dll..text.bin (rva 0x1000), ..data.bin etc. Need rva per file.
# Build rva->bytes using secs order & section kind. Simpler: reconstruct flat image from PE file.
pe=open('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/pe/main_commondll.dll','rb').read()
# PE sections: parse headers to map rva->fileoff
pe_off=0  # our buildE32Header wrote 'PE\0\0' at start (no MZ). opthdr 0xe0, then sections at 4+20+0xe0=... 
# COFF: at 0: 'PE\0\0'(4), machine(2)@4, nsec(2)@6 ... opthdr size@20
nsec=struct.unpack_from('<H',pe,6)[0]; opthdrsz=struct.unpack_from('<H',pe,20)[0]
secoff=24+opthdrsz
imgsecs=[]
for s in range(nsec):
    o=secoff+s*40; nm=pe[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ptr=struct.unpack_from('<IIII',pe,o+8)
    imgsecs.append((nm,va,rs,ptr,vs))
def rva2fileoff(rva):
    for nm,va,rs,ptr,vs in imgsecs:
        if va<=rva<va+max(vs,rs): return ptr+(rva-va)
    return None
# export dir at exprva (vbase-relative RVA). In PE, data dir export rva = units[0][0]
eo=rva2fileoff(exprva)
if eo is None:
    print("export dir rva 0x%x not in PE sections: %s"%(exprva,[(n,hex(v)) for n,v,_,_,_ in imgsecs])); 
else:
    ed=pe[eo:eo+40]
    char,ts,maj,mi,namerva,ordbase,naddr,nname,addrrva,nameprva,ordrva=struct.unpack('<IIHHIIIIIII',ed)
    print("exports: naddr=%d nname=%d ordbase=%d"%(naddr,nname,ordbase))
    def rd(rva,n): o=rva2fileoff(rva); return pe[o:o+n]
    nameptrs=struct.unpack('<%dI'%nname,rd(nameprva,4*nname))
    ords=struct.unpack('<%dH'%nname,rd(ordrva,2*nname))
    funcs=struct.unpack('<%dI'%naddr,rd(addrrva,4*naddr))
    for i in range(nname):
        nm=rd(nameptrs[i],64).split(b'\0')[0].decode('latin1','replace')
        frva=funcs[ords[i]]
        if re.search('(verup|secret|crc|key|cipher|licen|dat|activ|check)',nm,re.I):
            print("  %-34s rva=0x%x VA=0x%08x"%(nm,frva,vbase+frva))
f.close()

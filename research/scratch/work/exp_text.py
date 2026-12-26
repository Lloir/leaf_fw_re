import struct,re
d=open('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/out/commondll.dll..text.bin','rb').read()
VBASE=0x407c0000; TEXT_RVA=0x1000
def rva2off(rva): return rva-TEXT_RVA
def rd(rva,n): o=rva2off(rva); return d[o:o+n]
eo=rva2off(0x24130)
ed=d[eo:eo+40]
char,ts,maj,mi,namerva,ordbase,naddr,nname,addrrva,nameprva,ordrva=struct.unpack('<IIHHIIIIIII',ed)
print("exports naddr=%d nname=%d ordbase=%d"%(naddr,nname,ordbase))
nameptrs=struct.unpack('<%dI'%nname,rd(nameprva,4*nname))
ords=struct.unpack('<%dH'%nname,rd(ordrva,2*nname))
funcs=struct.unpack('<%dI'%naddr,rd(addrrva,4*naddr))
allv={}
for i in range(nname):
    nm=rd(nameptrs[i],64).split(b'\0')[0].decode('latin1','replace')
    frva=funcs[ords[i]]
    allv[nm]=frva
# print cipher-relevant
for nm,frva in sorted(allv.items(),key=lambda x:x[1]):
    if re.search('(verup|secret|crc|key|cipher|licen|dat|activ|check|smd)',nm,re.I):
        print("  %-36s rva=0x%-6x VA=0x%08x textoff=0x%x"%(nm,frva,VBASE+frva,frva-TEXT_RVA))
print("TOTAL exports:",len(allv))

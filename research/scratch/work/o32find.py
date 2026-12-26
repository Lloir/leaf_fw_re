import struct
d=open('/tmp/claude-1000/s/259610459525/scratchpad/ru_full_rom.bin','rb').read()
i=d.find(b'ECEC'); lb=struct.unpack_from('<I',d,i+4)[0]; rho=struct.unpack_from('<I',d,i+8)[0]
start=i-0x40; LoadOffset=lb-rho
def off(va): return start+(va-LoadOffset)
def rd(va,n): o=off(va); return d[o:o+n] if 0<=o<=len(d)-n else b''
hdr=start+rho; nm=struct.unpack_from('<I',d,hdr+0x10)[0]; toc=hdr+0x54
# targets as ROM-VA: physfirst=0x88840000, DAT8 at ROM file 0x2d45a8a -> VA
physfirst=0x88840000
dat8_va=physfirst+0x2d45a8a
# recompute: DAT8 found at BASE(0x88840000)+fileoff. fileoff of "DAT8" in ru_full_rom:
dat8_fo=d.find(struct.pack('<I',0x38544144))
qr_fo=d.find(b'qr.navissan')
print('DAT8 file 0x%x -> VA 0x%08x'%(dat8_fo,physfirst+dat8_fo))
print('qr   file 0x%x -> VA 0x%08x'%(qr_fo,physfirst+qr_fo))
targets={'DAT8':physfirst+dat8_fo,'qr':physfirst+qr_fo}
# iterate modules, parse o32, find owner
for k in range(nm):
    e=d[toc+k*0x20:toc+k*0x20+0x20]
    attr,t1,t2,fsize,namep,e32,o32,load=struct.unpack('<8I',e)
    name=rd(namep,64).split(b'\0')[0].decode('latin1','replace')
    b=rd(e32,0x6c)
    if len(b)<0x20: continue
    objcnt=struct.unpack_from('<H',b,0)[0]; vbase=struct.unpack_from('<I',b,8)[0]
    for s in range(objcnt):
        o=rd(o32+s*24,24)
        if len(o)<24: break
        vsize,rva,psize,dataptr,realaddr,flags=struct.unpack('<6I',o)
        for tn,tva in targets.items():
            if dataptr<=tva<dataptr+psize:
                print('%-6s owned by %-24s sect%d rva=0x%x dataptr=0x%08x psize=0x%x flags=0x%08x load=0x%08x vbase=0x%08x'%(tn,name,s,rva,dataptr,psize,flags,load,vbase))

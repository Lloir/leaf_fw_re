import struct,sys
def parse(path):
    pe=open(path,'rb').read()
    # our reconstructed PE: 'PE\0\0' at 0, COFF after
    if pe[:4]!=b'PE\x00\x00': 
        print(path,"not our PE"); return
    nsec=struct.unpack_from('<H',pe,6)[0]; opthdrsz=struct.unpack_from('<H',pe,20)[0]
    # data dir: import = index 1, at opthdr offset 0x60 from start of opthdr. opthdr starts at 24.
    # our buildE32Header: unit() writes at 120+8*idx for idx in [EXP=0,IMP=1,...]
    # so IMP rva at 120+8*1=128, size at 132
    imp_rva=struct.unpack_from('<I',pe,128)[0]; imp_sz=struct.unpack_from('<I',pe,132)[0]
    # sections
    secoff=24+opthdrsz; secs=[]
    for s in range(nsec):
        o=secoff+s*40; nm=pe[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ptr=struct.unpack_from('<IIII',pe,o+8); secs.append((nm,va,rs,ptr,vs))
    def r2f(rva):
        for nm,va,rs,ptr,vs in secs:
            if va<=rva<va+max(vs,rs): return ptr+(rva-va)
        return None
    print("\n=== %s  import dir rva=0x%x sz=0x%x ==="%(path.split('/')[-1],imp_rva,imp_sz))
    if not imp_rva: print("  NO IMPORTS"); return
    o=r2f(imp_rva)
    if o is None: print("  import dir not in sections"); return
    # IMAGE_IMPORT_DESCRIPTOR: 20 bytes each; Name rva at +12
    i=0
    while True:
        desc=pe[o+i*20:o+i*20+20]
        if len(desc)<20 or desc==b'\0'*20: break
        olt,ts,fc,namerva,fthunk=struct.unpack('<IIIII',desc)
        if namerva==0: break
        no=r2f(namerva); dll=pe[no:no+40].split(b'\0')[0].decode('latin1') if no else '?'
        print("  imports from: %s"%dll)
        i+=1
for f in ['CarPlayFilter.dll','AACEncoderFilter_SH4A.dll','AACParser.dll']:
    parse('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/pe/'+f)

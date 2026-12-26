import struct
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
exps={0x3ae0:"MakeCRC16",0x3b08:"MakeCRC32",0x3b30:"GetSecretKeyForVerUp",0x405c:"SetKeyArrangement",0x407c:"GetKeyArrangement"}
for rva,name in exps.items():
    o=rva-0x1000  # extract offset (VA=BASE+o; rva relative to vbase, BASE=vbase+0x1000)
    entry=code[o:o+40]
    # find all 0x03b9xxxx pointers in the 40-byte entry
    ptrs=[]
    for k in range(0,40-3):
        v=struct.unpack_from('<I',code,o+k)[0]
        if 0x03b91000<=v<0x03b9e200 and k%2==0:
            ptrs.append((k,v))
    tail=struct.unpack_from('<I',code,o+36)[0]
    print("%-22s rva0x%x entry+36=0x%08x  all03b9ptrs=%s"%(name,rva,tail,[(h,hex(v)) for h,v in ptrs]))

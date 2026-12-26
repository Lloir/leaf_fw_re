import struct
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
def dump(off,n=0x40,label=""):
    print("--- %s section off 0x%x (VA 0x%08x) ---"%(label,off,BASE+off))
    for a in range(off-0x10,off+n,16):
        chunk=code[a:a+16]
        ws=' '.join('%08x'%w for w in struct.unpack('<4I',chunk)) if len(chunk)==16 else chunk.hex()
        txt=''.join(chr(c) if 32<=c<127 else '.' for c in chunk)
        mark=' <<' if a<=off<a+16 else ''
        print(" 0x%05x: %s |%s|%s"%(a,ws,txt,mark))
dump(0x60fc,0x30,"keyptr pool")
dump(0x3630,0x30,"crcptr pool")
# are these inside big tables of 0x03b9xxxx pointers?
words=struct.unpack('<%dI'%(len(code)//4),code[:len(code)//4*4])
def tablerun(off):
    i=off//4; 
    lo=i
    while lo>0 and 0x03b90000<=words[lo-1]<0x03ba0000: lo-=1
    hi=i
    while hi<len(words) and 0x03b90000<=words[hi]<0x03ba0000: hi+=1
    return lo*4,hi*4,hi-lo
for name,off in [("key",0x60fc),("crc",0x3630)]:
    a,b,n=tablerun(off)
    print("%s ptr: contiguous 0x03b9xxxx-pointer run [0x%x..0x%x) = %d ptrs"%(name,a,b,n))

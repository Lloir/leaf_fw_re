import math,collections
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
def ent(b):
    if not b: return 0
    c=collections.Counter(b); n=len(b)
    return -sum((v/n)*math.log2(v/n) for v in c.values())
for lbl,a,b in [("rdata 0x0-0x800",0,0x800),("rdata 0x800-0x2800",0x800,0x2800),
                ("code? 0x2800-0x6000",0x2800,0x6000),("code? 0x6000-0xd200",0x6000,0xd200)]:
    print("%-22s entropy=%.3f bits/byte"%(lbl,ent(code[a:b])))
# repetition of 0x2f962f86
import struct
w=struct.unpack('<%dI'%(len(code)//4),code[:len(code)//4*4])
import collections as C
cc=C.Counter(w)
print("most common 32-bit words:",[(hex(k),v) for k,v in cc.most_common(6)])

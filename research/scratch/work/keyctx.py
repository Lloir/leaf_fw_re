import struct,re
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
off=0x4807b8
print("=== bytes around VerUp Secret KEY @0x%x ==="%off)
for base in range(off-0x20, off+0x40, 16):
    chunk=d[base:base+16]
    print("0x%06x  %s  |%s|"%(base, chunk.hex(' '), ''.join(chr(c) if 32<=c<127 else '.' for c in chunk)))

# search for a literal pointer to this string assuming module VA base near 0x80000000
words=struct.unpack('<%dI'%(N//4), d[:N//4*4])
print("\n=== words equal to 0x80000000+0x4807b8 etc ===")
for cand_base in [0x80000000]:
    tgt=cand_base+off
    hits=[i*4 for i,w in enumerate(words) if w==tgt]
    print("ptr 0x%08x -> %d hits %s"%(tgt,len(hits),[hex(h) for h in hits[:8]]))

# more general: find words W in [0x80000000,0x81000000) and see offset W-0x80000000; check if near 0x4807b8
print("\n=== any word pointing within +-0x40 of the key string (base 0x80000000) ===")
for i,w in enumerate(words):
    if 0x80480000<=w<=0x80481000:
        print(" word@0x%06x = 0x%08x -> rel 0x%x"%(i*4,w,w-0x80000000))

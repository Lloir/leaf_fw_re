import struct,collections
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d); words=struct.unpack('<%dI'%(N//4), d[:N//4*4])
def is_movw(w): return (w&0x0ff00000)==0x03000000
def is_movt(w): return (w&0x0ff00000)==0x03400000
def rd(w): return (w>>12)&0xf
def imm16(w): return (((w>>16)&0xf)<<12)|(w&0xfff)
# reconstruct MOVW then MOVT(same Rd) within 8 instrs
addrs=collections.Counter()
addr_at={}
for i in range(len(words)-1):
    w=words[i]
    if is_movw(w):
        r=rd(w); lo=imm16(w)
        for j in range(i+1,min(i+9,len(words))):
            w2=words[j]
            if is_movt(w2) and rd(w2)==r:
                val=(imm16(w2)<<16)|lo
                addrs[val]+=1
                addr_at.setdefault(val,[]).append(i*4)
                break
            # stop if Rd overwritten by another movw
            if is_movw(w2) and rd(w2)==r: 
                r=rd(w2); lo=imm16(w2)
print("distinct MOVW/MOVT addresses:",len(addrs))
# known string rels
anchors={0x4807b8:"VerUp Secret KEY",0x622ffc:"Flasher",0x6208f8:"UPDATE.DAT",0x6229dc:"Backuping",0x622db5:"license"}
# for each candidate base = addr - rel, count how many anchors are hit
basec=collections.Counter()
aset=set(addrs)
for rel in anchors:
    for a in aset:
        b=a-rel
        if 0<=b<0x100000000:
            # only count if base makes it land in a sane range for the module (addr within [b, b+N])
            basec[b]+=1
best=[(b,c) for b,c in basec.items() if c>=3]
best.sort(key=lambda x:-x[1])
print("bases hit by >=3 anchors via MOVW/MOVT:",len(best))
for b,c in best[:20]:
    hits={anchors[rel]:hex(b+rel) for rel in anchors if (b+rel) in aset}
    print(" B=0x%08x c=%d %s"%(b,c,hits))

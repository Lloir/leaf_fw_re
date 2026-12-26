import struct,collections
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
hw=struct.unpack('<%dH'%(N//2), d[:N//2*2])
def movw_fields(h1,h2):
    if (h1&0xFBF0)!=0xF240: return None
    i=(h1>>10)&1; imm4=h1&0xF
    imm3=(h2>>12)&7; rd=(h2>>8)&0xF; imm8=h2&0xFF
    return rd,(imm4<<12)|(i<<11)|(imm3<<8)|imm8
def movt_fields(h1,h2):
    if (h1&0xFBF0)!=0xF2C0: return None
    i=(h1>>10)&1; imm4=h1&0xF
    imm3=(h2>>12)&7; rd=(h2>>8)&0xF; imm8=h2&0xFF
    return rd,(imm4<<12)|(i<<11)|(imm3<<8)|imm8
addrs=collections.Counter(); addr_at={}
M=len(hw)
for i in range(M-3):
    mw=movw_fields(hw[i],hw[i+1])
    if not mw: continue
    r,lo=mw
    # look ahead for MOVT same reg within next 10 halfwords (5 insns)
    j=i+2
    end=min(i+22,M-1)
    while j<end:
        mt=movt_fields(hw[j],hw[j+1])
        if mt and mt[0]==r:
            val=(mt[1]<<16)|lo
            addrs[val]+=1; addr_at.setdefault(val,[]).append(i*2)
            break
        j+=1
print("distinct Thumb MOVW/MOVT addrs:",len(addrs))
anchors={0x4807b8:"VerUp",0x622ffc:"Flasher",0x6208f8:"UPDATE.DAT",0x6229dc:"Backuping",0x622db5:"license"}
aset=set(addrs)
basec=collections.Counter()
for rel in anchors:
    for a in aset:
        b=a-rel
        if 0<=b<0x100000000: basec[b]+=1
best=[(b,c) for b,c in basec.items() if c>=2]
best.sort(key=lambda x:-x[1])
print("bases >=2 anchors:",len(best))
for b,c in best[:25]:
    hits={anchors[rel]:(hex(b+rel),[hex(x) for x in addr_at[b+rel][:3]]) for rel in anchors if (b+rel) in aset}
    print(" B=0x%08x c=%d %s"%(b,c,hits))

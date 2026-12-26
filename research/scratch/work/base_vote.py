import struct,collections
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d); words=struct.unpack('<%dI'%(N//4), d[:N//4*4])
# string starts
def pr(b): return 32<=b<127
ss=set(); i=0
while i<N:
    if pr(d[i]) and (i==0 or d[i-1]==0):
        j=i
        while j<N and pr(d[j]): j+=1
        if j-i>=4 and j<N and d[j]==0: ss.add(i)
        i=j
    else: i+=1
# high-byte histogram
hb=collections.Counter(w>>24 for w in words if w)
print("top word high-bytes:",hb.most_common(8))
# choose dominant high byte region(s)
for topbyte,_ in hb.most_common(4):
    lo=topbyte<<24; hi=lo+0x1000000
    inrange=[w for w in words if lo<=w<hi]
    if len(inrange)<50: 
        print("hb 0x%02x: only %d words, skip"%(topbyte,len(inrange))); continue
    votes=collections.Counter()
    wl=inrange
    for s in ss:
        for W in wl:
            b=W-s
            if 0<=b<0x100000000: votes[b]+=1
    b,c=votes.most_common(1)[0]
    print("hb 0x%02x: %d words -> best BASE=0x%08x votes=%d (next: %s)"%(topbyte,len(inrange),b,c,votes.most_common(4)[1:]))

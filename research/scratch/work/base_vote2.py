import numpy as np
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
words=np.frombuffer(d[:N//4*4],dtype='<u4')
# string starts
arr=np.frombuffer(d,dtype=np.uint8)
printable=(arr>=32)&(arr<127)
# start = printable and prev not printable(or prev==0); require len>=4 and terminated by 0
pp=np.zeros(N,dtype=bool); pp[1:]=printable[:-1]
starts=np.where(printable & (~pp))[0]
# filter: need run>=4 and byte after run ==0
ss=[]
for s in starts:
    j=s
    while j<N and 32<=d[j]<127: j+=1
    if j-s>=4 and j<N and d[j]==0: ss.append(s)
ss=np.array(ss,dtype=np.int64)
print("strings:",len(ss))
hb=np.bincount((words[words>0]>>24).astype(np.int64),minlength=256)
top=np.argsort(hb)[::-1][:6]
print("top high-bytes:",[(hex(int(t)),int(hb[t])) for t in top])
for tb in top:
    lo=int(tb)<<24; hi=lo+0x1000000
    w=np.unique(words[(words>=lo)&(words<hi)]).astype(np.int64)
    if len(w)<50: 
        print("hb %02x: %d words skip"%(tb,len(w))); continue
    # differences w[:,None]-ss[None,:]
    diff=(w[:,None]-ss[None,:]).ravel()
    diff=diff[(diff>=0)&(diff<N)]   # base must keep all addrs within module? base can be large; keep 0..? base = Wbase. addr-s within module means s=addr-B in [0,N). Actually B=W-s, and we need other addrs W'-B in [0,N). B itself can be anything. Keep B in plausible: B = W - s, W~0x80xxxxxx, s<N(12M) => B ~ 0x80xxxxxx. 
    # redo without the 0..N filter (that was wrong); keep B near the word range
    diff=(w[:,None]-ss[None,:]).ravel()
    vals,counts=np.unique(diff,return_counts=True)
    k=np.argmax(counts)
    order=np.argsort(counts)[::-1][:5]
    print("hb %02x (%d uniq words): BASE=0x%08x votes=%d | top5=%s"%(
        tb,len(w),vals[k]&0xffffffff,counts[k],
        [(hex(int(vals[o])&0xffffffff),int(counts[o])) for o in order]))

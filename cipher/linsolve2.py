bak=open('UPDATE.BAK','rb').read(); pt=open('8252_00016328.bin','rb').read(); dat=open('UPDATE.DAT','rb').read()
def blk(b):
    n=len(b)//8; return [b[i*8:i*8+8] for i in range(n)]
pb=blk(pt); bb=blk(bak); N=min(len(pb),len(bb))
ZP=b'\x00'*8; ZC=bytes.fromhex('d6b6a786f2270d56')

# Find aligned runs: maximal stretches with NO "broken zero" (pt==0 but bak!=ZC).
# Within such a run, positional pairs (bb[i],pb[i]) are trustworthy.
runs=[]; start=0
for i in range(N):
    if pb[i]==ZP and bb[i]!=ZC:   # alignment broken here
        if i-start>=32: runs.append((start,i))
        start=i+1
if N-start>=32: runs.append((start,N))
runs.sort(key=lambda r:-(r[1]-r[0]))
print("top aligned runs (len blocks):", [(hex(s),r-s) for s,r in runs[:8]])

# Collect CLEAN distinct (C->P) pairs from the longest runs
clean={}
for s,e in runs[:200]:
    for i in range(s,e):
        c=bb[i]
        if c not in clean: clean[c]=pb[i]
    if len(clean)>400000: break
print("clean distinct pairs:", len(clean))

def i64(b): return int.from_bytes(b,'big')
c0=i64(ZC)
# Build GF(2) basis Y=C^c0 -> P from CLEAN pairs
basis=[]
for c,p in clean.items():
    y=i64(c)^c0; pp=i64(p)
    yy,ppp=y,pp
    for piv,by,bp in basis:
        if (yy>>piv)&1: yy^=by; ppp^=bp
    if yy:
        basis.append((yy.bit_length()-1,yy,ppp))
print("basis vectors:", len(basis))
def dec(cb8):
    y=i64(cb8)^c0; p=0
    for piv,by,bp in basis:
        if (y>>piv)&1: y^=by; p^=bp
    return p, (y==0)
# verify on clean held-out
import random; random.seed(2)
items=list(clean.items()); random.shuffle(items)
ok=bad=un=0
for c,p in items[:100000]:
    pv,full=dec(c)
    if not full: un+=1
    elif pv==i64(p): ok+=1
    else: bad+=1
print(f"verify(clean): ok={ok} bad={bad} notspan={un}")
if bad==0 and un==0 and ok>1000:
    print(">>> LINEAR CONFIRMED")
    out=bytearray()
    for b in blk(dat):
        pv,_=dec(b); out+=pv.to_bytes(8,'big')
    open('UPDATE.DAT.FULLDEC','wb').write(out); print("wrote FULLDEC",len(out))
    import re
    for s in [b'ECEC',b'k.UPDATEAPI',b'credsvc',b'AvSmartPhone',b'CarPlay',b'Sec_Check',b'Vup_',b'DAT8',b'Licen',b'Evnavi',b'MPUP',b'NKOK',b'SUM4']:
        h=[m.start() for m in re.finditer(re.escape(s),out)]
        if h: print(f"  FULLDEC {s.decode('latin1')}: {len(h)} @ {hex(h[0])}")
else:
    print(">>> still not clean-linear; need different approach")

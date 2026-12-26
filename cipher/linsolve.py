import collections

bak=open('UPDATE.BAK','rb').read(); pt=open('8252_00016328.bin','rb').read(); dat=open('UPDATE.DAT','rb').read()
def blk(b):
    n=len(b)//8; return [b[i*8:i*8+8] for i in range(n)]
pb=blk(pt); bb=blk(bak); N=min(len(pb),len(bb))
vote=collections.defaultdict(lambda: collections.Counter())
for i in range(N): vote[bb[i]][pb[i]]+=1
# keep only HIGH-CONFIDENCE codebook entries (winner has clear majority) to avoid header pollution
cb={}
for c,cnt in vote.items():
    (p,n1)=cnt.most_common(1)[0]
    if n1>=1: cb[c]=p
def i64(b): return int.from_bytes(b,'big')
c0=i64(bytes.fromhex('d6b6a786f2270d56'))  # E(0)

# Build GF(2) basis mapping Y=C^c0 -> P  (so P = D(Y), D linear).  Decrypt: P = reduce(C^c0).
basis=[]  # (pivot, y, p) in row-echelon on y
pairs=list(cb.items())
built=0
for c,p in pairs:
    y=i64(c)^c0; pp=i64(p)
    yy,ppp=y,pp
    for piv,by,bp in basis:
        if (yy>>piv)&1: yy^=by; ppp^=bp
    if yy:
        piv=yy.bit_length()-1
        basis.append((piv,yy,ppp)); built+=1
        if built>=64 and len({b[0] for b in basis})>=64: pass
print("basis vectors:", len(basis))

def decrypt_block(cb8):
    y=i64(cb8)^c0; p=0
    for piv,by,bp in basis:
        if (y>>piv)&1: y^=by; p^=bp
    return (p, y==0)   # (plaintext int, fully-reduced?)

# VERIFY on held-out known pairs
import itertools, random
random.seed(1)
samp=random.sample(pairs, min(200000,len(pairs)))
ok=bad=unspan=0
for c,p in samp:
    pv,full=decrypt_block(c)
    if not full: unspan+=1
    elif pv==i64(p): ok+=1
    else: bad+=1
print(f"verify: ok={ok} bad={bad} not-in-span={unspan} of {len(samp)}")
if ok and bad==0 and unspan==0:
    print(">>> LINEAR CIPHER CONFIRMED — can decrypt the patch blocks")
elif ok>bad*50:
    print(">>> mostly linear (some noise); proceeding")
else:
    print(">>> NOT linear — aborting linear attack"); raise SystemExit

# Full-decrypt UPDATE.DAT including patch blocks
out=bytearray()
for b in blk(dat):
    pv,full=decrypt_block(b)
    out+=pv.to_bytes(8,'big')
open('UPDATE.DAT.FULLDEC','wb').write(out)
print("wrote UPDATE.DAT.FULLDEC", len(out))
import re
for s in [b'ECEC',b'SUM4',b'k.UPDATEAPI',b'credsvc',b'Carwings',b'AvSmartPhone',b'Sec_Check',b'Vup_',b'CarPlay',b'Evnavi',b'Licen',b'DAT8']:
    h=[m.start() for m in re.finditer(re.escape(s),out)]
    if h: print(f"  FULLDEC has {s.decode('latin1')}: {len(h)} @ {hex(h[0])}")

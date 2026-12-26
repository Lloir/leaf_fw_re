import collections, re

bak=open('UPDATE.BAK','rb').read()
pt =open('8252_00016328.bin','rb').read()
dat=open('UPDATE.DAT','rb').read()
def blocks(b):
    n=len(b)//8
    return [b[i*8:i*8+8] for i in range(n)]
pb=blocks(pt); bb=blocks(bak)
N=min(len(pb),len(bb))
vote=collections.defaultdict(lambda: collections.Counter())
for i in range(N): vote[bb[i]][pb[i]]+=1
codebook={c:cnt.most_common(1)[0][0] for c,cnt in vote.items()}

db=blocks(dat)
dec=bytearray(); unknown=[]
for idx,c in enumerate(db):
    p=codebook.get(c)
    if p is None: dec+=b'\x00'*8; unknown.append(idx)
    else: dec+=p

# cluster unknown block indices into contiguous ranges (gap<=4 blocks merged)
clusters=[]
if unknown:
    s=unknown[0]; prev=unknown[0]
    for u in unknown[1:]:
        if u-prev<=4: prev=u
        else: clusters.append((s,prev)); s=u; prev=u
    clusters.append((s,prev))
print(f"{len(unknown)} unknown blocks in {len(clusters)} clusters")

# module-name anchors in the decrypted stream (byte offset -> name)
anchors=[]
for s in [b'k.UPDATEAPI.dll',b'Telema',b'Carwings',b'AgreeTelema',b'ECEC',b'PROD',b'SUM4',b'NKOK',b'MPUP',b'Sec_Check',b'Vup_',b'Evnavi']:
    for m in re.finditer(re.escape(s),dec):
        anchors.append((m.start(), s.decode('latin1')))
anchors.sort()
def near(off):
    best=None
    for a,n in anchors:
        d=abs(a-off)
        if best is None or d<best[0]: best=(d,n,a)
    return best

print("\n=== patch clusters (byte offset, size, nearest firmware landmark) ===")
for (a,b_) in sorted(clusters, key=lambda x:-(x[1]-x[0]))[:25]:
    off=a*8; size=(b_-a+1)*8
    nb=near(off)
    print(f"  @0x{off:06x}  {size:>6} B   near {nb[1]} (@0x{nb[2]:06x}, {nb[0]} B away)")

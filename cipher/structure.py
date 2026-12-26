bak=open('UPDATE.BAK','rb').read(); pt=open('8252_00016328.bin','rb').read()
def blk(b):
    n=len(b)//8; return [b[i*8:i*8+8] for i in range(n)]
pb=blk(pt); bb=blk(bak); N=min(len(pb),len(bb))
ZP=b'\x00'*8; ZC=bytes.fromhex('d6b6a786f2270d56')
runs=[]; start=0
for i in range(N):
    if pb[i]==ZP and bb[i]!=ZC:
        if i-start>=32: runs.append((start,i));
        start=i+1
if N-start>=32: runs.append((start,N))
runs.sort(key=lambda r:-(r[1]-r[0]))
clean=[]
for s,e in runs[:50]:
    for i in range(s,e): clean.append((pb[i],bb[i]))
    if len(clean)>500000: break
print("clean pairs:",len(clean))

# Test 1: is output byte j a function of a SINGLE input byte i? (byte-wise S-box/perm)
import collections
for j in range(8):
    best=None
    for i in range(8):
        d={}; conflict=0; seen=0
        for p,c in clean[:120000]:
            k=p[i]; v=c[j]
            if k in d:
                if d[k]!=v: conflict+=1
            else: d[k]=v
            seen+=1
        if best is None or conflict<best[1]: best=(i,conflict,len(d))
    print(f"  C[{j}] best from P[{best[0]}]: conflicts={best[1]} domain={best[2]}/256")

# Test 2: is it 32-bit-word-wise? does C[0:4] depend only on P[0:4]?
dlo={}; conf_lo=0; dhi={}; conf_hi=0; s=0
for p,c in clean[:200000]:
    kl=p[:4]; vl=c[:4]
    if kl in dlo:
        if dlo[kl]!=vl: conf_lo+=1
    else: dlo[kl]=vl
    kh=p[4:]; vh=c[4:]
    if kh in dhi:
        if dhi[kh]!=vh: conf_hi+=1
    else: dhi[kh]=vh
    s+=1
print(f"word-wise test: lo C[0:4]=f(P[0:4]) conflicts={conf_lo}; hi C[4:8]=f(P[4:8]) conflicts={conf_hi} (of {s})")
print(f"  (if ~0 conflicts -> word-wise; distinct lo-keys={len(dlo)} hi-keys={len(dhi)})")

# Test 3: full-block determinism sanity (ECB): same P -> same C ?
dd={}; c3=0
for p,c in clean[:200000]:
    if p in dd:
        if dd[p]!=c: c3+=1
    else: dd[p]=c
print("ECB determinism conflicts (want 0):", c3)

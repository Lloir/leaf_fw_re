import collections, re

bak=open('UPDATE.BAK','rb').read()
pt =open('8252_00016328.bin','rb').read()
dat=open('UPDATE.DAT','rb').read()

def blocks(b, off=0):
    n=(len(b)-off)//8
    return [b[off+i*8:off+i*8+8] for i in range(n)]

# Build ECB codebook C->P by majority vote over aligned positions (bak[i] <-> pt[i]).
# Majority handles drift noise: the true plaintext for each common ciphertext wins.
pb=blocks(pt)
bb=blocks(bak)
N=min(len(pb),len(bb))
vote=collections.defaultdict(lambda: collections.Counter())
for i in range(N):
    vote[bb[i]][pb[i]] += 1
codebook={c: cnt.most_common(1)[0][0] for c,cnt in vote.items()}
print(f"codebook entries: {len(codebook)}  (from {N} aligned block positions)")
ZC=bytes.fromhex('d6b6a786f2270d56')
print("sanity: codebook[ECB(0)] =", codebook.get(ZC,b'?').hex(), "(want 0000000000000000)")

# Decrypt UPDATE.DAT with the codebook
db=blocks(dat)
known=0; out=bytearray()
for c in db:
    p=codebook.get(c)
    if p is None:
        out+=b'\x00'*8  # unknown (patch/new) -> placeholder
    else:
        known+=1; out+=p
print(f"UPDATE.DAT: {len(db)} blocks, {known} decrypted ({100*known/len(db):.1f}%), {len(db)-known} unknown")

open('UPDATE.DAT.dec','wb').write(out)
# scan decrypted output for firmware structure
for s in [b'ECEC',b'SUM4',b'NKOK',b'QY8252',b'Carwings',b'AgreeTelema',b'k.UPDATEAPI',b'PROD',b'Telema',b'MPUP']:
    h=[m.start() for m in re.finditer(re.escape(s),out)]
    if h: print(f"  decoded contains {s.decode('latin1')}: {len(h)} @ {hex(h[0])}")

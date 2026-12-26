bak=open('UPDATE.BAK','rb').read(); pt=open('8252_00016328.bin','rb').read(); dat=open('UPDATE.DAT','rb').read()
def blk(b):
    n=len(b)//8; return [b[i*8:i*8+8] for i in range(n)]
pb=blk(pt); bb=blk(bak); N=min(len(pb),len(bb))
ZP=b'\x00'*8; ZC=bytes.fromhex('d6b6a786f2270d56')
# aligned runs -> clean pairs
runs=[]; start=0
for i in range(N):
    if pb[i]==ZP and bb[i]!=ZC:
        if i-start>=32: runs.append((start,i))
        start=i+1
if N-start>=32: runs.append((start,N))
import collections
# position-specific 32-bit word codebooks with majority vote
voteLo=collections.defaultdict(lambda: collections.Counter())
voteHi=collections.defaultdict(lambda: collections.Counter())
for s,e in runs:
    for i in range(s,e):
        c=bb[i]; p=pb[i]
        voteLo[c[0:4]][p[0:4]]+=1
        voteHi[c[4:8]][p[4:8]]+=1
cbLo={c:cnt.most_common(1)[0][0] for c,cnt in voteLo.items()}
cbHi={c:cnt.most_common(1)[0][0] for c,cnt in voteHi.items()}
print(f"word codebooks: lo={len(cbLo)} hi={len(cbHi)}")

db=blk(dat)
out=bytearray(); unkLo=unkHi=0; unkblocks=[]
for idx,b in enumerate(db):
    lo=cbLo.get(b[0:4]); hi=cbHi.get(b[4:8])
    if lo is None: unkLo+=1
    if hi is None: unkHi+=1
    bl=(lo if lo is not None else b'\x00\x00\x00\x00')+(hi if hi is not None else b'\x00\x00\x00\x00')
    out+=bl
    if lo is None or hi is None: unkblocks.append(idx)
open('UPDATE.DAT.WORDDEC','wb').write(out)
tot=len(db)
print(f"word-decrypt UPDATE.DAT: {tot} blocks; unknown lo-words={unkLo} hi-words={unkHi}; blocks w/ any unknown={len(unkblocks)} ({100*len(unkblocks)/tot:.2f}%)")
# focus on the patch tail region 0x7fb000.. : how many words still unknown there?
import re
patch=out[0x7f0000:]
# recovered strings in the previously-blank patch region
print("=== recovered strings in tail 0x7f0000+ (word-decrypted) ===")
seen=0
for m in re.finditer(rb'[\x20-\x7e]{6,}', patch):
    s=m.group().decode('latin1')
    if any(k in s for k in ('.dll','.exe','.pdb','Licen','Carwing','Agree','Sec_','Vup_','Evnavi','DAT8','CarPlay','AvSmart','Activ','Auth','Key','cred')):
        print(f"  0x{0x7f0000+m.start():06x}  {s!r}"); seen+=1
        if seen>40: break

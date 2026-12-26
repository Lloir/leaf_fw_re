import collections, re
bak=open('UPDATE.BAK','rb').read(); pt=open('8252_00016328.bin','rb').read(); dat=open('UPDATE.DAT','rb').read()
def words(b):  # list of (loword,hiword) per 8-byte block
    n=len(b)//8
    return [(b[i*8:i*8+4], b[i*8+4:i*8+8]) for i in range(n)]
pw=words(pt); bw=words(bak); N=min(len(pw),len(bw))
# all-positions majority-vote word codebooks (lo and hi separately)
vLo=collections.defaultdict(lambda: collections.Counter())
vHi=collections.defaultdict(lambda: collections.Counter())
for i in range(N):
    (pl,ph)=pw[i]; (bl,bh)=bw[i]
    vLo[bl][pl]+=1; vHi[bh][ph]+=1
cbLo={c:cnt.most_common(1)[0][0] for c,cnt in vLo.items()}
cbHi={c:cnt.most_common(1)[0][0] for c,cnt in vHi.items()}
print(f"all-pos word codebooks: lo={len(cbLo)} hi={len(cbHi)}")
dw=words(dat); out=bytearray(); unk=[]
for idx,(dl,dh) in enumerate(dw):
    lo=cbLo.get(dl); hi=cbHi.get(dh)
    out+=(lo if lo is not None else b'\x00\x00\x00\x00')+(hi if hi is not None else b'\x00\x00\x00\x00')
    if lo is None or hi is None: unk.append(idx)
open('UPDATE.DAT.WORDDEC2','wb').write(out)
print(f"word-decrypt: {len(dw)} blocks, blocks-with-unknown={len(unk)} ({100*len(unk)/len(dw):.3f}%)")
# cluster remaining unknown blocks
cl=[];
if unk:
    s=unk[0]; pv=unk[0]
    for u in unk[1:]:
        if u-pv<=8: pv=u
        else: cl.append((s,pv)); s=u; pv=u
    cl.append((s,pv))
cl.sort(key=lambda x:-(x[1]-x[0]))
print("top remaining-unknown clusters (byte off, size):", [(hex(a*8),(b-a+1)*8) for a,b in cl[:10]])
print("=== strings now recovered in the tail 0x7f0000.. ===")
seg=out[0x7f0000:]; n=0
for m in re.finditer(rb'[\x20-\x7e]{5,}', seg):
    s=m.group().decode('latin1')
    print(f"  0x{0x7f0000+m.start():06x}  {s!r}"); n+=1
    if n>50: break

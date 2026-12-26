import struct,mmap
IMG='/home/lloir/leaf_fw/firmware/872RU_20230625.img'
f=open(IMG,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
sig=b'ECEC'
# scan whole file for ECEC, report with following romhdr ptr (0x88xxxxxx)
hits=[]; o=0
while len(hits)<40:
    i=mm.find(sig,o)
    if i<0: break
    ptr=struct.unpack_from('<I',mm,i+4)[0]
    if 0x88000000<=ptr<=0x88ffffff:
        hits.append((i,ptr))
    o=i+1
print("ECEC with 0x88 romhdr ptr:")
for off,ptr in hits:
    # romstart = off-0x40; implied file base for vaddr 0x88000000 = (off-0x40) - (pTOC-ish)... 
    print("  file 0x%08x  romhdr=0x%08x  romstart(file-0x40)=0x%08x"%(off,ptr,off-0x40))
# also check the tool's expected spot
print("\nbytes at file 0x146001c0..0x14600210:")
print(mm[0x146001c0:0x14600210].hex(' '))
# does pTOC 0x88352000 map? tool: vaddr->file=vaddr-0x88000000+base; find base so some ECEC matches
mm.close(); f.close()

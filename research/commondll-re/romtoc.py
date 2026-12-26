import struct,re
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
# search a generous head window for WinCE ROM signature 'ECEC' (0x43454345) and romhdr
# ROM_SIGNATURE at offset 0x40 in a romimage = 0x43454345, followed by ptr to ROMHDR
f=open(IMG,'rb')
WIN=256*1024*1024  # scan first 256MB
chunk=64*1024*1024
sig=struct.pack('<I',0x43454345)
pos=0; hits=[]
while pos<WIN:
    f.seek(pos); b=f.read(chunk+8)
    if not b: break
    off=0
    while True:
        i=b.find(sig,off)
        if i<0: break
        hits.append(pos+i); off=i+1
    pos+=chunk
print("ECEC signature hits:",len(hits),[hex(h) for h in hits[:20]])
# For each, the romhdr pointer follows at +4 (physical). Print surrounding
for h in hits[:10]:
    f.seek(h); raw=f.read(16)
    ptr=struct.unpack_from('<I',raw,4)[0]
    print("  @0x%08x  sig+ptr: %s  romhdr_ptr=0x%08x  (sig usually at img_off%%... hdr at off-0x40=0x%08x)"%(h,raw.hex(' '),ptr,h-0x40))
f.close()

import struct,mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
# VA<->file for seg0: file = VA - 0x08000000 + 0x324
def va2off(va): return va-0x08000000+0x324
def off2va(o): return o-0x324+0x08000000
# search for pointer words to key/crc (code literal pools)
for ptr,lbl in [(0x0843c8ec,"->key"),(0x0843c168,"->crctbl"),
                (0x084618ec,"->key(copy2)"),(0x08461168,"->crctbl(copy2)")]:
    needle=struct.pack('<I',ptr); hits=[]; off=0
    while len(hits)<12:
        i=mm.find(needle,off)
        if i<0: break
        if i%4==0 or True: hits.append(i)
        off=i+1
    print("%-16s ptr0x%08x: %d hits (as VA): %s"%(lbl,ptr,len(hits),[hex(off2va(h)) for h in hits[:10]]))
mm.close(); f.close()

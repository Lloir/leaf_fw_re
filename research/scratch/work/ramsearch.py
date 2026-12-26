import struct,mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
# search for "VerUp Secret KEY" (runtime copy) and pointer 0x884d55b8
for needle,lbl in [(b"VerUp Secret KEY","key string"),
                   (struct.pack('<I',0x884d55b8),"ptr->key 0x884d55b8"),
                   (struct.pack('<I',0x884d7b30),"ptr->GetSecretKey code 0x884d7b30"),
                   (b"\x00\x00\x00\x00\x96\x30\x07\x77","CRC32 table head")]:
    hits=[]; off=0
    while len(hits)<8:
        i=mm.find(needle,off)
        if i<0: break
        hits.append(i); off=i+1
    print("%-34s %d+ hits: %s"%(lbl,len(hits),[hex(h) for h in hits[:8]]))
mm.close(); f.close()

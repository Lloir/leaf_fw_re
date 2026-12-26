import struct,mmap
for IMG in ['/srv/storage/upload/stock_23-12-2026.img','/srv/storage/upload/nand_14300243_00016328.bin']:
    print("\n=== %s (%d bytes) ==="%(IMG, __import__('os').path.getsize(IMG)))
    f=open(IMG,'rb'); 
    sz=__import__('os').path.getsize(IMG)
    mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
    o=0; hits=[]
    while len(hits)<12:
        i=mm.find(b'ECEC',o)
        if i<0: break
        ptr=struct.unpack_from('<I',mm,i+4)[0]
        if 0x88000000<=ptr<=0x88ffffff:
            hits.append((i-0x40,ptr))
        o=i+1
    for romstart,ptr in hits:
        print("  ROM romstart=0x%x pTOC=0x%08x"%(romstart,ptr))
    mm.close(); f.close()

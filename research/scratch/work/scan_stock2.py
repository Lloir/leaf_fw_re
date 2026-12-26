import struct,os
def scan(IMG,limit):
    print("=== %s (%d MB) first %dMB ==="%(os.path.basename(IMG),os.path.getsize(IMG)//(1<<20),limit//(1<<20)))
    f=open(IMG,'rb'); pos=0; chunk=32*1024*1024; hits=[]
    while pos<limit and len(hits)<16:
        f.seek(pos); b=f.read(chunk+8)
        if not b: break
        off=0
        while True:
            i=b.find(b'ECEC',off)
            if i<0: break
            ptr=struct.unpack_from('<I',b,i+4)[0] if i+8<=len(b) else 0
            if 0x88000000<=ptr<=0x88ffffff: hits.append((pos+i-0x40,ptr))
            off=i+1
        pos+=chunk
    for rs,ptr in hits: print("  romstart=0x%x pTOC=0x%08x"%(rs,ptr))
    if not hits: print("  (no ROM in range)")
    f.close()
scan('/srv/storage/upload/nand_14300243_00016328.bin',64*1024*1024)
scan('/srv/storage/upload/stock_23-12-2026.img',512*1024*1024)

import struct
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
# CRC32 reflected (poly 0xEDB88320): table[1]=0x77073096, table[2]=0xEE0E612C
sig32=struct.pack('<III',0x00000000,0x77073096,0xEE0E612C)
# CRC32 forward (poly 0x04C11DB7): table[1]=0x04C11DB7
sig32f=struct.pack('<II',0x00000000,0x04C11DB7)
# CRC16-CCITT (0x1021) table[1]=0x1021 (16-bit)
sig16=struct.pack('<HHH',0x0000,0x1021,0x2042)
for name,sig in [("CRC32-reflected(EDB88320)",sig32),("CRC32-forward(04C11DB7)",sig32f),("CRC16-CCITT(1021)",sig16)]:
    off=0; hits=[]
    while True:
        i=d.find(sig,off)
        if i<0: break
        hits.append(i); off=i+1
    print("%-28s %d hits %s"%(name,len(hits),[hex(h) for h in hits[:10]]))

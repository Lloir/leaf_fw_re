import struct,os
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb'); sz=os.path.getsize(IMG); pos=0; chunk=64*1024*1024; found=[]
while pos<sz and len(found)<20:
    f.seek(pos); b=f.read(chunk+32)
    if not b: break
    off=0
    while True:
        i=b.find(b'G218ENNI',off)
        if i<0: break
        ab=pos+i
        # nav .mod name is at offName=0x16, so mod start = ab-0x16; MTCP at +0x200
        modstart=ab-0x16
        off=i+1
        found.append(modstart)
    pos+=chunk
print("G218ENNI occurrences (as mod starts):",[hex(x) for x in found[:20]])
# check which look like real .mod (MTCP at +0x200)
for ms in found[:20]:
    f.seek(ms+0x200); m=f.read(4)
    f.seek(ms); pl=struct.unpack('<I',f.read(4))[0]
    print("  modstart=0x%x MTCP@+0x200=%s payloadLen=0x%x"%(ms,m,pl))

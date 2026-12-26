import os,struct
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
sz=os.path.getsize(IMG); f=open(IMG,'rb')
pos=0; chunk=128*1024*1024; found=[]
import time; t0=time.time()
while pos<sz and len(found)<40 and time.time()-t0<170:
    f.seek(pos); b=f.read(chunk+0x400)
    if not b: break
    i=0
    while True:
        j=b.find(b'MTCP',i)
        if j<0: break
        i=j+1
        at=pos+j-0x200
        if at<0 or at%512!=0: continue
        # read name at at+0x16
        f.seek(at+0x16); nm=f.read(16).split(b'\x00')[0]
        try: nms=nm.decode('latin1')
        except: nms=repr(nm)
        f.seek(at); pl=struct.unpack('<I',f.read(4))[0]
        found.append((at,nms,pl))
    pos+=chunk
for at,nm,pl in found:
    printable = all(32<=ord(c)<127 for c in nm) if nm else False
    print("MTCP .mod @0x%x name=%r payloadLen=0x%x %s"%(at,nm,pl,"<-- NAV" if printable and len(nm)>=6 else ""))

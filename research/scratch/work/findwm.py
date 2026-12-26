import re,mmap
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
needles=["Unlicensed","nlicensed version","LIC Area","License","Licence","LICENSE",
         "VerUp","DAT8","ANTITHEFT","UNLOCK","qr.navissan","navissan","Activat"]
for s in needles:
    for enc,tag in [("ascii",s.encode('latin1')),("utf16",s.encode('utf-16-le'))]:
        hits=[]; o=0
        while len(hits)<8:
            i=mm.find(tag,o)
            if i<0: break
            hits.append(i); o=i+1
        if hits:
            print("%-20s [%s] %d hits: %s"%(s,enc,len(hits),[hex(h) for h in hits[:8]]))
mm.close(); f.close()

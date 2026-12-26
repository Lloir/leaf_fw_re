import struct
from capstone import *
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb')
romstart=0x3e00200; physfirst=0x88000000
def phys(va): return romstart+(va-physfirst)
# load-VA of commondll code base = 0x884d4000; GetSecretKey export load-VA=0x884d7b30
for name,lva,n in [("commondll loadbase 0x884d4000",0x884d4000,0x40),
                   ("GetSecretKey load 0x884d7b30",0x884d7b30,0x40),
                   ("MakeCRC32 load 0x884d7b08",0x884d7b08,0x40)]:
    p=phys(lva); f.seek(p); b=f.read(n)
    print("\n--- %s  phys=0x%x ---"%(name,p))
    print("raw:",b[:32].hex(' '))
# count Thumb prologues in the loadoff code region (0x884d4000 .. +0xd200)
f.seek(phys(0x884d4000)); region=f.read(0xd200)
hw=struct.unpack('<%dH'%(len(region)//2),region[:len(region)//2*2])
push=sum(1 for h in hw if (h&0xFF00)==0xB500)
pop=sum(1 for h in hw if (h&0xFF00)==0xBD00)
print("\nloadoff region Thumb PUSH{..lr}=%d POP{..pc}=%d"%(push,pop))
# disasm GetSecretKey at load-VA as thumb
md=Cs(CS_ARCH_ARM,CS_MODE_THUMB)
f.seek(phys(0x884d7b30)); code=f.read(0x50)
print("\n--- GetSecretKey @load 0x884d7b30 as THUMB ---")
for ins in md.disasm(code,0x884d7b30):
    print("  0x%08x %-8s %s"%(ins.address,ins.mnemonic,ins.op_str))
f.close()

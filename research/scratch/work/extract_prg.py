import mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
def va2off(va): return va-0x08000000+0x324
BASE=0x0b6a0000; SIZE=0x50000
o=va2off(BASE); data=mm[o:o+SIZE]
out='/tmp/claude-1000/s/259610459525/scratchpad/dumprom/navissan_ram.bin'
open(out,'wb').write(data)
print("extracted VA 0x%08x size 0x%x -> %s"%(BASE,SIZE,out))
# verify unlicensed string inside
i=data.find(b'<<<Unlicensed version>>>'); print("Unlicensed at blob off 0x%x (VA 0x%08x)"%(i,BASE+i) if i>=0 else "not found")
mm.close(); f.close()

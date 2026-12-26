import mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
def va2off(va): return va-0x08000000+0x324
BASE=0x08400000; SIZE=0x80000
o=va2off(BASE)
data=mm[o:o+SIZE]
out='/tmp/claude-1000/s/259610459525/scratchpad/carve/ram_commondll_0x08400000.bin'
open(out,'wb').write(data)
print("extracted VA 0x%08x size 0x%x -> %s (%d bytes)"%(BASE,SIZE,out,len(data)))
# quick verify: key string inside at expected VA 0x0843c8ec -> offset in this blob 0x3c8ec
import struct
off=0x0843c8ec-BASE
print("at blob off 0x%x:"%off, data[off:off+16])
mm.close(); f.close()

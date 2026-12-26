import struct,mmap
P='/srv/storage/upload/leaf-dat8-licence/flasher-ram-decompressed.elf'
f=open(P,'rb'); mm=mmap.mmap(f.fileno(),0,prot=mmap.PROT_READ)
def va2off(va): return va-0x08000000+0x324
# scan VA 0x08400000..0x08480000 for Thumb PUSH{..lr}(B5xx)/POP{..pc}(BDxx) density per 0x1000
base=0x08400000; end=0x08480000
print("Thumb prologue/epilogue density per 0x1000 block (VA):")
best=[]
for va in range(base,end,0x1000):
    o=va2off(va); chunk=mm[o:o+0x1000]
    hw=struct.unpack('<%dH'%(len(chunk)//2),chunk[:len(chunk)//2*2])
    push=sum(1 for h in hw if (h&0xFF00)==0xB500)
    pop=sum(1 for h in hw if (h&0xFF00)==0xBD00)
    if push+pop>4: best.append((va,push,pop))
for va,push,pop in best: print("  VA 0x%08x push=%d pop=%d"%(va,push,pop))
if not best: print("  (none >4 — code not here)")
mm.close(); f.close()

import struct
IMG='/home/lloir/leaf_fw/firmware/872RU_20230625.img'
f=open(IMG,'rb')
romstart=0x14600200; physfirst=0x88000000; pToc=0x88352000
def phys(va): return romstart+(va-physfirst)
f.seek(phys(pToc)); h=f.read(0x58)
fields=struct.unpack_from('<17I',h,0)
physfirst_r,physlast_r,nummods=fields[2],fields[3],fields[4]
# layout: dllfirst,dlllast,physfirst,physlast,nummods...
print("physfirst=0x%08x physlast=0x%08x nummods=%d numfiles=%d"%(fields[2],fields[3],fields[4],fields[12]))
romsize=fields[3]-fields[2]
print("ROM size = 0x%x (%d MB)  -> carve from file 0x%x"%(romsize,romsize//(1<<20),romstart))
f.close()

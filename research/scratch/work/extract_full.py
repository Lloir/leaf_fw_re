import struct
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb'); romstart=0x3e00200; physfirst=0x88000000
def phys(va): return romstart+(va-physfirst)
secs=[(0xd16b,0x1000,0xd200,0x88280000,0x60000020),
      (0x21c,0xf000,0x106,0x8810ca40,0xc0002040),
      (0xc98,0x10000,0x5cc,0x8811d070,0x40002040)]
DST='/srv/storage/upload/leaf-dat8-licence/commondll-re'
for i,(vsize,rva,psize,dataptr,flags) in enumerate(secs):
    f.seek(phys(dataptr)); d=f.read(psize)
    open('%s/sect%d_rva0x%x.bin'%(DST,i,rva),'wb').write(d)
    print("sect%d rva0x%x psize0x%x -> saved"%(i,rva,psize))
f.close()

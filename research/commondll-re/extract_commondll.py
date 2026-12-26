import struct
IMG='/srv/storage/upload/ru-image/872RU_20230625.img'
f=open(IMG,'rb')
sect_phys=0x4080200; psize=0xd200
f.seek(sect_phys); code=f.read(psize); f.close()
out='/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin'
open(out,'wb').write(code)
print("extracted commondll sect0 %d bytes -> %s"%(len(code),out))
words=struct.unpack('<%dI'%(len(code)//4),code[:len(code)//4*4])
wset=set(words)
# candidate key pointers
for label,p in [("key@loadoff 0x884d55b8",0x884d55b8),("key@vbase 0x03b915b8",0x03b915b8),
                ("crc@loadoff 0x884d50d0",0x884d50d0),("crc@vbase 0x03b910d0",0x03b910d0)]:
    cnt=words.count(p) if p in wset else 0
    print("%-28s present=%s count=%d"%(label,p in wset,cnt))

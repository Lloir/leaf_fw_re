import struct
def analyze(path,off,tag):
    f=open(path,'rb'); f.seek(off); hdr=f.read(0x400)
    payload=struct.unpack_from('<I',hdr,0)[0]
    f.seek(off+0x200); seg=f.read(0x400)
    assert seg[:4]==b'MTCP', 'no MTCP'
    count=struct.unpack_from('<I',seg,4)[0]
    at=0x200+0x200; plainAt=0; tot_plain=0; last_at=0; last_sectors=0
    for i in range(count):
        e=seg[0x20+i*0x20:0x20+i*0x20+0x20]
        sectors,plain,packed=struct.unpack_from('<III',e,0)
        tot_plain+=plain; last_at=at; last_sectors=sectors
        at+=sectors*512
    end=last_at+last_sectors*512
    modsize=payload+0x200
    tail=modsize-end
    rom=tot_plain+tail
    print('%s: count=%d tot_plain=0x%x(%.1fMB) end=0x%x modsize=0x%x tail=0x%x ROM=0x%x(%.1fMB)'%(
        tag,count,tot_plain,tot_plain/1e6,end,modsize,tail,rom,rom/1e6))
analyze('/srv/storage/upload/leaf-stock-backup/8252_00016328.bin',0xac0000,'STOCK G214')
analyze('/srv/storage/upload/ru-card-dump/ru_card_head.bin',0x4d00000,'RU   G218')

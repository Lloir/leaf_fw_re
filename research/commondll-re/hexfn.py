import struct
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
def hd(o,n,label):
    print("--- %s  extract off 0x%x ---"%(label,o))
    for a in range(o,o+n,16):
        c=code[a:a+16]
        print(" 0x%05x: %s |%s|"%(a,c.hex(' '),''.join(chr(x) if 32<=x<127 else '.' for x in c)))
hd(0x2ae0,0x40,"rva3ae0 MakeCRC16?")
hd(0x2b30,0x40,"rva3b30 GetSecretKeyForVerUp?")
# where IS real code? find PUSH {..,lr} (b5xx) density per 0x800 block
import struct
hw=struct.unpack('<%dH'%(len(code)//2),code[:len(code)//2*2])
print("\nPUSH{..lr} 0xB5xx density per 0x1000 block:")
for blk in range(0,len(code),0x1000):
    c=sum(1 for i in range(blk//2,min((blk+0x1000)//2,len(hw))) if (hw[i]&0xFF00)==0xB500)
    if c: print("  0x%05x: %d"%(blk,c))

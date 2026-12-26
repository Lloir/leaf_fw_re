import struct
code=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/commondll_sect0.bin','rb').read()
BASE=0x03b91000
N=len(code)
hw=struct.unpack('<%dH'%(N//2),code[:N//2*2])
def w32(o): return struct.unpack_from('<I',code,o)[0] if 0<=o<=N-4 else None
TARGETS={0x03b915b8:"KEY",0x03b910d0:"CRCtbl",
         0x03b970fc:"keyPOOLword",0x03b94630:"crcPOOLword"}
hits=[]
# 1) LDR-literal (16 & 32)
i=0
while i<len(hw):
    h=hw[i]; pc=i*2
    if 0x4800<=h<=0x4FFF:
        tgt=((pc+4)&~3)+(h&0xFF)*4; v=w32(tgt)
        if v in TARGETS: hits.append((BASE+pc,"LDR16",TARGETS[v],hex(v)))
        i+=1; continue
    if h in(0xF85F,0xF8DF) and i+1<len(hw):
        h2=hw[i+1]; imm=h2&0xFFF; b=(pc+4)&~3
        tgt=b+imm if h==0xF8DF else b-imm; v=w32(tgt)
        if v in TARGETS: hits.append((BASE+pc,"LDR32",TARGETS[v],hex(v)))
        i+=2; continue
    i+=1
# 2) MOVW/MOVT
def movw(h1,h2):
    if (h1&0xFBF0)!=0xF240: return None
    return (h1&0xF)<<12|((h1>>10)&1)<<11|((h2>>12)&7)<<8|(h2&0xFF),(h2>>8)&0xF
def movt(h1,h2):
    if (h1&0xFBF0)!=0xF2C0: return None
    return (h1&0xF)<<12|((h1>>10)&1)<<11|((h2>>12)&7)<<8|(h2&0xFF),(h2>>8)&0xF
for i in range(len(hw)-3):
    a=movw(hw[i],hw[i+1])
    if not a: continue
    lo,rd=a
    for j in range(i+2,min(i+16,len(hw)-1)):
        b=movt(hw[j],hw[j+1])
        if b and b[1]==rd:
            val=(b[0]<<16)|lo
            if val in TARGETS: hits.append((BASE+i*2,"MOVW/T",TARGETS[val],hex(val)))
            break
# 3) any absolute word anywhere (table) equal to KEY/CRC, show neighbors
print("REFERENCE HITS:")
for h in hits: print("  ",hex(h[0]),h[1],h[2],h[3])
if not hits: print("   (none via LDR-lit/MOVW-T)")
# 4) locate functions (PUSH {..lr}=0xB5xx) near the pools
print("\nPUSH{..lr} prologues near crc-pool(0x3630) and key-pool(0x60fc):")
for center in (0x3630,0x60fc):
    near=[i*2 for i in range(len(hw)) if (hw[i]&0xFF00)==0xB500 and abs(i*2-center)<0x400]
    print("  near 0x%x:"%center,[hex(BASE+x) for x in near])

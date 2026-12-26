import struct
d=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(d)
# ARM STMFD sp!,{...,lr}: 0xE92D4??? (push with lr) ; count words matching 0xE92D4000 mask 0xFFFFF000? lr=bit14 -> 0x4000
words=struct.unpack('<%dI'%(N//4), d[:N//4*4])
arm_push=sum(1 for w in words if (w&0xFFFF0000)==0xE92D0000 and (w&0x4000))
arm_bx_lr=sum(1 for w in words if w==0xE12FFF1E)  # BX LR
arm_mov_pc_lr=sum(1 for w in words if w==0xE1A0F00E)
# Thumb PUSH {...,lr}: 0xB5xx (16-bit) ; Thumb BX LR = 0x4770
hw=struct.unpack('<%dH'%(N//2), d[:N//2*2])
th_push=sum(1 for h in hw if (h&0xFF00)==0xB500)
th_pop_pc=sum(1 for h in hw if (h&0xFF00)==0xBD00)
th_bx_lr=sum(1 for h in hw if h==0x4770)
print("ARM  STMFD sp!{..lr}=%d  BX LR=%d  MOV PC,LR=%d"%(arm_push,arm_bx_lr,arm_mov_pc_lr))
print("Thumb PUSH{..lr}=%d  POP{..pc}=%d  BX LR=%d"%(th_push,th_pop_pc,th_bx_lr))

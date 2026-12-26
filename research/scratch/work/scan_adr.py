import struct
from capstone import *
d=open('/tmp/claude-1000/s/259610459525/scratchpad/dumprom/navissan_ram.bin','rb').read()
BASE=0x0b6a0000
# string region of interest
STR_LO=0x0b6d3d00; STR_HI=0x0b6d4100
md=Cs(CS_ARCH_ARM,CS_MODE_ARM); md.detail=True
# Disassemble whole thing linearly, resolve ADR / LDR [pc] / ADD rd,pc targets
hits=[]
for ins in md.disasm(d,BASE):
    tgt=None
    if ins.mnemonic=='adr':
        # op_str like "r0, #0x...." -> capstone gives resolved? use operands
        for op in ins.operands:
            if op.type==ARM_OP_IMM: tgt=op.imm
    elif ins.mnemonic.startswith('ldr') and '[pc' in ins.op_str:
        import re; m=re.search(r'\[pc, #(-?0x[0-9a-f]+|-?\d+)\]',ins.op_str)
        if m:
            imm=int(m.group(1),16) if 'x' in m.group(1) else int(m.group(1))
            la=ins.address+8+imm; oo=la-BASE
            if 0<=oo<len(d)-3: tgt=struct.unpack_from('<I',d,oo)[0]
    elif ins.mnemonic=='add' and 'pc' in ins.op_str:
        # add rd, pc, #imm
        import re; m=re.search(r'add\s+\w+, pc, #(0x[0-9a-f]+|\d+)',ins.mnemonic+' '+ins.op_str)
        if m:
            imm=int(m.group(1),16) if 'x' in m.group(1) else int(m.group(1))
            tgt=ins.address+8+imm
    if tgt is not None and STR_LO<=tgt<STR_HI:
        hits.append((ins.address,ins.mnemonic,ins.op_str,tgt))
print("instructions referencing watermark string region:",len(hits))
for a,m,o,t in hits[:40]:
    print("  0x%08x %-7s %-24s -> 0x%08x"%(a,m,o,t))

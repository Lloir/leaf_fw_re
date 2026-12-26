# Ghidra preScript: force Thumb (TMode=1) across whole image + seed entry points
import java.math.BigInteger as BigInteger
from ghidra.program.model.symbol import SourceType
ctx = currentProgram.getProgramContext()
tmode = ctx.getRegister("TMode")
mem = currentProgram.getMemory()
blk = mem.getBlocks()[0]
start = blk.getStart(); end = blk.getEnd()
ctx.setValue(tmode, start, end, BigInteger.valueOf(1))
print("[pre] TMode=1 set over %s..%s" % (start, end))
# seed disassembly entry points at exports so auto-analysis finds them
space = currentProgram.getAddressFactory().getDefaultAddressSpace()
exports = [0x03b93ae0,0x03b93b08,0x03b93b30,0x03b9405c,0x03b9407c]
st = currentProgram.getSymbolTable()
for a in exports:
    addr = space.getAddress(a)
    st.addExternalEntryPoint(addr)
print("[pre] seeded %d entry points" % len(exports))

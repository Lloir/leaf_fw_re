# Ghidra postScript: disassemble (thumb) + create + decompile cipher exports
import java.math.BigInteger as BigInteger
from ghidra.app.decompiler import DecompInterface
from ghidra.util.task import ConsoleTaskMonitor
from ghidra.app.cmd.disassemble import ArmDisassembleCommand
from ghidra.program.model.symbol import SourceType

space = currentProgram.getAddressFactory().getDefaultAddressSpace()
fm = currentProgram.getFunctionManager()
exports = {
 0x03b93ae0:"CApi_MakeCRC16",
 0x03b93b08:"CApi_MakeCRC32",
 0x03b93b30:"CApi_GetSecretKeyForVerUp",
 0x03b9405c:"CApi_SetKeyArrangement",
 0x03b9407c:"CApi_GetKeyArrangement",
}
mon = ConsoleTaskMonitor()
for a,name in exports.items():
    addr = space.getAddress(a)
    cmd = ArmDisassembleCommand(addr, None, True)  # thumb=True
    cmd.applyTo(currentProgram, mon)
    f = fm.getFunctionAt(addr)
    if f is None:
        try:
            createFunction(addr, name)
        except Exception as e:
            print("createFunction err %s: %s"%(name,e))
        f = fm.getFunctionAt(addr)
    if f is not None:
        try: f.setName(name, SourceType.USER_DEFINED)
        except: pass

dec = DecompInterface()
dec.openProgram(currentProgram)
print("\n################ DECOMPILATION ################")
for a,name in exports.items():
    addr = space.getAddress(a)
    f = fm.getFunctionAt(addr)
    print("\n==================== %s @ 0x%08x ====================" % (name, a))
    if f is None:
        print("NO FUNCTION"); continue
    res = dec.decompileFunction(f, 90, mon)
    if res is not None and res.getDecompiledFunction() is not None:
        print(res.getDecompiledFunction().getC())
    else:
        print("decompile failed: %s" % (res.getErrorMessage() if res else "none"))
print("################ END ################")

import ghidra.app.script.GhidraScript;
import ghidra.program.model.lang.Register;
import ghidra.program.model.listing.ProgramContext;
import ghidra.program.model.mem.MemoryBlock;
import java.math.BigInteger;
public class PreRam extends GhidraScript {
    public void run() throws Exception {
        ProgramContext ctx = currentProgram.getProgramContext();
        Register tmode = ctx.getRegister("TMode");
        MemoryBlock blk = currentProgram.getMemory().getBlocks()[0];
        ctx.setValue(tmode, blk.getStart(), blk.getEnd(), BigInteger.valueOf(1));
        println("[pre] TMode=1 whole region (code-heavy kernel image)");
    }
}

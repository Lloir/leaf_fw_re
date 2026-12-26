import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.lang.Register;
import ghidra.program.model.listing.ProgramContext;
import ghidra.program.model.symbol.SymbolTable;
import java.math.BigInteger;

public class SetThumb extends GhidraScript {
    long[] entries = {
        0x03b93ae0L,0x03b93b08L,0x03b93b30L,0x03b9405cL,0x03b9407cL,   // export RVAs
        0x03b945c0L,0x03b94604L,0x03b970a8L,0x03b98184L,0x03b981d8L     // handler ptrs
    };
    public void run() throws Exception {
        ProgramContext ctx = currentProgram.getProgramContext();
        Register tmode = ctx.getRegister("TMode");
        SymbolTable st = currentProgram.getSymbolTable();
        for (long a : entries) {
            Address addr = toAddr(a);
            ctx.setValue(tmode, addr, addr, BigInteger.valueOf(1)); // thumb at entry only
            st.addExternalEntryPoint(addr);
        }
        println("[pre] seeded "+entries.length+" thumb entry points (no global pollution)");
    }
}

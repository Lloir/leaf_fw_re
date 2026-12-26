import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.ArmDisassembleCommand;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.symbol.SourceType;
import ghidra.util.task.ConsoleTaskMonitor;

public class DecompileCipher extends GhidraScript {
    long[] addrs = {0x03b945c0L,0x03b94604L,0x03b970a8L,0x03b98184L,0x03b981d8L,
                    0x03b93ae0L,0x03b93b08L,0x03b93b30L,0x03b9405cL,0x03b9407cL};
    String[] names = {"MakeCRC16_impl","MakeCRC32_impl","GetSecretKey_impl","SetKeyArr_impl","GetKeyArr_impl",
                      "MakeCRC16_exp","MakeCRC32_exp","GetSecretKey_exp","SetKeyArr_exp","GetKeyArr_exp"};
    public void run() throws Exception {
        FunctionManager fm = currentProgram.getFunctionManager();
        ConsoleTaskMonitor mon = new ConsoleTaskMonitor();
        for (int i=0;i<addrs.length;i++){
            Address addr = toAddr(addrs[i]);
            new ArmDisassembleCommand(addr,null,true).applyTo(currentProgram,mon);
            Function f = fm.getFunctionAt(addr);
            if (f==null){ try{ f=createFunction(addr,names[i]); }catch(Exception e){} }
            if (f!=null){ try{ f.setName(names[i],SourceType.USER_DEFINED);}catch(Exception e){} }
        }
        DecompInterface dec = new DecompInterface();
        dec.openProgram(currentProgram);
        println("\n################ DECOMP ################");
        for (int i=0;i<addrs.length;i++){
            Address addr = toAddr(addrs[i]);
            Function f = fm.getFunctionAt(addr);
            println("\n===== "+names[i]+" @ "+addr+" =====");
            if (f==null){ println("NO FUNCTION"); continue; }
            DecompileResults res = dec.decompileFunction(f,120,mon);
            if (res!=null && res.getDecompiledFunction()!=null) println(res.getDecompiledFunction().getC());
            else println("FAILED "+(res!=null?res.getErrorMessage():"null"));
        }
        println("################ END ################");
    }
}

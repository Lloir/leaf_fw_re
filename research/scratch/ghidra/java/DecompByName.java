import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.util.task.ConsoleTaskMonitor;
import java.util.*;
public class DecompByName extends GhidraScript {
    String[] want = {"CApi_GetSecretKeyForVerUp","CApi_MakeCRC32","CApi_MakeCRC16",
                     "CApi_SetKeyArrangement","CApi_GetKeyArrangement","CApi_CheckVerUp",
                     "CApi_VerUp","CApi_DecVerUp","CApi_EncVerUp"};
    public void run() throws Exception {
        FunctionManager fm = currentProgram.getFunctionManager();
        DecompInterface dec = new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon = new ConsoleTaskMonitor();
        println("total functions: "+fm.getFunctionCount());
        // list all exports / symbols matching CApi or crc/key/verup/cipher
        SymbolTable st = currentProgram.getSymbolTable();
        println("\n--- symbols of interest ---");
        for (Symbol s : st.getAllSymbols(true)){
            String n=s.getName();
            if (n.matches("(?i).*(verup|secret|crc|keyarr|cipher|licen|dat8|activ).*"))
                println("  "+n+" @ "+s.getAddress());
        }
        Set<String> set=new HashSet<String>(Arrays.asList(want));
        println("\n################ DECOMP ################");
        for (Function f : fm.getFunctions(true)){
            if (set.contains(f.getName())){
                println("\n===== "+f.getName()+" @ "+f.getEntryPoint()+" =====");
                DecompileResults r=dec.decompileFunction(f,120,mon);
                if(r!=null&&r.getDecompiledFunction()!=null) println(r.getDecompiledFunction().getC());
                else println("FAIL");
            }
        }
        println("################ END ################");
    }
}

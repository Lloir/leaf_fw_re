import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.util.task.ConsoleTaskMonitor;
import java.util.*;
public class DecompileRam extends GhidraScript {
    long[] targets = {0x0843c8ecL, 0x0843c168L}; // key string, crc table
    public void run() throws Exception {
        FunctionManager fm = currentProgram.getFunctionManager();
        ReferenceManager rm = currentProgram.getReferenceManager();
        Listing lst = currentProgram.getListing();
        ConsoleTaskMonitor mon = new ConsoleTaskMonitor();
        DecompInterface dec = new DecompInterface();
        dec.openProgram(currentProgram);
        println("total functions found: "+fm.getFunctionCount());
        Set<Function> hits = new LinkedHashSet<Function>();
        for (long t : targets){
            Address ta = toAddr(t);
            ReferenceIterator it = rm.getReferencesTo(ta);
            int c=0;
            while(it.hasNext()){
                Reference r = it.next();
                Address from = r.getFromAddress();
                Function f = fm.getFunctionContaining(from);
                println("ref to 0x"+Long.toHexString(t)+" from "+from+" func="+(f!=null?f.getName()+"@"+f.getEntryPoint():"NONE"));
                if (f!=null) hits.add(f);
                c++;
            }
            if(c==0) println("no refs to 0x"+Long.toHexString(t));
        }
        println("\n################ DECOMP (ref'ing funcs) ################");
        for (Function f : hits){
            println("\n===== "+f.getName()+" @ "+f.getEntryPoint()+" =====");
            DecompileResults res = dec.decompileFunction(f,120,mon);
            if(res!=null && res.getDecompiledFunction()!=null) println(res.getDecompiledFunction().getC());
            else println("FAILED");
        }
        println("################ END ################");
    }
}

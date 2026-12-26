import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.util.task.ConsoleTaskMonitor;
import java.util.*;
public class KeyUsers extends GhidraScript {
    public void run() throws Exception {
        FunctionManager fm=currentProgram.getFunctionManager();
        ReferenceManager rm=currentProgram.getReferenceManager();
        DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon=new ConsoleTaskMonitor();
        // callers of GetSecretKey_impl 0x407d5328
        Set<Function> users=new LinkedHashSet<Function>();
        for(Reference r: rm.getReferencesTo(toAddr(0x407d5328L))){
            Function cf=fm.getFunctionContaining(r.getFromAddress());
            if(cf!=null) users.add(cf);
        }
        println("GetSecretKey callers: "+users.size());
        // also decompile CRC32 worker + its callers' callers to find orchestrator
        long[] extra={0x407c5ee8L}; // CRC32
        for(long a:extra){ Function f=fm.getFunctionAt(toAddr(a)); if(f!=null) users.add(f); }
        for(Function cf:users){
            println("\n######## "+cf.getName()+" @ "+cf.getEntryPoint()+" ########");
            DecompileResults r=dec.decompileFunction(cf,180,mon);
            println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        }
        // And callers-of-callers of GetSecretKey (the real cipher orchestrator)
        println("\n==== 2nd level (callers of GetSecretKey users) ====");
        Set<Function> l2=new LinkedHashSet<Function>();
        for(Function u:users){
            for(Reference r: rm.getReferencesTo(u.getEntryPoint())){
                Function cf=fm.getFunctionContaining(r.getFromAddress());
                if(cf!=null && !users.contains(cf)) l2.add(cf);
            }
        }
        for(Function cf:l2){
            println("\n######## L2 "+cf.getName()+" @ "+cf.getEntryPoint()+" ########");
            DecompileResults r=dec.decompileFunction(cf,180,mon);
            println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        }
    }
}

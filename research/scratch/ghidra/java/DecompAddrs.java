import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.util.task.ConsoleTaskMonitor;
import java.util.*;
public class DecompAddrs extends GhidraScript {
    long[] workers = {0x407c5e8cL,0x407c5ee8L,0x407d5328L,0x407c51c4L,0x407c51f0L};
    String[] wn = {"CRC16_impl","CRC32_impl","GetSecretKey_impl","SetKeyArr","GetKeyArr"};
    public void run() throws Exception {
        FunctionManager fm=currentProgram.getFunctionManager();
        ReferenceManager rm=currentProgram.getReferenceManager();
        DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon=new ConsoleTaskMonitor();
        // callers of GetSecretKey_impl and CRC32_impl = cipher orchestrators
        long[] key={0x407d5328L,0x407c5ee8L};
        Set<Function> callers=new LinkedHashSet<Function>();
        for(long t:key){
            Address ta=toAddr(t);
            for(Reference r: rm.getReferencesTo(ta)){
                Function cf=fm.getFunctionContaining(r.getFromAddress());
                if(cf!=null) callers.add(cf);
            }
        }
        println("CALLERS of GetSecretKey/CRC32:");
        for(Function cf:callers) println("  "+cf.getName()+" @ "+cf.getEntryPoint());
        // decompile workers
        for(int i=0;i<workers.length;i++){
            Address a=toAddr(workers[i]);
            Function f=fm.getFunctionAt(a); if(f==null){try{f=createFunction(a,wn[i]);}catch(Exception e){}}
            println("\n===== "+wn[i]+" @ "+a+" =====");
            if(f==null){println("no func");continue;}
            DecompileResults r=dec.decompileFunction(f,120,mon);
            println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        }
        // decompile callers (orchestrators)
        for(Function cf:callers){
            println("\n######## CALLER "+cf.getName()+" @ "+cf.getEntryPoint()+" ########");
            DecompileResults r=dec.decompileFunction(cf,180,mon);
            println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        }
    }
}

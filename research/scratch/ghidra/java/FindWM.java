import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.scalar.*;
import ghidra.util.task.ConsoleTaskMonitor;
import java.util.*;
public class FindWM extends GhidraScript {
    long[] strs={0x0b6d3f5cL,0x0b6d3f20L,0x0b6d3ff4L,0x0b6d3d68L}; // unlicensed, qr url, LIC Area, verr
    public void run() throws Exception {
        FunctionManager fm=currentProgram.getFunctionManager();
        ReferenceManager rm=currentProgram.getReferenceManager();
        DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon=new ConsoleTaskMonitor();
        println("functions: "+fm.getFunctionCount());
        Set<Function> hit=new LinkedHashSet<Function>();
        for(long s:strs){ for(Reference r:rm.getReferencesTo(toAddr(s))){ Function cf=fm.getFunctionContaining(r.getFromAddress()); if(cf!=null){hit.add(cf); println("ref to 0x"+Long.toHexString(s)+" from "+r.getFromAddress()+" in "+cf.getName());}}}
        if(hit.isEmpty()){
            // brute: scan all functions' decompiled C for the string constants
            println("no direct refs; scanning decompiled text for string addresses...");
            String[] needles={"b6d3f5c","b6d3f20","b6d3ff4","b6d3f","b6d40"};
            for(Function f:fm.getFunctions(true)){
                DecompileResults r=dec.decompileFunction(f,40,mon);
                if(r==null||r.getDecompiledFunction()==null) continue;
                String c=r.getDecompiledFunction().getC();
                for(String n:needles){ if(c.toLowerCase().contains(n)){ hit.add(f); break; } }
            }
        }
        println("\n################ WM candidate functions ################");
        for(Function f:hit){
            println("\n######## "+f.getName()+" @ "+f.getEntryPoint()+" ########");
            DecompileResults r=dec.decompileFunction(f,180,mon);
            println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        }
    }
}

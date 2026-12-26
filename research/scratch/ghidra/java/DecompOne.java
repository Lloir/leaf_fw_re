import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.util.task.ConsoleTaskMonitor;
public class DecompOne extends GhidraScript {
    public void run() throws Exception {
        String[] a=getScriptArgs();
        FunctionManager fm=currentProgram.getFunctionManager();
        DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon=new ConsoleTaskMonitor();
        for(String s:a){
            long v=Long.decode(s); Address addr=toAddr(v);
            Function fn=fm.getFunctionContaining(addr);
            if(fn==null){ try{fn=createFunction(addr,null);}catch(Exception e){} }
            println("\n==== function at/containing "+s+" => "+(fn!=null?fn.getEntryPoint():"none")+" ====");
            if(fn==null)continue;
            DecompileResults r=dec.decompileFunction(fn,120,mon);
            println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        }
    }
}

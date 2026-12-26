import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.app.cmd.disassemble.ArmDisassembleCommand;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import ghidra.util.task.ConsoleTaskMonitor;
public class DecompFix extends GhidraScript {
    public void run() throws Exception {
        FunctionManager fm=currentProgram.getFunctionManager();
        Address a=toAddr(0x13a94L);
        // remove any function covering this, re-create at 0x13a94
        Function ex=fm.getFunctionContaining(a);
        if(ex!=null) removeFunction(ex);
        new ArmDisassembleCommand(a,null,false).applyTo(currentProgram,new ConsoleTaskMonitor());
        Function fn=fm.getFunctionAt(a);
        if(fn==null) fn=createFunction(a,"watermark_overlay");
        DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon=new ConsoleTaskMonitor();
        println("==== watermark_overlay @0x13a94 ====");
        DecompileResults r=dec.decompileFunction(fn,120,mon);
        println(r!=null&&r.getDecompiledFunction()!=null?r.getDecompiledFunction().getC():"FAIL");
        // callers
        ReferenceManager rm=currentProgram.getReferenceManager();
        for(Reference ref:rm.getReferencesTo(a)){
            Function cf=fm.getFunctionContaining(ref.getFromAddress());
            if(cf!=null){ println("\n==== CALLER "+cf.getName()+" @"+cf.getEntryPoint()+" ===="); 
                DecompileResults r2=dec.decompileFunction(cf,120,mon);
                println(r2!=null&&r2.getDecompiledFunction()!=null?r2.getDecompiledFunction().getC():"FAIL"); }
        }
    }
}

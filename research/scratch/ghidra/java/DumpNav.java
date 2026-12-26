import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.util.task.ConsoleTaskMonitor;
public class DumpNav extends GhidraScript {
    public void run() throws Exception {
        FunctionManager fm=currentProgram.getFunctionManager();
        DecompInterface dec=new DecompInterface(); dec.openProgram(currentProgram);
        ConsoleTaskMonitor mon=new ConsoleTaskMonitor();
        int n=fm.getFunctionCount();
        println("FUNCTIONS "+n);
        for(Function f:fm.getFunctions(true)){
            DecompileResults r=dec.decompileFunction(f,45,mon);
            if(r!=null&&r.getDecompiledFunction()!=null){
                println("\n@@@FUNC "+f.getEntryPoint()+" "+f.getName());
                println(r.getDecompiledFunction().getC());
            }
        }
    }
}

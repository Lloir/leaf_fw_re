package main
import ("fmt";"os";"bytes";"dumprom/wince")
func main(){
 img,_:=os.ReadFile("/srv/storage/upload/nand_14300243_00016328.bin")
 out:="/work/"
 needles:=[][]byte{[]byte("Backuping"),[]byte("Flasher"),[]byte("UPDATE.DAT"),[]byte("license data"),[]byte("System will be rebooted")}
 for _,region:=range []int{0x0,0x60000}{
   e,err:=wince.NewExtractorAt(img,region)
   if err!=nil{fmt.Printf("region %#x: %v\n",region,err);continue}
   fmt.Printf("=== region %#x: %d modules ===\n",region,len(e.Modules))
   for _,m:=range e.Modules{
     secs,err:=m.Sections()
     if err!=nil{fmt.Printf("  %s sec err %v\n",m.Name,err);continue}
     fmt.Printf("  module %s vbase=%#x entry=%#x secs=%d\n",m.Name,m.E32.VBase,m.E32.EntryRVA,len(secs))
     for _,s:=range secs{
       fn:=fmt.Sprintf("%sr%x_%s_%s.bin",out,region,m.Name,s.Name)
       os.WriteFile(fn,s.Data,0644)
       hits:=""
       for _,nd:=range needles{ if bytes.Contains(s.Data,nd){hits+=string(nd)+" "} }
       fmt.Printf("    %-10s rva=%#x vbase=%#x size=%#x -> %s %s\n",s.Name,s.RVA,m.E32.VBase+s.RVA,len(s.Data),fn,func()string{if hits!=""{return "HITS: "+hits};return ""}())
     }
   }
 }
}

package main
import ("fmt";"os";"strings";"dumprom/wince")
func main(){
 img,_:=os.ReadFile("/srv/storage/upload/nand_14300243_00016328.bin")
 e,_:=wince.NewExtractorAt(img,0x1c0000)
 want:=map[string]bool{"Failsafe.exe":true,"commondll.dll":true,"Flash.dll":true,"AppLaunch.dll":true,"SYS_INF.dll":true,"DrawOi.exe":true,"k.UPDATEAPI.dll":true,"UPDATEAPI.dll":true}
 for _,m:=range e.Modules{
   if !want[m.Name]{continue}
   secs,err:=m.Sections(); if err!=nil{fmt.Println(m.Name,"err",err);continue}
   for _,s:=range secs{
     fn:=fmt.Sprintf("/work/%s_%s.bin",strings.ReplaceAll(m.Name,".","_"),s.Name)
     os.WriteFile(fn,s.Data,0644)
     fmt.Printf("%-16s %-8s vbase=%#x size=%#x -> %s\n",m.Name,s.Name,m.E32.VBase+s.RVA,len(s.Data),fn)
   }
 }
}

package main
import ("encoding/json";"fmt";"os";"dumprom/wince")
func main(){
 img,_:=os.ReadFile("/srv/storage/upload/nand_14300243_00016328.bin")
 e,_:=wince.NewExtractorAt(img,0x1c0000)
 out:="/work/updapi/"
 for _,m:=range e.Modules{
   if m.Name!="k.UPDATEAPI.dll"{continue}
   secs,err:=m.Sections()
   if err!=nil{fmt.Println("sec err",err);return}
   type Si struct{Name string;RVA,VSize,VBase uint32;File string}
   var meta []Si
   for _,s:=range secs{
     fn:=fmt.Sprintf("%sk.UPDATEAPI.%s.bin",out,s.Name)
     os.WriteFile(fn,s.Data,0644)
     meta=append(meta,Si{s.Name,s.RVA,uint32(len(s.Data)),m.E32.VBase+s.RVA,fn})
   }
   j,_:=json.MarshalIndent(map[string]any{"name":m.Name,"vbase":m.E32.VBase,"entry":m.E32.EntryRVA,"sections":meta},"","  ")
   os.WriteFile(out+"meta.json",j,0644)
   fmt.Printf("extracted %s vbase=%#x sections=%d\n",m.Name,m.E32.VBase,len(secs))
   for _,s:=range meta{fmt.Printf("  %-10s rva=%#x vbase=%#x size=%#x\n",s.Name,s.RVA,s.VBase,s.VSize)}
 }
}

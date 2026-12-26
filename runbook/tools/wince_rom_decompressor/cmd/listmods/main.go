package main
import ("fmt";"os";"strings";"dumprom/wince")
func main(){
 img,_:=os.ReadFile("/srv/storage/upload/nand_14300243_00016328.bin")
 e,err:=wince.NewExtractorAt(img,0x1c0000)
 if err!=nil{fmt.Println(err);return}
 fmt.Printf("region 0x1c0000: %d modules\n",len(e.Modules))
 for _,m:=range e.Modules{
   n:=strings.ToLower(m.Name)
   flag:=""
   for _,k:=range []string{"upd","flash","prg","vup","boot","fail","safe","dl","download","write"}{
     if strings.Contains(n,k){flag=" <== updater?";break}
   }
   fmt.Printf("  %-26s vbase=%#x%s\n",m.Name,m.E32.VBase,flag)
 }
}

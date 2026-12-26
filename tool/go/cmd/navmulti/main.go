package main
import ("encoding/binary";"fmt";"os";"strconv"
 qc "LeafSDTools_Companion/patch/qy8consent")
func main(){
  img,_:=os.ReadFile(os.Args[1]); off,_:=strconv.ParseInt(os.Args[2],0,64)
  payload:=binary.LittleEndian.Uint32(img[off:]); size:=int64(payload)+0x200
  if off+size>int64(len(img)){size=int64(len(img))-off}
  rom,err:=qc.DecompressNavMulti(img[off:off+size])
  if err!=nil{fmt.Println("err",err);return}
  os.WriteFile(os.Args[3],rom,0644)
  fmt.Printf("TOTAL rom=%d bytes (0x%x) -> %s\n",len(rom),len(rom),os.Args[3])
}

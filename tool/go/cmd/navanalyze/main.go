package main
import ("encoding/binary";"fmt";"os";"strconv";"strings"
 qc "LeafSDTools_Companion/patch/qy8consent"
 "LeafSDTools_Companion/patch/wince")
func main(){
  img,_ := os.ReadFile(os.Args[1])
  off,_ := strconv.ParseInt(os.Args[2],0,64)
  // container size = payloadLen + segOffset(0x200)
  payload := binary.LittleEndian.Uint32(img[off:]); size := int64(payload)+0x200
  if off+size>int64(len(img)) { size=int64(len(img))-off }
  mod := img[off:off+size]
  rom,name,err := qc.DecompressNav(mod)
  if err!=nil { fmt.Println("decompress:",name,err); return }
  fmt.Printf("nav=%s rom=%d bytes\n",name,len(rom))
  ex,err := wince.NewExtractorAt(rom,0)
  if err!=nil { ex,err=wince.NewExtractor(rom) }
  if err!=nil { fmt.Println("rom parse:",err); return }
  fmt.Printf("modules=%d files=%d\n",len(ex.Modules),len(ex.Files))
  for _,m:=range ex.Modules {
    n:=strings.ToLower(m.Name); flag:=""
    for _,k:=range []string{"carplay","ipod","ufn","usb","iap","mfi","aac","navi","licen","activ","screenstate","consent","oi","mirror","smart"} {
      if strings.Contains(n,k){flag=" <==";break}
    }
    fmt.Printf("  M %s%s\n",m.Name,flag)
  }
}

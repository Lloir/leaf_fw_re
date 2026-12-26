package main
import (
  "bytes"; "fmt"; "os"; "strings"
  "dumprom/wince"
)
func main(){
  img,_:=os.ReadFile("/home/lloir/leaf_fw/firmware/872RU_20230625.img")
  // window already full file; ROM starts at 0x14600200
  e,err:=wince.NewExtractorAt(img, 0x14600200)
  if err!=nil{ fmt.Println("extract err",err); return }
  fmt.Println("modules:",len(e.Modules))
  os.MkdirAll("/tmp/claude-1000/s/259610459525/scratchpad/dumprom/out",0755)
  kws:=[]string{"DAT8",".dat",".key","activ","Activ","ACTIV","licen","Licen","hmac","HMAC","Clarion","FRNO","UNIT_ID","MagicGate","OpenMG","SHA1","sha1","DRM","EvnaviCipher","Sec_Check"}
  magic:=[]byte{0x44,0x41,0x54,0x38}
  for _,m:=range e.Modules{
    secs,err:=m.Sections()
    if err!=nil{ continue }
    var hits []string
    for _,s:=range secs{
      if bytes.Contains(s.Data,magic){ hits=append(hits,"DAT8magic@"+s.Name) }
      for _,k:=range kws{
        if k!="DAT8" && bytes.Contains(s.Data,[]byte(k)){ hits=append(hits,k) }
      }
      // write decompressed section
      fn:=fmt.Sprintf("/tmp/claude-1000/s/259610459525/scratchpad/dumprom/out/%s.%s.bin",m.Name,s.Name)
      os.WriteFile(fn,s.Data,0644)
    }
    if len(hits)>0{
      fmt.Printf("%-28s vbase=%#x  HITS: %s\n", m.Name, m.E32.VBase, strings.Join(uniq(hits),","))
    }
  }
}
func uniq(a []string)[]string{ seen:=map[string]bool{}; var o []string; for _,x:=range a{ if !seen[x]{seen[x]=true;o=append(o,x)} }; return o }

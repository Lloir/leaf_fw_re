// patchqr: disable navissan qr.exe in a G218ENNI AUI .mod by NOP-ing its entry
// (mov r0,#0 ; bx lr), recompressing the affected MTCP/LZ4HC chunk and fixing all
// word-sum checksums (chunk wordSum, seg2 drift, SUM4). Usage: patchqr in.mod out.mod
package main
import ("bytes";"encoding/binary";"fmt";"os"
 "LeafSDTools_Companion/patch/qy8consent/lz4hc")
func ws(b []byte) uint32 { var s uint32; for i:=0;i+4<=len(b);i+=4 { s+=binary.LittleEndian.Uint32(b[i:]) }; return s }
func main(){
  if len(os.Args)!=3 { fmt.Println("usage: patchqr in.mod out.mod"); os.Exit(2) }
  mod,err:=os.ReadFile(os.Args[1]); if err!=nil{panic(err)}
  const sector=512
  seg2:=0xc06c00
  seg2Sum:=binary.LittleEndian.Uint32(mod[0xbc:])
  seg2Len:=int(binary.LittleEndian.Uint32(mod[0xb8:]))
  cnt:=int(binary.LittleEndian.Uint32(mod[seg2+4:]))
  at:=seg2+sector; romPlain:=0
  s1:=0x200; c1:=int(binary.LittleEndian.Uint32(mod[s1+4:])); s1plain:=0
  for k:=0;k<c1;k++{ s1plain+=int(binary.LittleEndian.Uint32(mod[s1+0x20+k*0x20+4:])) }
  entryROM:=0x2e86a8c  // overlay renderer FUN_00023a8c (leave CRT entry 0x2e91130 intact)
  done:=false
  for k:=0;k<cnt;k++{
    eo:=seg2+0x20+k*0x20
    sectors:=int(binary.LittleEndian.Uint32(mod[eo:])); plain:=int(binary.LittleEndian.Uint32(mod[eo+4:])); packed:=int(binary.LittleEndian.Uint32(mod[eo+8:]))
    room:=sectors*sector
    cr:=s1plain+romPlain
    if entryROM>=cr && entryROM<cr+plain{
      off:=entryROM-cr
      var dec []byte; var e error
      if packed>=plain{ dec=append([]byte{},mod[at:at+plain]...) } else { dec,e=lz4hc.Uncompress(mod[at:at+packed],plain); if e!=nil{panic(e)} }
      if bytes.Equal(dec[off:off+8],[]byte{0x00,0x00,0xa0,0xe3,0x1e,0xff,0x2f,0xe1}){
        fmt.Println("qr.exe already patched (mov r0,#0; bx lr) - input is already disabled; writing unchanged")
        if e:=os.WriteFile(os.Args[2],mod,0644); e!=nil{panic(e)}; return }
      if !bytes.Equal(dec[off:off+8],[]byte{0x0d,0xc0,0xa0,0xe1,0x0f,0x00,0x2d,0xe9}){ fmt.Println("unexpected entry bytes:",dec[off:off+8]); os.Exit(1) }
      copy(dec[off:],[]byte{0x00,0x00,0xa0,0xe3,0x1e,0xff,0x2f,0xe1}) // mov r0,#0 ; bx lr
      np:=lz4hc.Compress(dec)
      back,e2:=lz4hc.Uncompress(np,plain); if e2!=nil||!bytes.Equal(back,dec){ fmt.Println("roundtrip fail"); os.Exit(1) }
      if len(np)>room{ fmt.Println("over room"); os.Exit(1) }
      fmt.Printf("qr.exe overlay chunk%d: %d->%d bytes (room %d)\n",k,packed,len(np),room)
      for j:=0;j<room;j++{ mod[at+j]=0 }
      copy(mod[at:],np)
      binary.LittleEndian.PutUint32(mod[eo+8:],uint32(len(np)))
      binary.LittleEndian.PutUint32(mod[eo+0xc:],ws(mod[at:at+room]))
      done=true; break
    }
    at+=room; romPlain+=plain
  }
  if !done{ fmt.Println("qr.exe chunk not found"); os.Exit(1) }
  res:=seg2+0x1c
  if binary.LittleEndian.Uint32(mod[res:])!=0{ fmt.Println("seg2 reserved word not zero"); os.Exit(1) }
  drift:=seg2Sum - ws(mod[seg2:seg2+seg2Len])
  binary.LittleEndian.PutUint32(mod[res:],drift)
  if ws(mod[seg2:seg2+seg2Len])!=seg2Sum{ fmt.Println("seg2 sum reconcile failed"); os.Exit(1) }
  binary.LittleEndian.PutUint32(mod[0x34:],ws(mod[0x200:]))
  s1sum:=binary.LittleEndian.Uint32(mod[0x9c:]); s1len:=int(binary.LittleEndian.Uint32(mod[0x98:]))
  if s1sum!=ws(mod[0x200:0x200+s1len]){ fmt.Println("seg1 sum mismatch"); os.Exit(1) }
  if err:=os.WriteFile(os.Args[2],mod,0644); err!=nil{panic(err)}
  fmt.Printf("OK: seg1=%08x seg2=%08x drift=%08x SUM4=%08x -> %s (%d bytes)\n",s1sum,seg2Sum,drift,ws(mod[0x200:]),os.Args[2],len(mod))
}

package qy8consent
import ("encoding/binary";"fmt"
 "LeafSDTools_Companion/patch/qy8consent/lz4hc")
// DecompressNavMulti handles multi-MTCP-segment nav .mods (e.g. G218ENNI.150).
func DecompressNavMulti(mod []byte) ([]byte, error) {
    var out []byte
    // scan for every "MTCP" with a sane chunk count (1..40)
    for off := 0; off+8 < len(mod); {
        i := indexMTCP(mod, off)
        if i < 0 { break }
        off = i + 4
        cnt := int(binary.LittleEndian.Uint32(mod[i+4:]))
        if cnt < 1 || cnt > 40 { continue }
        // chunk entries at i+0x20, chunk data starts at i+sectorSize(0x200)
        at := i + 0x200
        ok := true
        var segbytes []byte
        for k := 0; k < cnt; k++ {
            eo := i + 0x20 + k*0x20
            if eo+12 > len(mod) { ok=false; break }
            sectors := int(binary.LittleEndian.Uint32(mod[eo:]))
            plain := int(binary.LittleEndian.Uint32(mod[eo+4:]))
            packed := int(binary.LittleEndian.Uint32(mod[eo+8:]))
            room := sectors*512
            if sectors<1||plain<1||packed<1||packed>room||at+room>len(mod) { ok=false; break }
            var dec []byte
            if packed >= plain {
                dec = mod[at:at+plain] // stored uncompressed
            } else {
                var err error
                dec, err = lz4hc.Uncompress(mod[at:at+packed], plain)
                if err != nil { ok=false; break }
            }
            segbytes = append(segbytes, dec...)
            at += room
        }
        if ok && len(segbytes)>0 {
            fmt.Printf("  seg@0x%x: %d chunks -> %d bytes\n", i, cnt, len(segbytes))
            out = append(out, segbytes...)
            off = at // continue scanning after this segment's data
        }
    }
    return out, nil
}
func indexMTCP(b []byte, from int) int {
    for i:=from; i+4<=len(b); i++ { if b[i]=='M'&&b[i+1]=='T'&&b[i+2]=='C'&&b[i+3]=='P' { return i } }
    return -1
}

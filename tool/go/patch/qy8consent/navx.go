package qy8consent
import ("encoding/binary";"fmt")
// DecompressNav reconstructs the WinCE ROM from a nav .mod container.
func DecompressNav(mod []byte) ([]byte, string, error) {
    if len(mod) < segOffset+sectorSize { return nil,"",fmt.Errorf("short") }
    name,_ := readName(mod[:offSegTable])
    cs,err := chunks(mod); if err!=nil { return nil,name,err }
    seg0,_,err := decompressAll(mod,cs); if err!=nil { return nil,name,err }
    end := cs[len(cs)-1].at + cs[len(cs)-1].sectors*sectorSize
    rom := append([]byte{},seg0...); rom = append(rom, mod[end:]...)
    _ = binary.LittleEndian
    return rom,name,nil
}

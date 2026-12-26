package main

import (
	"bytes"
	"encoding/binary"
	"fmt"
	"os"

	"dumprom/wince"
)

func main() {
	img, err := os.ReadFile("/srv/storage/upload/nand_14300243_00016328.bin")
	if err != nil {
		fmt.Println("read:", err)
		return
	}
	fmt.Printf("NAND size = %d (%#x)\n", len(img), len(img))

	sig := []byte{0x45, 0x43, 0x45, 0x43} // "ECEC"
	from := 0
	n := 0
	for {
		idx := bytes.Index(img[from:], sig)
		if idx < 0 {
			break
		}
		pos := from + idx
		from = pos + 4
		sigOff := pos
		if sigOff < 64 {
			continue
		}
		start := sigOff - 64
		loadBase := binary.LittleEndian.Uint32(img[sigOff+4 : sigOff+8])
		romHdrOff := binary.LittleEndian.Uint32(img[sigOff+8 : sigOff+12])
		n++
		fmt.Printf("\n=== ECEC #%d  sig@file=%#x start@file=%#x  loadBase(VA romhdr)=%#x romHdrOff=%#x  => romhdr VA-start=%#x\n",
			n, sigOff, start, loadBase, romHdrOff, romHdrOff)
		e, err := wince.NewExtractorAt(img, start)
		if err != nil {
			fmt.Println("   extractor err:", err)
			continue
		}
		fmt.Printf("   PhysFirst=%#x PhysLast=%#x NumMods=%d NumFiles=%d LoadOffset=%#x\n",
			e.RomHdr.PhysFirst, e.RomHdr.PhysLast, e.RomHdr.NumMods, e.RomHdr.NumFiles, e.LoadOffset)
		// show first few module names, plus any Telema/CC names
		shown := 0
		for _, m := range e.Modules {
			lname := m.Name
			if shown < 6 {
				fmt.Printf("      mod: %-24s vbase=%#x\n", lname, m.E32.VBase)
				shown++
			}
		}
		// targeted scan for the modules we care about
		for _, m := range e.Modules {
			ln := m.Name
			for _, kw := range []string{"Telema", "TELEMA", "telema", "CC.DLL", "CC.dll", "auiapp", "AUIAPP", "Carwing", "Agree"} {
				if bytes.Contains([]byte(ln), []byte(kw)) {
					fmt.Printf("   >>> TARGET MODULE: %s vbase=%#x\n", ln, m.E32.VBase)
					break
				}
			}
		}
		for _, f := range e.Files {
			ln := f.Name
			for _, kw := range []string{"Telema", "TELEMA", "telema", "Carwing", "Agree", "CC"} {
				if bytes.Contains([]byte(ln), []byte(kw)) {
					fmt.Printf("   >>> TARGET FILE: %s\n", ln)
					break
				}
			}
		}
	}
	fmt.Printf("\nTotal ECEC regions found: %d\n", n)
}

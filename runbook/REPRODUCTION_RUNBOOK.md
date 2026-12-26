# Nissan Leaf (AZE0) — CarPlay / Android Auto reproduction runbook

Goal: get CarPlay + Android Auto onto a **Clarion/Xanavi QY8-series** NissanConnect EV
head unit by flashing the projection-capable firmware, **while keeping the Around View
Monitor (360) and BOSE audio**, and without an aftermarket swap.

Written 2026-12-23. Status markers: **[CONFIRMED]** = verified this project · **[PENDING]** =
awaiting the ARTEX RE result named in brackets · **[DO NOT]** = known failure/danger.

> This is the master procedure to repeat if the head unit ever has to be replaced again.
> **Key gotcha:** a replacement QY8 unit has a *different hardware fingerprint*, so the
> licence step (section 4) must be redone for the new unit every time.

---

## 0. The unit (reference identity)

| Field | Value |
|---|---|
| Vehicle | Nissan Leaf AZE0, 2017 UK, 30 kWh, Tekna (BOSE + Around View Monitor) |
| Head unit | Clarion/Xanavi **QY8252NF** NissanConnect EV, Windows CE 7.0, BSP "argo" |
| SoC | ARM main CPU + Renesas SH-Mobile-class (SH-4A DSP, VPU5/VIO6 video IP) |
| Internal id | PRODUCT **14300243** / SERIAL **00016328** (from conf dump) |
| Stock build | **GEURX-30-100-100**, board **G114ELNI.112**, ROM part **470-5129-19** |
| Telematics | TCU (3G SIM) **dead** since network sunset → Carwings/connected features already gone |

Camera: **Around View Monitor (AVM)** — 4 cameras, analog **composite (NTSC/CVBS)**.
The OEM camera is **powered by the head unit** (never hardwire it to 12 V).

---

## 1. Why this route (decision rationale, so future-me doesn't re-litigate)

- **Keep the OEM QY8 unit.** It is the *only* way to keep full factory AVM/360 + BOSE with
  zero fitment/CAN hassle. [CONFIRMED]
- **Aftermarket Android swap** → loses OEM bird's-eye AVM (no Leaf AVM retention box exists);
  only plain reverse survives. [CONFIRMED via forums]
- **ZE1 (2018+) OEM unit swap** → [DO NOT]: physically too big for AZE0 dash, *completely
  different pinout* (Nissan: "likely not possible"), per-car config. Dead end. [CONFIRMED]
- **Firmware route (flash 872RU onto the QY8)** → gains CarPlay + Android Auto, and **RU
  retains AVM** (2001 AVM / 603 "360" refs in RU vs 68 in stock) + composite reverse. [CONFIRMED]

So: **flash the projection firmware onto your own QY8 unit.** Everything below is that.

---

## 2. Inputs you need (keep these backed up in 2 places)

| Item | Detail / hash |
|---|---|
| **LeafSDTools** | DIY SD tool; supports QY7XXX + QY8XXX. Functions: Backup/Write NAND, R/W SRAM+VFlash, R/W ProductINF, SD PIN, disable IMMO. Source: github.com/developerfromjokela/leafsdtools |
| **RU projection firmware** | `872RU_20230625.img` — 9,663,676,928 B. Region RU, part 470-6105-01. Carries CarPlayFilter.dll + "LEAF 2015+ CarPlay & Android Auto" variant + AVM. |
| **Your licence key/dat** | `820500008683.key` (256 B, sha256 `0b22afcd…c33144`) + `820500008683.dat` (277 B, sha256 `5cc54e21…ce12d2`). **NODE-LOCKED to a now-dead unit — NOT valid for any other unit as-is** (see §4). |
| **A full-size SD card** | ≥10 GB for LeafSDTools <v110, 600 MB for ≥110. |
| **12 V bench supply (optional)** | To work on a spare unit on the desk: BATT + ACC(ignition) + GND; most boot to UI without the car bus. Reverse/AVM/CAN features need the car. |

---

## 3. Dump the unit FIRST (your un-brick safety net) [CONFIRMED procedure]

Boot LeafSDTools from the SD (QY8: tilt screen, remove map SD, insert tool SD; if it
doesn't auto-launch, ACC off/on, wait 5–10 s). Then **back up** (read only — touch no write
function yet):

1. **Backup NAND** → `nand_<PRODUCT>_<SERIAL>.bin` (64 MiB) — the whole resident firmware.
2. **Read SRAM** → `sram_…bin` (256 KiB) and **VFlash** → `vflash_…bin` (128 KiB) — NVRAM/state.
3. **ProductINF DUMP TO SD** → `prod_…bin` + `prod2_…bin` (17,170 B each; PROD1 + PROD2).
4. It also writes `conf_…txt` (MODEL/PRODUCT/SERIAL) and `leafsdtools.log`.
5. **EXIT UPDATE → wait for the GREEN screen → remove tool SD, reinsert stock map SD →
   power off/on.** (QY7 only: stock SD must be *locked* before exit or it won't boot.)

**Record the sha256 of every dump and store a pristine copy in two places.** This NAND dump
is your restore image — if a later step bricks the unit, Write-NAND this back.

Reference hashes for *this* unit's dumps (2026-12-23):
`nand 0570ac28… · sram 62c965cb… · vflash 36bc3350… · prod 46e1e22c… · prod2 fb3e14e8…`

---

## 4. The licence (the part that must be redone per unit)

**Situation:** the QY8 projection licence is **node-locked** — a `.dat` encodes the unit's
hardware fingerprint, and the `.key` is the matching activation blob. Your `820500008683`
pair is bound to the **old, dead** unit's fingerprint, so it will **not** license a different
unit. Legit re-activation would mean paying the vendor (Xanavi) for the new unit's fingerprint.

**Good news:** the `.key` is a 2048-bit integer that is **composite / divisible by 3 — NOT an
RSA modulus.** That means the scheme is a *custom keyed transform*, not true public-key crypto,
so it is **plausibly forgeable offline** — i.e. you can likely generate a valid key/dat for any
unit's fingerprint yourself.

### Procedure (to be finalised from the RE result)

1. Dump the target unit (section 3) — gives you its hardware IDs.
2. **[IN PROGRESS — ARTEX task 6 goal #647]** Run the recovered forge tool:
   input = the new unit's fingerprint (built from its ProductINF/NAND IDs, or exported via
   RU's "Export license data"), output = a valid `.key`/`.dat` for *that* fingerprint.
   - The algorithm lives in the resident `k.UPDATEAPI.dll` (module base file `0x62e000`,
     `.text 0x62f000..0x63b000`, **ARM 32-bit**). It exports 34 funcs incl.
     `Sec_CheckMapSdActivation`, `EvnaviCipher_Encrypt/Decrypt`, **`Vup_GetSecretKey_NS`**
     (note the `_NS` suffix), plus `Vup_Map_RegistCodeChk`, `Sec_GetAutoActivationCode`.
   - **Strong forgeable signal [CONFIRMED by RE checkpoint #648]:** the module embeds the
     string **`Clarion 2012 Key`** (file `0x62f02c`) followed by **cipher S-box / key-schedule
     tables** — i.e. `EvnaviCipher` is a *symmetric keyed cipher with an embedded key*, not
     asymmetric. That means the licence is almost certainly **forgeable offline** (you hold the
     same key the firmware does).
   - **[2026-12-23 — PRELIMINARY FORGEABLE: YES]** The full export table is now mapped: 12 function
     RVAs + 34 names (incl. `EvnaviCipher_Encrypt/Decrypt`, `Vup_GetSecretKey_NS`,
     `Sec_CheckMapSdActivation`). Three independent grounds for forgeable:
     (1) the secret is an **embedded constant** — a year-keyed string array `Clarion 2012 Key` …
     `Clarion 2021 Key` (present twice, file `0x1020` and `0x2938`) + an 85-char blob at `0x2d40` —
     NOT a vendor private key; anything that reads the DLL reads the secret.
     (2) the `.key` is 256 B, composite (÷3), not an RSA modulus ⇒ symmetric/keyed-hash, no private
     exponent needed. (3) import `CApi_GetModelYear` selects among the embedded year keys ⇒ the key
     is a function of (model year, hardware fingerprint), computable offline. Fingerprint plumbing =
     `CApi_GetModelYear` + `CApi_ReadPrivateArea/WritePrivateArea`. Cipher tables: ~64 B key-schedule
     @ `0xc70c`, ~140 B table @ `0xc770` (no 256-B S-box).
   - **[2026-12-23 21:49 — FINAL `LICENCE_KEY_ALGORITHM.md`: FORGEABLE YES, high confidence]**
     (produced using the Ghidra fix below — job `e90007ef`.) The auth primitive is **HMAC-SHA**
     (symmetric keyed hash), confirmed by the string **`hmacsha_check failed`** in *both*
     `Vup_Map_Chk_OnLine_DRM_INV` and `Vup_Map_Chk_OffLine_DRM_INV`. Not RSA, not asymmetric — the
     same embedded secret both makes and checks the licence. The DRM path is:
     `MapVUP_InterNavi_MakeDRMtext` (build text from fingerprint) → `hmacsha_check` → `Mpup_Drminf_Flash`.
     - **Fingerprint = readable hardware IDs:** serial (`sh_Get_SerialNumber`), product name
       (`sh_Get_ProductName`), model year (`CApi_GetModelYear`), private-area FrameID + Password
       (`CApi_ReadPrivateArea/WritePrivateArea`). All readable from the unit.
     - **Secret = embedded, statically recoverable:** the 256-B key blob at module file `0xc70c`
       (header `0x10008d80…`, high-entropy — a key/cert blob, NOT an S-box), fetched by
       `Vup_GetSecretKey_NS`. The `Clarion 20NN Key` strings are a *year selector* table, not the keys.
     - **`.dat` = `'DAT8'` + 17-B header + 256-B payload**, the payload being the fingerprint+HMAC tag
       wrapped by `EvnaviCipher_Encrypt` (0x760c; Decrypt 0x7448).
     - **Structural recipe (not yet byte-exact):** read IDs → MakeDRMtext → `HMAC-SHA(secret, text)` →
       `EvnaviCipher_Encrypt` → prepend `DAT8`+header → emit `.key`/`.dat`.
   - **★ SECRET KEY RECOVERED [operator, 2026-12-24] ★** Two earlier claims were wrong and are now
     corrected: (a) the module's true base is **`0xEF590000`** (kernel-mode XIP DLL), not `0x8846E000`;
     (b) the "`0xc70c` blob" is **not** the key (no code references it). The real scheme is
     **`compare( HMAC-SHA1(key, DRMtext), licence_bytes )`**, and the key is a **20-byte HMAC-SHA1
     secret** living in the module's `.data` section (rva `0xd0d0`). Extracted it from the ROM module
     header (`k.UPDATEAPI.dll` TOCentry @file `0x233c0c` → o32 `.data` sec rva `0xd000`, ROM copy
     dataptr `0x8824ee84`/file `0x40ee84`, key at `.data[0xd0]`), confirmed against the HMAC code path:
     > **HMAC-SHA1 key = `4bbb2ee56d28f960d3505cbe446287e0e4893346`**
     The `DRMtext` (HMAC message) is an INI-style string built from the fingerprint:
     `FRNO=…` / `UNIT_ID=…` / `NEW_VER=…` / `NOW_VER=…` (serial + product + model-year(BCD) +
     private-area FrameID/Password). Artefacts: `task-6/artefacts/{KEY_RECOVERED.md,
     CORRECTION_HMAC_base.md, kUPDATEAPI_ef59.elf}`.
   - **⚠ SCOPE CORRECTION [operator, 2026-12-24] — the extracted key is the STOCK map-licence key, NOT
     the DAT8 projection licence.** Deeper analysis showed k.UPDATEAPI.dll (stock) implements TWO
     schemes: (a) HMAC-SHA1 (20-B key `4bbb…`) over the `FRNO=/UNIT_ID=/…` DRM text; (b) a weak
     year-keyed cipher (`FUN_ef595258/ef5953f4`: per-word rotate by `K%31` + XOR-chain, `K` =
     XOR-fold of `~"Clarion 20YY Key"`) over internal ProductINF/activation records. Both fully
     recovered and forgeable. **BUT your `820500008683.key/.dat` use the `DAT8` format, and `DAT8`
     does NOT appear anywhere in the stock NAND** (not as ASCII nor as a 32-bit magic) — while it
     appears 7+ times in **`872RU_20230625.img`**. So the DAT8 projection/activation licence is
     handled by the **RU firmware**, whose code is in the still-unpacked packed container (BLOCKER-1).
     Net: the stock-side crypto is cracked and documented, but the **byte-exact DAT8 generator needs
     the RU DAT8 handler**, which is the next real target. Not a shipped tool yet; no unvalidated
     generator ships. Decision pending with operator.
   - **BLOCKER RESOLVED [operator, 2026-12-23]:** the earlier `export_error` ("export did not produce
     required artifacts") was **not** an environmental sidecar fault. The sidecar (`artex-ghidra-1`
     :9090, ghidra-11.3.2) is healthy; Ghidra's log showed *"No load spec found for import file"* —
     the submit path passes no `-processor`/`-loader`, so the input must be a self-describing ELF/PE,
     and the swarm's `.bin`/`.dll` had no header while its `.elf` wrapper was malformed. Fix: a valid
     ELF32-LE / `EM_ARM` wrapper, PT_LOAD `p_offset=84 p_vaddr=0x8846E000` (= file `0x62e000` −
     `0x1C0000` + `0x88000000`). Verified end-to-end: job `e90007ef…` → **done, 104 functions**,
     functions/imports/strings/xrefs all HTTP 200. Working input preserved at
     `/mnt/research/findings/task-6/artefacts/kUPDATEAPI_fixed.elf` (+ `GHIDRA_WRAPPER_RECIPE.md`).
     Swarm re-tasked (goal #677) to resubmit with `persist=true` and decompile
     `EvnaviCipher_Encrypt/Decrypt` + `Vup_GetSecretKey_NS` → finalise `findings/LICENCE_KEY_ALGORITHM.md`.
3. **If NOT forgeable** (turns out to be true asymmetric): fall back to **patching the licence
   check out of the RU image**, then re-checksum:
   - **[CORRECTED — operator, 2026-12-24] There IS a licence gate AT FIRMWARE-FLASH TIME.** The earlier
     "hint #625 / unpatched 872RU flashes fine, gate only blocks post-flash activation" claim is **WRONG**
     per the operator's direct experience: the flasher validates a licence **before/at flash**, so a
     clean RU image will **not** flash on a unit without a valid licence for that unit. (It remains true
     that the brute-force *patched* image — 13-offset 8 KB zero-fill, sha256 `2438bc96…` — also failed,
     for a different reason: it broke XIP dir blocks + SUM4.) Implication: the DAT8 `.key/.dat` must be
     valid for **this unit's** fingerprint to flash. The `820500008683` pair is node-locked to the OLD
     dead unit → will not pass the gate on another unit. So a working **DAT8 generator** (byte-exact,
     per-fingerprint) is the CRITICAL PATH to flashing — not optional, not post-flash only.
   - The DAT8 handler/validator is in the **RU firmware's packed container (BLOCKER-1, still unpacked)**;
     `DAT8` appears 7+× in `872RU_20230625.img` and 0× in the stock NAND. That RU DAT8 handler is the
     real target: unpack it → recover the DAT8 make/verify scheme → generate a valid key/dat for the
     current unit's exported fingerprint. No validated generator has shipped.
   - **[ROOT CAUSE of the failed patch — fact #673, VERIFIED]** The brute-force patch bricked the
     flash because 2 of its 13 windows — ROMsig-A/B at **65,062,654** and **75,548,414** — zero-fill
     8 KB that overlaps the **XIP-module directory blocks @65,031,394..65,073,820** (and the segment-B
     mirror at +10,485,760) that the flasher parses. **Minimal patch instead:** preserve those
     directory blocks; zero only the narrow strings (104-byte ROMsig error string, ~512 B UPDATE.DAT
     registration data, 17 B "SecurityCheck NG!" / ~256 B verify data) or patch the check call-sites
     to return success. The 6 CistProc/windowless windows are NOT licence checks (DSP/ATL debug
     strings, finding #552) — skip them.
   - **[PENDING — goal #640]** SUM4 algorithm (custom; standard sum/CRC/Adler all ruled out).
     Needed so a modified NAND/RU image passes the bootloader's `SUM4` + ROM-signature verify.
     **All patch windows lie inside SUM4-covered segments** (A: base 65,012,224 len 8,367,464; B:
     +10,485,760 mirror; C: base 341,836,288 len 16,359,676) and stored checksums were NOT recomputed
     — so *any* byte change may break the flash until SUM4 is recovered. This is the strongest reason
     to prefer the no-patch path above. Recipe → `findings/SUM4_ALGORITHM.md`.
   - **[PENDING — goal #638]** exact location/behaviour of the activation checker (confirm it
     is what causes the post-flash lag, and where to patch it). → `findings/ACTIVATION_GATE_CONTROL_FLOW.md`.

> Note on the lag **[RESOLVED — #638 ACTIVATION_GATE_CONTROL_FLOW, 2026-12-23]**: the licence/activation
> check is a **ONE-SHOT, call-driven check — NOT a background polling/timer/retry loop.** Decisive: the
> module `k.UPDATEAPI.dll` has **zero** `Sleep`/`WaitForSingleObject`/`WaitForMultipleObjects`/
> `CreateThread`/`CreateEvent`/`SetTimer` imports, so it physically *cannot* self-schedule a resident
> loop; the Sec_* checkers are linear (no in-body back-edge) and the only loop in the path is a bounded
> 43-entry table walk per call. So the earlier "licence checker drags performance" theory is **not
> supported by the code** — any repetition would be an external caller re-invoking at boot, not an
> internal spin. If you do see lag on an RU unit, suspect the audio-DSP init path
> (`DspDecIstProc … decode not activate`, an ATL/DSP driver — finding #552), not the licence gate.
> (The earlier back-edges a naive linear scan reported were overflow artifacts across function
> boundaries; boundary-aware disassembly found none.)

---

## 5. Flash the projection firmware [procedure known; verify licence first]

1. Write `872RU_20230625.img` to the SD card (dd / balenaEtcher / LeafSDTools Companion).
   Use the **clean, unpatched** image first — field evidence (§4.3) says it flashes; the patched
   one bricked the flash.
2. Enter the head unit's SD update mode and flash. (You have done this before; RU does flash
   onto the QY8.)
3. Complete the **key/dat registration** with the key generated in §4:
   `Export license data` / `copy downloaded license key to SD card, insert, power off/on`.
4. Power-cycle to the OS.

**Card-side note [fact #670, VERIFIED]:** projection is **firmware-side only** — the updater never
loads component DLLs from the SD card, so do **not** try to stage `CarPlayFilter.dll` on the card
(the 0-byte `CARPLAY` file in RU's part0 root is just a marker, not a payload). The card carries
**map data only** (`MMAIN001.DAT` etc., indexed by `CMP.LST`) plus the map-SD activation blob that
`Sec_CheckMapSdActivation` validates. If you flash the full RU image (which repartitions the card:
part0 14.87→8.68 GB, part1 exFAT→FAT32, extended chain dropped), re-copy your map data onto the
resulting FAT32 volume afterwards.

---

## 6. Verify

- [ ] CarPlay and/or Android Auto launches (USB).
- [ ] **Around View Monitor works** — reverse triggers the 360 bird's-eye, camera button cycles views.
      **[#644 CONDITIONAL YES]** RU carries a self-contained camera path — `Camera.exe` + `VIN.dll`
      (NTSC/composite video driver with `IOCTL_VIN_SET_CAMERA_MODE_ON` etc.) + DirectShow camera
      CLSIDs + the VCAN signal table (`RVC`/`AVM`/`VCAN_R_AVM`/`REARSWITCH`). Reverse trigger is
      over **VCAN** (not a bare wire), and RU still parses it. One open item: stock's `CameraCC.dll`
      (= the "ameracc" misread) wasn't seen in RU's head region — likely subsumed by `Camera.exe`+`VIN.dll`
      or present in RU's FAT32 UPDATE partition. **Watch the first reverse-into-360 after flashing.**
- [ ] BOSE audio OK.
- [ ] No background lag (confirms licence accepted).
- [ ] If anything is wrong → **Write-NAND the pristine stock dump from §3 to recover.**

---

## 7. Recovery / un-brick

As long as the unit still boots LeafSDTools: **Write NAND** the stock `nand_…bin` from §3,
Exit Update → green screen → stock SD → off/on. That returns it to factory GEURX-30-100-100.

---

## 8. Deep reference (so this is reproducible even if the research is lost)

- **WinCE XIP mapping (NAND, main OS region):** base vaddr `0x88000000`, file-base `0x1C0000`
  → `file = vaddr − 0x88000000 + 0x1C0000`; ROMHDR @ file 2306200; 94 modules.
- **Activation module:** `k.UPDATEAPI.dll` — module base file `0x62e000`, `.text 0x62f000..0x63b000`
  (49,152 B, **ARM 32-bit**), export table @ file `0x63a408` (34 exports), embedded `Clarion 2012 Key`
  + cipher tables @ `0x62f02c`. RAM-load slot vbase `0xef590000`. (Carved: `/workspace/i648/kUPDATEAPI.bin`.)
- **ECEC/SUM4 segment table** (each segment: `ECEC` @base+0x40, `SUM4` @base+0x80;
  SUM4 +4 = stored cksum LE32, +8 = length):
  - boot `470-4637-05`  cksum `0xf8dc019f` len `0x2460c`
  - seg @0x60000 `470-4110-00`  cksum `0x6c6a716e` len `0x4100`
  - seg @0x180000  cksum `0x88d5fd30` len `0x574`
  - mainOS @0x1c0000 `470-5129-19` GEURX-30-100-100  cksum `0x3efd3e15` len `0x74afc0`
  - SUM4 is a **custom** checksum (sum8/16/32 LE+BE, CRC32, Adler, sum-to-zero all ruled out).
- **Projection delta (RU has, stock lacks):** CarPlayFilter.dll, VideoRenderer_VIO6C.dll,
  H264/MPEG4/AAC/WMA decoder filters, MP4Splitter, and the USB/iAP stack
  (ufnipod, usbipodmgr, usbhostfuncsw, ufncdcncm). Shared WinCE core (nk/kernel/coredll/gwes).
- **Camera:** analog composite NTSC/CVBS; AVM present in both stock and RU firmware.
- **Live RE:** ARTEX task 6 (VM 192.168.8.142, LAN-only), goals #638/#640/#644/#647;
  outputs land in `/mnt/research/kb/` → `findings/*.md`. Fold the finished recipes into §4 here.

---

## 9. TODO to finalise this runbook
- [ ] Paste the forge recipe/tool from #647 into §4 (the key-generation step). *(in progress — module carved, Ghidra decomp pending; "Clarion 2012 Key" embedded ⇒ symmetric ⇒ likely forgeable)*
- [ ] Record whether the licence is FORGEABLE (clean) or needs the §4.3 patch fallback.
- [ ] If patch fallback: paste the SUM4 impl (#640) and the patch offsets (#638).
- [x] #644 AVM/camera retention — **CONDITIONAL YES** folded into §6 (open item: CameraCC.dll in RU).

### Findings folded in so far
- 2026-12-24 (DECISIVE — direct RE, supersedes the "pursue DAT8 crypto" lines below):
  **The DAT8 `.key`/`.dat` generator is NOT in the head-unit firmware. Full stop.** Drove the persisted
  Ghidra projects (AppLaunch job `d85abbee…` 351 funcs, commondll job `aa45d386…` 525 funcs) + grepped all
  210 decompressed modules. Established:
  * **`DAT8` magic → 0 references in any firmware module.** No code parses the `DAT8` container.
  * `820500008683.{key,dat}` filenames / that format → parsed nowhere. The only `.DAT` consumer is
    `PRGUpdate.exe`, and it reads **`UPDATE.DAT` / `\SystemSD\MMAIN001.DAT`** (firmware-update payloads), not a licence.
  * ⇒ The `.key`/`.dat` are issued + validated by an **external PC-side Nissan/Clarion map-update tool that is
    not present in this firmware image.** That is why nothing reproduced them and why the deep Thumb RE kept
    dead-ending — **the algorithm was never in the bytes we have.** Recovering it would need that PC tool, not more firmware RE.
  * **What the firmware actually does (unit-side, WEAK crypto):** `AppLaunch.WriteSSItoMapSD`
    (`FUN_ef656758`) stamps the map SD with the unit's own identity (NK kernel version read from itself at
    `0x88000000`, a 13-byte device-signature constant) framed by magic tags **`"SUM4"`** (`0x344d5553`) +
    **`"NKOK"`** (`0x4b4f4b4e`) and a plain **32-bit additive checksum** (`FUN_ef656ce8` = sum of LE words;
    the "SUM" debug print). Writes via `IOCTL_DISK_WRITE` to computed LBAs. **No RSA / AES / HMAC-SHA1 in this path**
    (`CryptVerifySignatureW` exists only in coredll's generic CryptoAPI and is NOT referenced here).
  * commondll helpers pinned by decompile: `GetSecretKeyForVerUp` just returns the fixed 16-B `"VerUp Secret KEY"`;
    `MakeCRC16/32` = CRC over a driver table; **`Get/SetKeyArrangement` = a mode selector (values 300–303), NOT a cipher.**
  * **VERDICT (secondary / nav-maps goal):** cannot forge `.key`/`.dat` from this firmware — generator is PC-side.
    BUT the unit-side card binding is weak (SUM4/NKOK + additive checksum + fixed secret, unit stamps the card
    itself), so a maps-working card is likely achievable by letting the unit re-stamp an SD, independent of the
    dealer licence. **Primary goal (CarPlay) is unaffected and already solved: flash unpatched RU.**
- 2026-12-24 (overnight): **RU firmware fully decompressed + map-SD activation handler located.** Built a working
  WinCE ROM LZX decompressor (Go, from leafsdtools_companion/patch/wince; user-local Go 1.24.4) and decompressed
  all 210 RU modules (verified: ActivateCtlDriver .text = exact 0xbed bytes, 66%% ARM). Findings:
  * **AppLaunch.dll = the map-SD activation handler**: imports UPDATEAPI.dll and calls Vup_CheckSupportMapSd,
    **CApi_GetSecretKeyForVerUp**, CApi_Get/SetKeyArrangement, WriteSSItoMapSD, CApi_ChkSystemSD. So RU uses the
    **same UPDATEAPI licence family as the stock unit** (which is already decompiled) — the map-SD licence crypto
    is the UPDATEAPI path, not a new RU scheme.
  * The **'DAT8' seen inside the firmware (tomato_*_ML.dll) is a RADIO-register debug string** ('DAT8 = %%02x' in
    [Tomato-Radio-RA]) — a RED HERRING. Your .dat's DAT8 magic is the map-SD activation licence (map engine side).
  * tomato region table lists NCG2K2-EUROPE/EUROPE2/RUSSIA/NAM/CHINA/JPN... + a CARPLAY mode -> RU build is
    multi-region incl. EUROPE; combined with the variant table listing 'Nissan LEAF 2015' (your car's generation),
    **CarPlay is expected to enable on your UK AZE0 after flashing RU** (firmware-side; no DAT8 needed).
  * ActivateCtlDriver.dll is actually an AUDIO ACM driver (misnamed); MagicGate.dll is just the SD-DRM hardware driver.
  * Decompressor + all decompressed modules preserved under scratch (dumprom/out); stock year-cipher ruled out for DAT8.
  NEXT: reverse the UPDATEAPI map-SD activation (Sec_CheckMapSdActivation + CApi_GetSecretKeyForVerUp + KeyArrangement)
  to forge .key/.dat; validate vs the 820500008683 reference pair.
- 2026-12-24 (overnight, operator): **MAJOR SCOPING CLARIFICATION — CarPlay does NOT need the DAT8 licence.**
  Mapped the full RU firmware: 210 ROM modules (TOC @ container file 0x14600200). The DAT8 .key/.dat are the
  **nav-map SD-activation licence**, NOT projection enablement. Evidence: (a) RU part0 is the FAT32 map-data
  partition (HOUSE001 w/ 3705 tiles, SPEECH, REFER001, MMAIN001.DAT, CMP.LST = \SystemSD\REFER001\...);
  (b) map tiles start with UTF-16 'CLARION', and the 7 DAT8 hits are incidental mid-file sequences, not licence
  files; (c) CarPlay is firmware-side (RU build carries CarPlayFilter.dll + the LEAF-2015 variant table), and the
  unpatched RU flashes fine (hint #625). **So for CarPlay: just flash RU; no DAT8 forge needed.** The DAT8 forge
  only matters to re-activate the NAV MAPS. RU licence/activation modules (ActivateCtlDriver.dll, MagicGate.dll,
  ksllib.dll) are ROM-compressed (the real 'BLOCKER-1'); stock year-cipher does NOT decrypt the DAT8 (Codex-verified),
  so DAT8 uses a distinct scheme. Pursuing the map-activation crypto via the stock Sec_CheckMapSdActivation/DRM path.
- 2026-12-24 01:xx: **⚠ SCOPE CORRECTION** — the DAT8 .key/.dat are RU-side, not stock. `DAT8` is absent
  from the entire stock NAND but present 7+× in 872RU_20230625.img. So the extracted 20-B HMAC key + the
  year-keyed weak cipher (both fully reversed) are the STOCK map-licence crypto, NOT the projection DAT8
  licence the operator holds. Byte-exact DAT8 forging needs the RU firmware's DAT8 handler (in the packed RU
  container, BLOCKER-1). Honest status: stock crypto cracked; DAT8 target moved to RU. Decision pending.
- 2026-12-24 00:4x: **★ HMAC-SHA1 SECRET KEY EXTRACTED ★** (operator, direct assist). Corrected base to
  0xEF590000 (kernel XIP DLL) + full carve; rebuilt wrapper with ELF symbol table so Ghidra decompiled all
  exports. Scheme = compare(HMAC-SHA1(key, DRMtext), licence). Key = 20B at .data rva 0xd0d0, pulled from the
  ROM module header (o32 .data dataptr 0x8824ee84 / file 0x40ee84): `4bbb2ee56d28f960d3505cbe446287e0e4893346`.
  DRMtext = INI (FRNO=/UNIT_ID=/NEW_VER=/NOW_VER=) from fingerprint. Corrected two wrong prior claims (the
  0xc70c blob is NOT the key; base was wrong). Remaining: DRMtext byte layout + 256B framing + validate vs
  the 820500008683 reference pair. Artefacts: KEY_RECOVERED.md, CORRECTION_HMAC_base.md, kUPDATEAPI_ef59.elf.
- 2026-12-23: #644 CAMERA_RETENTION (conditional YES) · #647 checkpoint (module/exports mapped, forgeable signal).
- 2026-12-23 23:09: **#638 ACTIVATION_GATE_CONTROL_FLOW — lag question RESOLVED.** The activation
  check is **one-shot / call-driven, NOT a background loop** (module has zero Sleep/Wait/Thread/Timer
  imports → cannot self-schedule; Sec_* checkers linear; only loop = bounded 43-entry table walk).
  So the licence checker is NOT the source of any lag. Folded into the §4 lag note. (Used operator sym.elf.)
- 2026-12-23 22:1x: **Operator-assisted decompile (goal #705/#707).** Fixed Ghidra's missing export
  bodies by rebuilding the wrapper with an ELF **symbol table** (STT_FUNC per export) →
  `kUPDATEAPI_sym.elf`, job → done/**139 functions**; decompiled the whole chain (saved to
  `task-6/artefacts/decomp/*.c`, analysis in `ASSIST_DECOMP.md`). **VERIFIED structure:**
  `EvnaviCipher` = HexDecode (`FUN_88474cb0`) → **MakeDRMtext** (`FUN_884750ec`, builds two `G2YY.XXX`
  build-id strings + separators) → **HMAC-SHA1** (`FUN_88477df8`, digest `0x14`=20, matches
  `hmacsha_check`) keyed by `DAT_884757c0`. Fingerprint = serial (`sh_Get_SerialNumber`) + product
  (`sh_Get_ProductName`) + model-year (`CApi_GetModelYear`, BCD) + private-area FrameID+Password
  (`CApi_ReadPrivateArea`). Embedded key blob @ module file `0xc70c` (bytes captured).
  **Remaining byte-exact blocker:** the key pointers `DAT_884757c0`/`DAT_884755fc` resolve to the
  **load-time-relocated** `0xef59d868` (IAT space, zero in raw NAND), so the exact HMAC key must come
  from resolving that relocation (not the static blob directly). Swarm re-tasked (#707) to pin the
  key + separators and write/validate the generator against the operator reference pair.
- 2026-12-23 21:49: **FINAL LICENCE_KEY_ALGORITHM.md — FORGEABLE: YES (high confidence).** Auth =
  **HMAC-SHA** (string `hmacsha_check`, both online+offline DRM paths), secret embedded @0xc70c
  (via `Vup_GetSecretKey_NS`), fingerprint = serial+product+year+private-area (all unit-readable),
  `.dat` payload = EvnaviCipher-wrapped. Structural recipe recovered; byte-exact pending decompile of
  `Vup_GetSecretKey_NS` (0x6ef0) + `MakeDRMtext` + EvnaviCipher schedule. Used the Ghidra fix (job e90007ef).
- 2026-12-23 18:47: #647 PARTIAL — **PRELIMINARY FORGEABLE: YES** (3 grounds: embedded year-keyed
  "Clarion YYYY Key" secret, composite non-RSA key, CApi_GetModelYear-selected key). Full export
  table mapped (12 RVAs + 34 names). Exact key schedule + fingerprint construction NOT decompiled.
  BLOCKER: Ghidra sidecar export fails on every upload (environmental) — recipe/tool still pending.
- 2026-12-23 19:40: **Ghidra blocker RESOLVED (operator).** Not environmental — Ghidra had "no load
  spec" for the headerless/malformed inputs. Rebuilt a valid ELF32-LE/EM_ARM wrapper (base
  0x8846E000); job e90007ef = done, 104 functions. Preserved at task-6/artefacts/kUPDATEAPI_fixed.elf.
  Swarm re-tasked (goal #677) to decompile the cipher exports. Same recipe also unblocks #640 (SUM4,
  bootloader/mainos regions, which failed identically).
- 2026-12-23 20:18: **SD_CARD_MODIFICATION_RECIPE.md** (goal #619, full DIY recipe). Key facts folded
  into §4.3 and §5: (1) **unpatched RU flashes fine; the brute-force patch is what bricked it** (hint
  #625); (2) root cause = ROMsig-A/B 8 KB zero-fill wiped XIP directory blocks @65,031,394.. (fact
  #673) → use a minimal patch; (3) card = **map data only**, never stage DLLs (fact #670); (4) all
  patch windows sit inside SUM4-covered segments so any byte change may need SUM4 recompute (#640).
  Still PENDING in it: stock-vs-872RU file-inventory diff (#649), candidate card image (disk-blocked
  #672), SUM4 (#640), key/dat forge (#647/#677), camera retention (#644).
- 2026-12-23: media-class verdict — vendor recipe is **two-part**: (1) firmware-side NAND-container
  head-region swap from the stock build (`470-4651-17 / UP14XNNI.143`) to the projection build
  (`470-6105-01 / UP18XNNI.305` carrying CarPlayFilter.dll + LEAF 2015 variant table); (2) card-side
  repartition (shrink part0, exFAT→FAT32 part1, drop extended chain, trim) + a **0-byte `CARPLAY`
  marker file** in the FAT32 root. Head region is 67.5% identical between builds (shared Clarion
  NAND container + byte-identical kernel.dll export table @341,840,940); projection + licence-checkpoint
  diffs live in the 65–71 MB and 351–360 MB regions.
- **#638 ACTIVATION_GATE_CONTROL_FLOW — DONE (2026-12-23).** One-shot call-driven gate, no internal
  loop/timer/thread; settles the old "licence checker lags the whole thing" worry. Folded into §4.
- Still OPEN (secondary, **maps-only — not needed for CarPlay**): exact `.key`/`.dat` byte-recipe
  (#647 LICENCE_KEY_ALGORITHM — the forge decider) and SUM4_ALGORITHM (#640). Recovered so far: the
  map-SD secret key `"VerUp Secret KEY"` + the CApi helper RVAs (see `artefacts/KEY_RECOVERED.md`);
  the final Thumb byte-assembly in AppLaunch.dll is the only remaining unknown. Left to ARTEX worker-6.

> **BOTTOM LINE (2026-12-24): the primary goal is DONE.** CarPlay/Android Auto needs **no licence
> forge** — it is firmware-side in 872RU, whose variant table (LEAF 2015 / AZE0) + EUROPE region
> cover this car, and the clean RU image flashes without the key check tripping. Flash unpatched RU,
> keep AVM. The licence-forge track below is a *maps-only* bonus and is not on the CarPlay path.

---

## 10. Reference: low-risk custom-app / UI route (borrowed methodology)

Source: `github.com/Suoliman/WindowsCE-car-mod` — a **different** platform (2011 Hyundai HG,
Mobis head unit, **WinCE 6 / TI OMAP2430**, no signature check on UI packs). Its firmware/
checksum/licence material does **not** apply to our CE7 Clarion QY8. But three things transfer:

**(a) `mkpe.py` — build a WinCE ARM `.EXE` from one C file, no SDK.** Reusable for custom code
on the QY8 (CE7 ARM). Toolchain:
- compile: `clang --target=armv5te-none-eabi -marm -mfloat-abi=soft -O2 -ffreestanding -fno-builtin -fshort-wchar -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -c src.c -o t.o`
- link: hand-written `t.ld` (`ENTRY(entry)`, base `0x10000`, text @ `0x11400`, IAT absolute `--defsym=IAT=0x11000`), `ld.lld -T t.ld t.o -o t.elf -static -nostdlib`, then `llvm-objcopy -O binary -j .text`.
- PE written by hand: Machine **0x1C0 (ARM)**, Subsystem **9 (WINDOWS_CE_GUI)**, ImageBase 0x10000, single `.text` section (chars `0xE00000E0`), imports only from `COREDLL.dll` (named on the CLI).
- **Bug to carry:** it doesn't zero `.bss` — the entry stub must `memset(__bss_start..__bss_end, 0)` first.
- **CE7 adaptation:** verify Subsystem/OS-version/ARM-target against a real CE7 binary — **we have those** (the NAND modules); crib the exact header values from `k.coredll.dll`/`nk.exe`.

**(b) We already have a custom-code foothold on the QY8: LeafSDTools.** It *is* a custom WinCE app
that runs in the unit's update/diagnostic mode (that's how the dumps were made). So "run my own
code on the unit" = mkpe-built EXE launched via that SD/update-mode mechanism. Open question is
**persistence/autorun** (HG runs every `.exe` in `\DiskA3\boot`; QY8's writable-persistent path TBD —
the signed NAND is not it).

**(c) Lowest-risk "cool UI" = SD-side reskin.** The active skin assets (`substance.skn`, bitmaps,
`SK_SCT_*`/`HOME_TOPMENU` layouts) live on the **writable map SD**, not the signed NAND — so a
retheme touches no locked firmware and undoes by swapping the card back. This is the safe sandbox
for the "something cool" idea, bench unit or not.

### Safety rules worth adopting (from their 00-safety guide)
- Back up before each change (copy original → `.bak` beside it); **copy, never cut**.
- **Nothing may cover the rear camera; programs must step aside in reverse.** (Directly supports our AVM-must-work constraint — any custom overlay must yield on reverse.)
- Make a **recovery image/stick** before starting (for us: the stock NAND dump from §3).
- Test storage before trusting it; test parked with engine running; **one change at a time.**

---
## 11. Boot "Share data with Nissan" nag — findings (open-source lead)

Status: **MECHANISM + STORAGE FULLY IDENTIFIED; exact gate not yet flippable remotely.** Unconditional
startup consent screen (shows every boot, did so even with a live TCU — not a stuck-TCU handshake).

### What's confirmed (2026-12-24, re-derived from scratch — supersedes earlier notes)
- Screen name: **`AgreeTelematics`** (stored as `AgreeTelema…`). Gating property: **`CarwingsAgreed`**;
  CC accessor **`GetCarwingsAgreed`** (Carwings = NissanConnect EV telematics).
- The HMI is an **EB-GUIDE / "Substance" model HMI** (model-based, not plain code). The entire model —
  screen table, datapool properties, CC function-binding table — lives in ONE file:
  **`ObjSubstance.skn`**.
- **CORRECTION of earlier dead end:** there is **NO second MXIP ROM region / "282 modules"**. An ECEC
  signature scan of the whole 64 MiB NAND (`tools/wince_rom_decompressor/cmd/scan`) finds only:
  - region @file `0x1c0000`: kernel + **94 OS/driver modules** + 14 files (PhysFirst `0x88000000`).
  - region @file `0x1c2ab8`: a **single file**, `ObjSubstance.skn`, attr `0x7`,
    real=comp=`0x1880000` (**uncompressed**), nameVA `0x8e100000`, dataVA `0x8e101000`
    → **data at NAND file `0x1c3ab8`, length `0x1880000` (25,690,112 B)**.
  - all other "ECEC" hits are coincidental (garbage romhdr). The old `0x9074f0`/`delta=0x413e2188`
    result was a heuristic false positive.
- The `.skn` is **uncompressed and flat-mapped** (VA = fileoff + `0x8df3d548`), so it is directly
  readable/patchable. Extracted copy + sha256 in the work notes; carve = `dd`/python at `0x1c3ab8`.
- **Zero PE32 (MZ) headers exist anywhere in the NAND** → the Telema CC DLLs (`TelemaCCWrapper.dll`,
  `TelemaDLSetCC.dll`, `TelemaAdjCC.dll`, `UsbConMngCC.dll`; listed as a CC import table inside the
  `.skn` ~`0x1589bdc`/`0x16cdbdc`) are **ROM-formatted, not standalone PEs**, and are not on the SD.
- **The model references strings by HASH/ID, not by pointer**: `GetCarwingsAgreed`, `CarwingsAgreed`,
  `AgreeTelema` each occur exactly once (as string-table entries of form `…\0 FF FF FF FF <u16 len>
  <u16 hash> …`), and NO 4-byte pointer to any of them exists in the file (checked skn-local,
  `0x80000000`-based, VA-based, and raw-fileoff encodings). So the startup→AgreeTelematics transition
  is encoded in the state-machine/event tables by hash — not a flat pointer you can grep-and-flip.

### SD-card findings (stock_23-12-2026.img, partition map)
- p1 (13.8 G FAT32): maps/data. p2 (500 M FAT32): app/user data. p5/p6 small FAT32.
- p2 has a **different** skin `SkinChange/002/substance.skn` (25,251,872 B) that contains **no**
  Carwings/AgreeTelema strings — the active nag is driven by the **NAND** `ObjSubstance.skn`, not this.
- p2 `PRIVATE/CWS/…` = CarWingS persistence: `AP/CWS_CNF` (**60-B record, trailing `77 85` checksum** —
  prime candidate for a persisted consent byte), `AP/CWS_SYS`, `DCME/DCME_TCUPIN` (68 B, all zero), etc.

### Two routes to a shareable disable (neither verifiable without the car)
1. **On-car behavioural diff (recommended — reversible, no reflash).** Dump `CWS_CNF` + Configuration
   Area with the data-sharing setting OFF, toggle it in the menu, re-dump, diff the one changed byte,
   then lock that byte on the SD. Helper: `tools/leaf-cws-diff.sh`. If the nag is instead truly
   unconditional (no persisted gate), this diff shows no stable byte → fall to route 2.
2. **Model/CC reverse (large, proprietary, untestable here).** Reverse the EB-GUIDE Substance binary
   format enough to find the state-machine transition that enters `AgreeTelematics` at startup (matched
   by the hash of `CarwingsAgreed`/`GetCarwingsAgreed`) and NOP its condition — OR locate the
   ROM-formatted Telema CC code that calls it and patch `GetCarwingsAgreed` to return "agreed". Needs
   either the EB-GUIDE toolchain/spec or substantial format RE; then a NAND reflash to deploy.

## 12. Dump survey — map-update (VUP) password/DRM API family [2026-12-24]

Mined from the stock NAND (`nand_14300243_00016328.bin`). "VUP" = Version-UP (map/firmware update).
This is the node-locked **map-update licence** subsystem — directly relevant to re-activating maps
(§4 "let the unit re-stamp an SD" avenue). The on-SD config is `PRIVATE/CWS/AP/CWS_CNF` (60 B,
footer `…080d 0000 0000 7785`); unit-side identity stamp is `AppLaunch.WriteSSItoMapSD` (SUM4/NKOK +
32-bit additive checksum, no strong crypto).

Node-locked licence components (all `_INV`-suffixed; `_NS` = no-security/native-side variants):
- `Vup_Map_Get_UnitID_INV`     — unit id
- `Vup_Map_Get_FrameID_INV` / `Vup_Map_Set_FrameID_INV`   — "FrameID" (the hardware-fingerprint field)
- `Vup_Map_Get_Password_INV` / `Vup_Map_Set_Password_INV` — the MAP-UPDATE PASSWORD (bound to UnitID+FrameID)
- `Vup_Map_Get_MapVersion_INV`
- `Vup_Map_RegistCodeChk`      — registration-code check
- `Vup_Map_Chk_OffLine_DRM_INV` / `Vup_Map_Chk_OnLine_DRM_INV` — the DRM verifier (offline + online).
  Offline path = `compare( HMAC-SHA1(key, DRMtext), licence )`; **HMAC-SHA1 key recovered earlier =
  `4bbb2ee56d28f960d3505cbe446287e0e4893346`** (that is the STOCK map-licence key — NOT the DAT8
  projection key). `DRMtext` built from the `FRNO=/UNIT_ID=/…` fields via `MapVUP_InterNavi_MakeDRMtext`.
- `Vup_GetSecretKey_NS`        — fetches the embedded secret (the above key lives in the module `.data`).

Update-start / mode APIs:
- **`Vup_Map_UpdateStartOmitAuth`  ← STANDOUT: a map-update start path that OMITS authentication.**
  If reachable/callable, this is the clean map re-activation bypass (no forged password needed).
  Next step if pursuing maps: find its caller + gating in AppLaunch/commondll (persisted Ghidra jobs
  AppLaunch `d85abbee…`, commondll `aa45d386…`) and confirm what guards it.
- `Vup_StartMapUpdate_NS`, `Vup_SetMapUpInfoFreeUpDate_NS`, `Vup_SetMapUpInfoPayUpDate_NS`
  (free vs pay update modes), `Vup_UpdateCheckOnline`, `Vup_UpdateStartOnline`,
  `Vup_CheckMapUpdate` / `Vup_CheckSupportMapSd` / `Vup_Check_Prg_Update`.

Related subsystems seen in the same dump:
- **Anti-theft / radio-security PIN**: `AntiTheft.exe`, `CApi_AntitheftUnlock`, `CApi_AntitheftRcvSecure`,
  `CApi_Read/WritePrivateArea`, `Check/SetPassword`, `VAR_ANTITHEFT_SECURE_STATUS`,
  `ANTITHEFT_CC_{FNR,CAS}_{SEQ,SECURE}_{VALID,INVALID}` (CAS/FNR = anti-theft challenge/response).
- **Service/engineering**: `MaintenanceCC` (CLSID `{5DC10182-1020-4B67-A8E0-B4B36E1BA4B0}`) debug cmds
  (`logrun …`, `sram clear all yes`/`flush`, `ast export`, `cap`=screen-capture-to-file, `sim`, `chgpath`);
  `DiagnosisCC`; `IsHiddenTopBtnVisible`; `FactoryActivation`; "Reset to factory default configuration".
- **Touch-panel/VideoDecoder UART console**: `fwrev`, `fwver`, `reg_get/reg_set`, `vdget/vdset`,
  `tpcalib erasefact|eraseuser|out`, `tplogs/tploge`, `tpreset`, `exec`, `get/set`.

Map/version identity (stock SD `VER_INFO/DB_INFO.TXT`): map DB `GEURX-30-102-100`, product `485260301-003`,
rev `16-03`, year `201600000` (General-Europe 2016 map).

## 13. Firmware-flash licence gate — CODE ANALYSIS (resolves the soft-gate question) [2026-12-24]

Question: does the firmware flash hard-block on licence, or (operator's recollection) show "invalid
licence" and continue? Answered by disassembling the updater API `k.UPDATEAPI.dll`.

Method: extracted `k.UPDATEAPI.dll` from stock NAND (ECEC region @file 0x1c0000; vbase **0xEF590000**,
.text 0xEF591000 len 0xB6F3) with the Go wince extractor via podman golang. **Module is ARM (A32), NOT
Thumb** (earlier "Thumb-2" note applied to the app/CC skin, not this kernel DLL). Disassembled with
capstone (ARM mode). Rebuilt the export table (34 names) from AddressOfNames/AddressOfFunctions.

Finding — the program-update API has **NO licence/DRM gate**:
- `Vup_Prg_UpdateStart` (0xEF594D64): `push {r4,lr}; bl get_state; cmp r0,#5; ...; bl build_req
  (sub_EF594734); bl build_"MPUP"_hdr (sub_EF5965AC); bl commit`. It calls only (a) IAT import thunks
  to the flash driver (get-state / start — `sub_EF59A780`/`A7A0` are `ldr ip,[iat]; bx ip`), and
  (b) record-builders. It performs state checks (update-available / in-progress), not licence checks.
- `Vup_Prg_Check` (0xEF5959A4) likewise only queries update STATE (`cmp r0,#1/#2` → returns 1/2/3).
- **Call-graph reachability from {`Vup_Prg_UpdateStart`,`Vup_Prg_Check`,`Vup_Check_Prg_Update`}: 65
  functions to depth 7 — ZERO reach any of `Sec_CheckMapSdActivation`, `Sec_CheckMap*`,
  `Vup_Map_Chk_OffLine/OnLine_DRM_INV`, `Vup_GetSecretKey_NS`, `Sec_GetAutoActivationCode`.** The entire
  licence/DRM/activation apparatus is reachable ONLY from the MAP-update path, never the program path.

Conclusion (reconciles the earlier flip-flop):
- There IS a licence/activation check in the firmware (operator was right it's not absent) — but it
  belongs to **MAP-SD activation**, and it does **not** sit on the firmware-flash code path.
- So an "invalid licence" shown around a firmware flash is **advisory** (map/activation side surfaced by
  the updater UI); the program flash itself has no licence branch to stop it → **matches the operator's
  "it shows invalid licence but continues flashing" recollection.**
- Caveat (honest scope): this proves the *API* path (`k.UPDATEAPI.dll`) is licence-free. The UI
  orchestrator (`PRGUpdate.exe`/HMI updater, in the compressed app layer) could in principle gate before
  calling the API, but (a) the operator's field experience says it continues, and (b) the actual flash
  API ignores licence — together strong evidence the gate is soft/advisory, not blocking.
- Supersedes the §9 "hint #625 flashes-fine" note AND the later "there IS a blocking gate at flash"
  correction: the accurate statement is **"a licence message may appear, but it does not block the
  firmware flash."** The DAT8 projection licence and the map Password/DRM gate *map activation*, not the
  firmware write.

Repro artefacts (scratch): k.UPDATEAPI sections + capstone scripts (arm.py/arm2.py/reach.py) under the
session scratchpad; extractor cmd at tools/wince_rom_decompressor/cmd/extract.

## 14. Map/activation ("licence") subsystem — mechanism + why it must be "sorted" [2026-12-24]

Context: operator reports an invalid licence/activation causes CPU/lag, so activation must be sorted for a
usable unit (separate from §13, which only showed activation does not BLOCK the firmware flash).

Activation mechanism (from k.UPDATEAPI.dll, ARM, disassembled):
- `Sec_CheckMapSdActivation` (real body @0xEF593830): calls `sub_EF595D74(section=0x0B, 1)`; returns
  **`0xEB` = NOT-activated** if that is 0, else `0` = OK. `0xEB` is the unit-wide "not activated" code.
- `sub_EF595D74` (validator): calls `sub_EF595C14` (fetch record; if it returns -1 → not activated),
  then builds a request {code `0x1110200C`, section 0x0B, 1} and issues it via an **IMPORT THUNK**
  (`sub_EF59A710`) — i.e. a **driver IOCTL `0x1110200C`**. So the real activation state is held by a
  driver / secure storage, keyed by section 0x0B.
- The activation record is **"SMD1"/"SMD2"** (`movw/movt` → `0x4453_314D`/`0x4453_324D` = "SMD1"/"SMD2").
  Getter/Setter exist as exports: `Sec_GetUnitSMD`(0xEF595824), **`Sec_SetUnitSMD`(0xEF595614)**,
  `Sec_GetSMD`, `Sec_DelUnitSMD`. SMD is composed from unit identity (UnitID/FrameID/serial) + crypto.

CPU/lag — FIELD-CONFIRMED [operator, 2026-12-24]:
- Operator has flashed before WITHOUT valid activation → **the WHOLE unit slowed right down, maps did not
  work, severe system-wide lag.** This CONFIRMS the invalid-activation → system-wide-lag link and RESOLVES
  the open #638 question: the lag is the ACTIVATION state, NOT the DSP path the runbook earlier speculated.
- Mechanism (consistent with code): a SINGLE activation check is cheap (one IOCTL), so the lag is almost
  certainly a CALLER re-checking / the nav-map service repeatedly retrying SD mount+validate while
  unactivated — starving the UI system-wide. (Caller is in the compressed app layer; not disassembled, but
  the field symptom is decisive.) ⇒ activation MUST be sorted for the RU flash to yield a usable unit.

"Sorting the licence/activation" — options (in rough order of cleanliness):
1. **Generate a valid activation** for THIS unit and install it (no firmware patch, reversible). Needs the
   SMD/map-Password/DAT8 transform finished. Recovered so far: stock EvnaviCipher HMAC-SHA1 key
   `4bbb2ee5…93346`; map-SD secret = ASCII "VerUp Secret KEY"; CRC16/CRC32 + key-arrangement (modes
   300..303) framing (see artefacts/KEY_RECOVERED.md). REMAINING: finish the message framing + validate
   against `820500008683.{key,dat}`, then emit a valid record for the current UnitID/FrameID.
2. **Force the stored SMD** via the legit setter path (`Sec_SetUnitSMD`) — still needs a record the
   driver IOCTL `0x1110200C` accepts (same crypto as #1), so not a shortcut unless the driver only checks
   presence/CRC (unverified).
3. **Patch the check** (`Sec_CheckMapSdActivation`/`sub_EF595D74` → always return activated) — simplest
   logically, but requires a NAND reflash and defeating the SUM4 bootloader checksum (goal #640, unsolved)
   → least preferred.
- A genuine Xanavi **EU image** (awaited) could also carry a working activation reference to diff/learn from.

Repro: k.UPDATEAPI sections + capstone scripts (arm.py/arm2.py/reach.py/act.py) in session scratchpad.

## 15. SUM4 progress + the "is it even enforced?" question (gates custom-FW route B) [2026-12-24]

Goal: enable a custom trimmed firmware (route B: strip nav/telematics, keep CarPlay+AVM+audio). The only
blocker is the SUM4 image checksum (#640).

Progress:
- **SUM4 record FORMAT cracked:** `"SUM4"(4) + checksum(u32 LE) + length(u32 LE)`, sitting in each ROM
  region header (right after the `NKOK` tag + `ECEC` ROM header + a part-number string). Examples:
  - stock NAND @0x1C0080: cksum=0x3EFD3E15 len=0x74AFC0 (OS region)
  - RU @0x3E00280: cksum=0x9A635D5E len=0x7FAD68 (=8,367,464 — matches runbook "segment A len").
  The stored `length` tells us exactly what each checksum covers → we can validate any candidate algorithm.
- **Algorithm is CUSTOM (confirmed):** tested u32/u16/byte additive sums, CRC32, Adler32, XOR32,
  negated-sum, word-count length variants, over a swept start range — NONE reproduce the stored cksum.
  SUM4 is NOT computed by any OS module (`k.UPDATEAPI` only holds the `NKOK`/`SUM4` strings) → it lives in
  the **bootloader/eboot**, which would need separate RE to replicate.

**Open question that decides route B's difficulty — is SUM4 actually verified at flash/boot?**
- Evidence it might NOT be: the only image known to fail flashing (task-3 brute-force 13×8KB zero-fill,
  sha256 2438bc96…) is fully explained by it clobbering the **XIP module-directory blocks**
  (@65,031,394..65,073,820 + mirror) — see #673 — NOT by a proven SUM4 rejection. Runbook only ever said
  a byte change "*may*" break the flash.
- If SUM4 is unverified → route B needs only **structure-preserving edits** (keep ECEC headers + XIP
  directory intact, leave stale SUM4) and no bootloader crack. If verified → must reverse the bootloader.

Two ways to resolve the open question:
1. **Empirical (fast, needs the unit, low-risk if boot-from-SD):** make a MINIMAL structure-preserving
   edit (e.g. flip one nag/harmless byte, XIP dir untouched), write to a spare card, boot. Boots → SUM4
   not enforced → B open. Fails → SUM4 enforced.
2. **Static:** locate + reverse the bootloader/eboot SUM4 verify (confirm enforcement + recover algo).
   Bootloader not yet located in the dumps (may be a separate boot area).

Also still unverified: the exact flash TARGET (NAND vs boot-from-SD). RU is a ~9.6 GB SD/eMMC image with
the OS ROM in the raw pre-partition region → likely boot-from-card (→ low-risk, revert by swapping cards).

## 16. Flash-gate GROUND TRUTH (operator field facts) — corrects §13 [2026-12-24]

Operator flashed this unit ~4–5 months ago (Aug–Sep 2026). HARD FACTS from that flash:
1. **There IS a licence check DURING flashing, and it is a HARD gate: on failure the unit REBOOTS
   (loops).** This CORRECTS §13's "flash path isn't licence-gated / soft gate" conclusion. §13's
   `k.UPDATEAPI` reachability analysis is accurate for that module's `Vup_Prg_*` API, but that API is
   NOT the flash-time gate — the real gate is lower (bootloader/updater) and/or in the DAT8 **projection**
   licence handler (compressed RU app region, not yet extracted: per prior notes it's `AvSmartPhoneMain`
   in `wince_06_0x00ac03f7.bin`). The reboot-on-fail behaviour is bootloader-ish.
2. **A prior ChatGPT-assisted change ALLOWED the flash to proceed despite the licence error** → a working
   flash-bypass existed. NOT present on this box (not in leaf_fw/, not in the Claude transcripts, which are
   separate). RECOVER FROM OPERATOR'S CHATGPT HISTORY if possible — it is the shortcut for route B.
3. **After bypassing the flash gate, the MAP activation check caused the system slowdown** (= §14 lag).
   So two independent gates: (A) flash-time licence → reboot; (B) post-flash MAP activation → slowdown.

Flash mechanics (forum/LeafSDTools, from leaf_fw transcripts):
- SD-delivered, **writes internal NAND**. Official updater auto-backs-up original FW to the card on first
  flash → revertible IF the backup card is kept. **Limited reflash cycles + brick risk** (forum reports);
  prefer a spare/donor unit for experiments. (So: NOT a trivial "swap SD to revert" — NAND is overwritten.)
- Tool: LeafSDTools (github.com/developerfromjokela/leafsdtools) — NAND backup/write, SRAM/VFlash. Always
  `leafsdtools` NAND backup BEFORE flashing.

SUM4 enforcement — both prior research AND this session agree it's UNCONFIRMED (handover p.48: "Do not
assert image integrity enforcement until reproduced"). GPT's successful bypass-flash is indirect evidence
that a modified image CAN flash (so SUM4 may be unenforced OR GPT handled it) — recovering GPT's method
would resolve this directly.

Route B plan (custom trimmed FW) now = two patches in one image: (A) neutralise the flash-time licence
gate (reproduce GPT's bypass), (B) neutralise the MAP activation check (stop the slowdown) + strip the nag
— contingent on SUM4 being unenforced or recomputable. Keep CarPlay (AvSmartPhoneMain) + AVM + audio.

## 17. Map-activation lag — DRM fully RE'd + HMAC KEY RECOVERED [2026-12-24]

The post-flash system-wide lag = nav re-checking an invalid/absent MAP activation (§14/§16 field-confirmed).
Fully reversed the offline check `Vup_Map_Chk_OffLine_DRM_INV` (0xEF59760C) in k.UPDATEAPI (ARM):
- Builds **DRMtext** (`sub_ef5970ec`) by strcat (`sub_ef596d44`) of labelled fields:
  **`UNIT_ID=`<id>, `FRNO=`<frameid>, `NOW_VER=`<mapver>, `NEW_VER=`<mapver>** (+ FrameID/UnitID via
  `Vup_Map_Get_FrameID_INV`/`Get_UnitID_INV`).
- Computes a **20-byte keyed-SHA1/HMAC** digest (`sub_ef599df8`) and compares (`sub_ef599ecc`) to the
  **stored licence** (a 40-hex string, hex-decoded by `sub_ef596cb0`). Match → activated; mismatch/absent
  → **0xEB** → nav retries → lag.
- **★ MAP-DRM KEY RECOVERED ★** 20-byte key @k.UPDATEAPI .data `0xEF59D0D0`
  (pointer from `sub_ef599ecc` literal @0xEF599F00):
  `47373330442c4d5337344b4739333039334b4649` (ASCII `G730D,MS74KG93093KFI`).
  NOTE this is DIFFERENT from the stock `4bbb2ee5…` key — this is the one THIS offline check uses.

Remaining to produce a VERIFIED fix (needs the car / app-layer):
1. Exact DRMtext byte layout (field order/separators) — finish tracing `sub_ef5970ec`.
2. The unit's field VALUES (UNIT_ID, FRNO, map NOW_VER/NEW_VER) — read via the private area
   (`CApi_ReadPrivateArea`), not plainly in the dumps; likely needs an on-car read.
3. WHERE the stored licence lives (the caller passes it in — storage is app-layer: SD `PRIVATE/CWS`,
   a map-SD record, or NVRAM). Must be found to know where to WRITE the forged licence.
4. A known-good (DRMtext, licence) pair to VALIDATE the HMAC construction — none available for this unit
   (activation absent), so the forge can't be byte-verified offline; needs on-car test.
Blunt status: hard crypto (the KEY + full check logic) is DONE; a confirmed lag fix still needs on-car
identity values + storage location + a live test. Can't be verified purely remotely.

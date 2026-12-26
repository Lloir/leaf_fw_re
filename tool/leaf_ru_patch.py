#!/usr/bin/env python3
"""leaf_ru_patch — disable the navissan qr.exe watermark in a Clarion QY8252NF
872RU firmware installer, producing a flashable image.

Legitimate owner repair / interoperability of own head unit. Static, offline.

Pipeline:
  1. decrypt UPDATE.DAT (UINF bundle, keyless 27-round ARX ECB cipher)   [cipher_fast]
  2. locate the G218ENNI.150 AUI .mod in the plaintext
  3. patch qr.exe entry -> 'mov r0,#0; bx lr' + fix MTCP/SUM4 checksums   [./patchqr]
  4. re-encrypt only the changed AUI region (ECB = block-independent)
  5. write modified UPDATE.DAT, and optionally splice it into a copy of the .img

Usage:
  ./leaf_ru_patch.py --update-dat UPDATE.DAT --out OUT_UPDATE.DAT \
                     [--img 872RU.img --out-img 872RU_patched.img]
"""
import argparse, os, shutil, subprocess, sys, tempfile, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import cipher_fast as F

AUI_NAME = b'G218ENNI.150'
AUI_LEN  = 0x1b5b400
CH       = 64 * 1024 * 1024

def log(*a): print('[leaf_ru_patch]', *a, flush=True)

def find_aui_plain_offset(path):
    """Decrypt in chunks, return plaintext offset of the AUI .mod start."""
    f = open(path, 'rb'); pos = 0; prev = b''
    while True:
        raw = f.read(CH)
        if not raw: break
        dec = F.decrypt(raw); hay = prev + dec
        i = hay.find(AUI_NAME)
        if i >= 0:
            off = pos - len(prev) + i - 0x16
            off &= ~7  # 8-byte (cipher block) aligned
            return off
        prev = dec[-0x20:]; pos += len(raw)
    raise SystemExit('G218ENNI AUI not found in payload')

def read_plain_region(path, off, length):
    f = open(path, 'rb'); f.seek(off); return F.decrypt(f.read(length))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--update-dat', required=True)
    ap.add_argument('--out', required=True)
    ap.add_argument('--img'); ap.add_argument('--out-img')
    ap.add_argument('--img-update-offset', type=lambda x:int(x,0), default=None,
                    help='byte offset of UPDATE.DAT inside the .img (auto-detected if omitted)')
    a = ap.parse_args()

    t0 = time.time()
    aui_off = find_aui_plain_offset(a.update_dat)
    log('AUI .mod at plaintext offset 0x%x' % aui_off)
    mod = read_plain_region(a.update_dat, aui_off, AUI_LEN)
    assert mod[0x16:0x16+12] == AUI_NAME, mod[0x16:0x16+12]

    with tempfile.TemporaryDirectory() as td:
        inm = os.path.join(td, 'aui.mod'); outm = os.path.join(td, 'aui_patched.mod')
        open(inm, 'wb').write(mod)
        r = subprocess.run([os.path.join(HERE, 'patchqr'), inm, outm],
                           capture_output=True, text=True)
        log(r.stdout.strip() or r.stderr.strip())
        if r.returncode != 0: raise SystemExit('patchqr failed')
        patched = open(outm, 'rb').read()
    assert len(patched) == AUI_LEN

    ct = F.encrypt(patched)
    log('re-encrypted patched AUI region (%d bytes)' % len(ct))

    shutil.copyfile(a.update_dat, a.out)
    with open(a.out, 'r+b') as f: f.seek(aui_off); f.write(ct)
    # verify
    chk = read_plain_region(a.out, aui_off, AUI_LEN)
    assert chk == patched, 'verify failed'
    log('wrote %s (verified)' % a.out)

    if a.img:
        out_img = a.out_img or (a.img + '.patched')
        img_off = a.img_update_offset
        if img_off is None:
            head = open(a.update_dat, 'rb').read(32)
            import mmap
            with open(a.img, 'rb') as fi:
                m = mmap.mmap(fi.fileno(), 0, prot=mmap.PROT_READ)
                img_off = m.find(head); m.close()
            if img_off < 0: raise SystemExit('UPDATE.DAT not found in img; pass --img-update-offset')
        log('UPDATE.DAT in img at 0x%x; AUI at 0x%x' % (img_off, img_off + aui_off))
        if not os.path.exists(out_img):
            subprocess.run(['cp', '--reflink=auto', a.img, out_img], check=True)
        with open(out_img, 'r+b') as f: f.seek(img_off + aui_off); f.write(ct)
        chk = F.decrypt(open(out_img,'rb').read(img_off+aui_off+AUI_LEN)[img_off+aui_off:])
        assert chk == patched, 'img verify failed'
        log('wrote %s (verified)' % out_img)

    log('done in %.1fs' % (time.time() - t0))

if __name__ == '__main__':
    main()

#!/usr/bin/env python3
"""Clarion QY8252NF UPDATE-payload cipher — SOLVED 2026-12-26.

Legitimate owner repair/interoperability of own head unit. Static analysis only.

Algorithm: 27-round ARX block cipher on 8-byte (2x u32 LE) blocks, ECB, block-independent.
Source: PRGUpdate.exe (UpdateNK flasher), FUN_000118e8 (decrypt) decompiled via Ghidra.
KEY = ZERO: the 4-word key state is driven only by the round counter (no secret key material).
The prior brief's "BL14XMNI" anchor was mislabelled; real decrypt(ecb754f45cc02a0f)=b'free LEA'.

VALIDATED:
  encrypt(0,0) == (0x86a7b6d6,0x560d27f2)   # == E(0)=d6b6a786f2270d56, the known anchor
  decrypt(0x86a7b6d6,0x560d27f2) == (0,0)
  encrypt(decrypt(x)) == x  for 5000 random x
  decrypt(UPDATE.BAK) reproduces stock 8252 NAND bytes (probe matched @0x2ddfc00)
  re-encrypt of 500 real UPDATE.BAK blocks == original ciphertext (500/500)
"""
import struct
M = 0xffffffff
def rol(x, n): return ((x << n) | (x >> (32 - n))) & M
def ror(x, n): return rol(x, 32 - n)

# round key-stream k0[r] (data-independent; key state starts all-zero)
def _sched():
    k = [0, 0, 0, 0]; seq = []
    for r in range(0x1b):
        seq.append(k[0])
        k3 = k[3]; k[3] = ((k[0] + ror(k[1], 8)) & M) ^ r
        k[0] = k[3] ^ rol(k[0], 3); k[1] = k[2]; k[2] = k3
    return seq
_K0 = _sched()

def decrypt_block(lo, hi):          # == FUN_000118e8
    for r in range(0x1b):
        k0 = _K0[r]
        nlo = ((hi + ror(lo, 8)) & M) ^ k0
        nhi = nlo ^ rol(hi, 3)
        lo, hi = nlo, nhi
    return lo, hi

def encrypt_block(lo, hi):          # inverse
    for r in range(0x1a, -1, -1):
        k0 = _K0[r]
        hi_old = ror(lo ^ hi, 3)
        lo_old = rol(((lo ^ k0) - hi_old) & M, 8)
        lo, hi = lo_old, hi_old
    return lo, hi

def transform(data, enc):
    fn = encrypt_block if enc else decrypt_block
    out = bytearray(len(data))
    for off in range(0, len(data) & ~7, 8):
        lo, hi = struct.unpack_from('<II', data, off)
        struct.pack_into('<II', out, off, *fn(lo, hi))
    if len(data) & 7:               # tail < 8 bytes left as-is (ECB block-aligned)
        out[len(data) & ~7:] = data[len(data) & ~7:]
    return bytes(out)

def decrypt(data): return transform(data, False)
def encrypt(data): return transform(data, True)

if __name__ == '__main__':
    assert encrypt_block(0, 0) == (0x86a7b6d6, 0x560d27f2)
    assert decrypt_block(0x86a7b6d6, 0x560d27f2) == (0, 0)
    print("self-test OK: E(0)=d6b6a786f2270d56 reproduced")

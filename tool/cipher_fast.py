import numpy as np, struct
M=0xffffffff
def _sched():
    def rol(x,n): return ((x<<n)|(x>>(32-n)))&M
    def ror(x,n): return rol(x,32-n)
    k=[0,0,0,0]; seq=[]
    for r in range(0x1b):
        seq.append(k[0]); k3=k[3]; k[3]=((k[0]+ror(k[1],8))&M)^r
        k[0]=k[3]^rol(k[0],3); k[1]=k[2]; k[2]=k3
    return seq
_K0=_sched()
def _rol(a,n): return (a<<np.uint32(n))|(a>>np.uint32(32-n))   # uint32 wraps
def _ror(a,n): return _rol(a,32-n)
def transform(buf, enc):
    n=len(buf)&~7
    w=np.frombuffer(buf[:n],dtype='<u4').copy()
    lo=w[0::2]; hi=w[1::2]
    if not enc:
        for r in range(0x1b):
            k0=np.uint32(_K0[r])
            nlo=(hi+_ror(lo,8))^k0
            nhi=nlo^_rol(hi,3)
            lo,hi=nlo,nhi
    else:
        for r in range(0x1a,-1,-1):
            k0=np.uint32(_K0[r])
            hio=_ror(lo^hi,3)
            loo=_rol((lo^k0)-hio,8)
            lo,hi=loo,hio
    out=np.empty_like(w); out[0::2]=lo; out[1::2]=hi
    return out.tobytes()+buf[n:]
def decrypt(b): return transform(b,False)
def encrypt(b): return transform(b,True)

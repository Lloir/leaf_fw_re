import sys, struct, collections
data=open('/tmp/claude-1000/s/259610459525/scratchpad/carve/flasher_region.bin','rb').read()
N=len(data)

# 1) collect string start offsets: printable run >=4 preceded by \0 (or start)
def printable(b): return 32<=b<127
strstarts=set()
i=0
while i<N:
    if printable(data[i]) and (i==0 or data[i-1]==0):
        j=i
        while j<N and printable(data[j]): j+=1
        if j-i>=4 and (j<N and data[j]==0):
            strstarts.add(i)
        i=j
    else:
        i+=1
print("string starts:",len(strstarts))

# 2) all 4-byte-aligned LE words
words=struct.unpack('<%dI'%(N//4), data[:N//4*4])

# 3) histogram candidate bases B = W - s, only for words in a plausible pointer window.
# We don't know range; but pointer must satisfy 0 <= (W-B) < module_size. Equivalent:
# for each word W that is a pointer to some string at offset s, B = W - s.
# Restrict: s from strstarts; but that's huge. Instead: assume pointers cluster, so
# compute for each aligned word, W mod nothing... do the reverse:
# For candidate base, (W - B) must be in strstarts. Try: for each word, if it's a plausible
# ptr (top byte nonzero typical), candidate offset-in-module = low bits. We instead brute the 4 anchors.
anchors={0x622ffc:"Flasher",0x6208f8:"UPDATE.DAT",0x6229dc:"Backuping",0x622db5:"license data"}
wordset=collections.Counter(words)
# base candidates: for each anchor rel R, any word W with (W-R) consistent => B=W-R
cand=collections.Counter()
Rs=list(anchors.keys())
wset=set(words)
# For speed: for each word W, test if W - R lands on a string start for each anchor R
for R in Rs:
    for W in wset:
        b=W-R
        if b<=0: continue
        # does this base make the OTHER anchors also pointed-to by some word?
        hits=sum(1 for R2 in Rs if (b+R2) in wset)
        if hits>=2:
            cand[b]+=hits
for b,c in cand.most_common(15):
    print("base=0x%08x score=%d  anchorsPointed=%s"%(b,c,[hex(b+R) for R in Rs if (b+R) in wset]))

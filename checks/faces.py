"""Direct tests of face costs, orientation cuts and conditional motion."""
from itertools import combinations
from math import comb
from pathlib import Path
import random,json
if not __debug__:raise SystemExit("Enable assertions.")
rng=random.Random(30122026)
def check(n,r):
    b=n-r
    X=[sum(1<<j for j in c) for c in combinations(range(n),r)]
    graph={x:{z for z in X if (x^z).bit_count()==2} for x in X}
    def twice(S):
        return sum(len(graph[x]&S) for x in S)
    def crossing(S,T):
        return sum(len(graph[x]&T) for x in S)
    def face(A,B):
        return {x for x in X if x&A==A and not x&B}
    count=0
    gains=0
    largest=0
    adjacency=0
    for _ in range(120):
        x=rng.choice(X)
        mask=rng.randrange(1<<n)
        A,B=mask&x,mask&~x
        C=face(A,B)
        R=r-A.bit_count()
        T=b-B.bit_count()
        assert len(C)==comb(R+T,R)
        assert twice(C)==len(C)*R*T
        limit=max((R+1 if A and T else 0),(T+1 if B and R else 0),int(bool(A and B)))
        assert max([len(graph[z]&C) for z in X if z not in C]+[0])==limit
        F={z for z in X if rng.randrange(6)<(5 if z in C else 1)}
        H=C-F
        E=F-C
        assert twice(F)==R*T*(len(C)-2*len(H))+twice(H)+twice(E)+2*crossing(C-H,E)
        i,j=sorted(rng.sample(range(n),2))
        left=1<<i
        right=1<<j
        swap=left|right
        pos=face(left,right)
        s={z for z in pos if z in F and (z^swap) not in F}
        t={z for z in pos if z not in F and (z^swap) in F}
        new=(F-{z^swap for z in t})|t
        diff=twice(new)-twice(F)
        assert diff==2*crossing(s,t)
        gains+=diff>0
        largest=max(largest,diff//2)
        adjacency+=diff//2
        count+=1
    return dict(n=n,r=r,tests=count,strict=gains,largest_gain=largest,total_gain=adjacency)
def motions(n,r):
    xs=list(combinations(range(n),r))
    N=len(xs)
    idx={x:i for i,x in enumerate(xs)}
    pred=[]
    masks=[1]
    for i,x in enumerate(xs):
        a=set(x)
        p=sum(1<<idx[tuple(sorted(a-{s}|{t}))] for s in x for t in range(s) if t not in a)
        pred.append(p)
        if i:masks+=[u+(1<<i) for u in masks if u&p==p]
    bits=[sum(1<<i for i,x in enumerate(xs) if j in x) for j in range(n)]
    def edges(z):
        return sum((p&z).bit_count() for i,p in enumerate(pred) if z>>i&1)
    count=0
    for z in masks:
        m=z.bit_count()
        E=edges(z)
        q=[(z&c).bit_count() for c in bits]
        assert sum(abs(a-b) for a,b in combinations(q,2))==m*r*(n-r)-2*E
        assert sum(edges(z&c) for c in bits)==(r-1)*E
        assert sum(edges(z&~c) for c in bits)==(n-r-1)*E
        for j in [0,n-1]:
            for i,c in enumerate(bits):
                if i==j:continue
                q11=(z&c&bits[j]).bit_count()
                q01=q[j]-q11
                assert (abs(m*q11-q[i]*q[j])+abs(m*q01-(m-q[i])*q[j])==
                    2*abs(m*q11-q[i]*q[j]))
                count+=1
    return dict(n=n,r=r,families=len(masks),tests=count)
rows=[check(n,r) for n in range(4,12) for r in range(2,n//2+1)]
steps=[motions(n,r) for n in range(4,9) for r in range(2,n//2+1)]
print(sum(x['tests'] for x in rows),sum(x['strict'] for x in rows),sum(x['total_gain'] for x in rows))
print(sum(x['families'] for x in steps),sum(x['tests'] for x in steps))
(Path(__file__).resolve().parents[1]/'evidence'/'faces.json').write_text(json.dumps(dict(faces=rows,motion=steps),indent=2)+'\n',encoding='utf-8')

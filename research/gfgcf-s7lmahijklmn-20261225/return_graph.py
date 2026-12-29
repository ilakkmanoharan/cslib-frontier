"""For a completed last-exit barrier, classify genuine infinite dynamics in [1,X].
The exact induced first-return graph suffices: all omitted states exceed X.
"""
import json
from audit import CATALOGUE,materialize,step
from gfg10pr7s import SHORTCUT
def classify(z,X,L):
    nxt=[0]*(X+1);maxlag=0;maxheight=X
    for n in range(1,X+1):
        y=n
        for lag in range(1,L+1):
            y=step(z,y);maxheight=max(maxheight,y)
            if y<=X:break
        else:raise AssertionError(('barrier failed',n))
        nxt[n]=y;maxlag=max(maxlag,lag)
    # Functional-graph SCC decomposition and minima propagated backwards.
    target=set(z['c']); basin=[None]*(X+1); minimum=[0]*(X+1); cycles=[]
    for n in range(1,X+1):
        if basin[n] is not None:continue
        path=[];at={};y=n
        while basin[y] is None and y not in at:
            at[y]=len(path);path.append(y);y=nxt[y]
        if basin[y] is None:
            cyc=path[at[y]:];cm=min(cyc);k=cyc.index(cm);cyc=cyc[k:]+cyc[:k]
            target_cycle=set(cyc)==target
            if target_cycle:assert all(step(z,x)==nxt[x] for x in cyc)
            cycles.append(cyc)
            for v in cyc:basin[v]=target_cycle;minimum[v]=cm
            path=path[:at[y]]
        for v in reversed(path):
            basin[v]=basin[nxt[v]];minimum[v]=min(v,minimum[nxt[v]])
    # For x in [1,X], actual strict-survivor status requires every return
    # state after x to be greater than x, and no target entry.
    P=[n for n in range(1,X+1) if not basin[n] and minimum[nxt[n]]>n]
    assert sum(b is True for b in basin)==X-len([n for n in range(1,X+1) if not basin[n]])
    return dict(X=X,L=L,max_return_lag=maxlag,max_excursion_height=str(maxheight),
                target_basin=sum(b is True for b in basin),cycles=cycles,
                genuine_survivor_count=len(P),genuine_survivor_sample=P[:50])
if __name__=='__main__':
    rows=json.load(open('multiscale.json'));zs={z['id']:materialize(z) for z in [*CATALOGUE,SHORTCUT]}
    out=[]
    for r in rows:
        q=max((q for q in r['barriers'] if q['empty']),key=lambda q:q['X'])
        out.append(dict(id=r['id'],name=r['name'],**classify(zs[r['id']],q['X'],q['L'])))
    print(json.dumps(out,indent=2))

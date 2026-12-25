#!/usr/bin/env python3
"""Exact cycle-minimum upper bounds from the coprime-six correction inequality.
The exclusion uses a separately verified finite prefix of seeds. It is not a
state-of-the-art cycle-length bound and does not exclude divergence.
"""
import argparse,json

def cycle_bounds(period_cap,verified_bound):
    pow2=pow3=1; A9=D9=1; o=0; unresolved=[]; largest=(0,0,0)
    for k in range(1,period_cap+1):
        pow2 <<= 1; D9 <<= 9
        while pow3*3 < pow2:
            pow3 *= 3; A9 *= 3**9; o+=1
        if o==0: continue # positive cycles must have an odd input
        q=(o+1)//2; d=D9-A9
        # Largest possible odd count gives largest RHS, since q and A9/(D9-A9) increase.
        upper=3+(6*q*A9)//d
        if upper>largest[0]:largest=(upper,k,o)
        if upper>verified_bound:unresolved.append(dict(period=k,max_odd=o,cycle_min_upper=upper))
    return dict(period_cap=period_cap,verified_bound=verified_bound,eliminated_periods=period_cap-len(unresolved),unresolved=unresolved,largest_upper=dict(upper=largest[0],period=largest[1],odd=largest[2]),scope='non-target primitive shortcut cycles only; bound arithmetic, does not prove absence of all cycles')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--period-cap',type=int,default=10000);p.add_argument('--verified-bound',type=int,default=1000000);args=p.parse_args(); print(json.dumps(cycle_bounds(args.period_cap,args.verified_bound),indent=2))

// Exact residue sieve for coefficient survivors. C++17; no floating point.
// The prefix sieve excludes all omitted integers, not just tested samples.
#include "gfg10pr7d5er_thresholds.hpp"
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
#include <stdexcept>
using U = __uint128_t;
using N = uint64_t;
constexpr unsigned H=512,K=20;
struct R {N r,y,a; unsigned o;};
int main(int argc,char**argv){
  const N B=argc>1?std::stoull(argv[1]):1000000000ULL;
  if(B==0 || B>1000000000000ULL) return 3;
  const N M=N(1)<<K;
  std::vector<R> residues;
  std::vector<N> least(H+1, std::numeric_limits<N>::max());
  N excluded=0,candidates=0,unresolved=0,steps=0;
  // Each residue covers exactly floor((B-r)/M)+1 seeds when r<=B.
  // For excluded prefixes, the least seed in the class supplies all its minima.
  for(N r=1;r<=M && r<=B;++r){
    N y=r,a=1; unsigned o=0,j=1;
    for(;j<=K;++j){
      if(y%2){++o;a*=3;y=(3*y+1)/2;}else y/=2;
      if(o<minodd[j])break;
      least[j]=std::min(least[j],r);
    }
    if(j<=K)excluded+=(B-r)/M+1;
    else residues.push_back({r,y,a,o});
  }
  for(auto z:residues){
    for(N q=0;q<=(B-z.r)/M;++q){
      const N n=z.r+M*q;
      U x=U(z.y)+U(z.a)*q;
      unsigned o=z.o,j=K+1;
      ++candidates;
      for(;j<=H;++j){
        if(x%2){
          if(x>(~U(0)-1)/3){std::cerr<<"overflow "<<n<<"\n";return 2;}
          x=(3*x+1)/2;++o;
        }else x/=2;
        ++steps;
        if(o<minodd[j])break;
      }
      const unsigned h=j-1;
      // All horizons K+1..h survive. Fill their least representatives.
      for(unsigned k=K+1;k<=h;++k)least[k]=std::min(least[k],n);
      if(j==H+1)++unresolved;
    }
  }
  if(excluded+candidates!=B)throw std::logic_error("partition failure");
  std::cout<<"{\"seed_bound\":"<<B<<",\"horizon_cap\":"<<H
      <<",\"prefix_length\":"<<K<<",\"surviving_residue_classes\":"<<residues.size()
      <<",\"excluded_by_prefix\":"<<excluded<<",\"candidates_checked\":"<<candidates
      <<",\"post_prefix_steps\":"<<steps<<",\"unresolved_at_cap\":"<<unresolved
      <<",\"overflow\":false,\"survival_records\":[";
  unsigned k=1,last=0;bool comma=false;
  while(k<=H && least[k]!=std::numeric_limits<N>::max()){
    unsigned j=k;while(j<H&&least[j+1]==least[k])++j;
    if(comma)std::cout<<",";comma=true;
    std::cout<<"{\"first_horizon\":"<<k<<",\"last_horizon\":"<<j
      <<",\"least_seed\":"<<least[k]<<"}";
    last=j;k=j+1;
  }
  std::cout<<"],\"maximum_survival_horizon\":"<<last<<"}\n";
}

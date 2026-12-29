// Outward rounded fixed-point cycle-ratio sieve. No heuristic floating point.
#include <algorithm>
#include <vector>
#include <cstdint>
#include <iostream>
#include <limits>
using U=uint64_t;using W=__uint128_t;
constexpr U S=1ULL<<48;
struct I{U l,u;};
U check(W x){if(x>std::numeric_limits<U>::max())throw 1;return U(x);}
I prod(I a,I b){return {check(W(a.l)*b.l/S),check((W(a.u)*b.u+S-1)/S)};}
std::vector<I> up,dn,upp;std::vector<U> suf;U visited;int maxd; 
void gen(int n,int start,I v){if(!n){upp.push_back(v);return;}for(int i=start;i<(int)up.size();i++)gen(n-1,i,prod(v,up[i]));}
bool rec(int depth,int start,I v){
 if(W(v.u)*upp.back().u<W(S)*S)return false;
 ++visited;
 if(depth){
  U need=check((W(S)*S+v.u-1)/v.u);
  auto it=std::lower_bound(upp.begin(),upp.end(),need,[](I a,U b){return a.u<b;});
  if(it!=upp.end()&&W(suf[it-upp.begin()])*v.l<=W(S)*S)return true;
 }
 if(depth==maxd)return false;
 for(int i=start;i<(int)dn.size();i++)if(rec(depth+1,i,prod(v,dn[i])))return true;
 return false;
}
int main(){int e,nu,nd; while(std::cin>>e>>maxd>>nu>>nd){
 up.resize(nu);dn.resize(nd);for(auto& x:up)std::cin>>x.l>>x.u;for(auto& x:dn)std::cin>>x.l>>x.u;
 upp.clear();gen(e,0,{S,S});std::sort(upp.begin(),upp.end(),[](I a,I b){return a.u<b.u;});
 suf.resize(upp.size());U v=UINT64_MAX;for(int i=(int)upp.size()-1;i>=0;i--)suf[i]=v=std::min(v,upp[i].l);
 visited=0;bool possible=rec(0,0,{S,S});std::cout<<possible<<" "<<visited<<std::endl;
}}

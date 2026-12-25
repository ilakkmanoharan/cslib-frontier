/* Independent exact bounded target-entry certificate by induction on seed.
   Input text: number of maps; for each: id m cycle_size; all a; all b; cycle.
   No asymptotic conclusion is claimed. */
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using u64=uint64_t; using U=__uint128_t;
int main(int argc,char**argv){
  if(argc!=2)return 2;
  const u64 bound=std::stoull(argv[1]), cap=100000;
  int count; if(!(std::cin>>count))return 2;
  std::cout<<"{\"bound\":"<<bound<<",\"step_cap\":"<<cap<<",\"rows\":[\n";
  for(int i=0;i<count;i++){
    int id; u64 m,c; std::cin>>id>>m>>c;
    std::vector<u64>a(m),b(m),cycle(c);
    for(auto&v:a) std::cin>>v;
    for(auto&v:b) std::cin>>v;
    for(auto&v:cycle)std::cin>>v;
    for(u64 j=0;j<c;j++){
      U x=cycle[j]; if(x==0 || a[x%m]*(x/m)+b[x%m]!=cycle[(j+1)%c])return 3;
    }
    std::sort(cycle.begin(),cycle.end());
    if(std::adjacent_find(cycle.begin(),cycle.end())!=cycle.end())return 3;
    auto target=[&](U x){return x<=cycle.back()&&std::binary_search(cycle.begin(),cycle.end(),(u64)x);};
    u64 ok=0,steps=0,max_steps=0,first_failure=0; 
    for(u64 n=1;n<=bound;n++){
      U x=n; u64 t=0;
      while(x>=n&&!target(x)&&t<cap){
        auto r=(u64)(x%m); U q=x/m;
        if(!a[r]||q>(~U(0)-b[r])/a[r]){x=0;break;}
        x=q*a[r]+b[r];++t;
      }
      if(x==0||(!(x<n)&&!target(x))){first_failure=n;break;}
      ++ok; steps+=t; max_steps=std::max(max_steps,t);
    }
    if(i)std::cout<<",\n";
    std::cout<<"{\"id\":"<<id<<",\"certified_prefix\":"<<ok<<",\"max_discharge_steps\":"<<max_steps<<",\"total_steps\":"<<steps<<",\"first_failure\":"<<first_failure<<"}"<<std::flush;
  }
  std::cout<<"]}\n";
}

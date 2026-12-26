/* Exact shortcut Collatz consecutive-seed rank-exit audit.
   Even seeds >1 descend in one step; odd seeds are scanned directly.
   64-bit overflow is checked; a failure truncates the certified prefix. */
#include <cstdint>
#include <iostream>
#include <limits>
using U=uint64_t;
int main(int argc,char**argv){
  if(argc!=2)return 2;
  U bound=std::stoull(argv[1]), ok=1, maxsteps=0, totalsteps=0, maxstate=1;
  if(bound<1)return 2;
  for(U n=2;n<=bound;n++){
    U x=n,t=0;
    while(x>=n&&t<100000){
      if(x&1){if(x>(std::numeric_limits<U>::max()-1)/3){x=0;break;} x=(3*x+1)/2;}
      else x/=2;
      ++t;if(x>maxstate)maxstate=x;
    }
    if(x==0||x>=n)break;
    ++ok;totalsteps+=t;if(t>maxsteps)maxsteps=t;
  }
  std::cout<<"{\"bound\":"<<bound<<",\"certified_prefix\":"<<ok<<",\"total_steps\":"<<totalsteps
           <<",\"max_discharge_steps\":"<<maxsteps<<",\"max_state\":"<<maxstate<<"}\n";
}

/* Exact strong-induction checker for the derived finite minimum thresholds.
 * Read modulus, target cycle length, exclusive bound, slopes, offsets, cycle.
 * Stop only at smaller seed or a target; overflow or cap is an error. */
#include <stdint.h>
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
static int target(uint64_t x,const uint64_t *c,uint64_t k){
 for(uint64_t i=0;i<k;i++)if(c[i]==x)return 1;
 return 0;
}
int main(void){
 uint64_t m,k,N;
 if(scanf("%" SCNu64 " %" SCNu64 " %" SCNu64,&m,&k,&N)!=3||m<2||k<1||N<2||m>1000000||k>1000000)return 2;
 uint64_t *a=calloc(m,sizeof(*a)),*b=calloc(m,sizeof(*b)),*c=calloc(k,sizeof(*c));
 if(!a||!b||!c)return 2;
 for(uint64_t i=0;i<m;i++)if(scanf("%" SCNu64,&a[i])!=1||!a[i])return 2;
 for(uint64_t i=0;i<m;i++)if(scanf("%" SCNu64,&b[i])!=1)return 2;
 for(uint64_t i=0;i<k;i++)if(scanf("%" SCNu64,&c[i])!=1||!c[i])return 2;
 for(uint64_t i=0;i<k;i++){
  uint64_t x=c[i],r=x%m;
  if((__uint128_t)a[r]*(x/m)+b[r]!=c[(i+1)%k])return 2;
 }
 uint64_t peak=0,steps=0,maxsteps=0;
 for(uint64_t n=1;n<N;n++){
  uint64_t x=n,j=0;
  if(x>peak)peak=x;
  while(x>=n&&!target(x,c,k)){
   unsigned r=x%m;
   __uint128_t y=(__uint128_t)a[r]*(x/m)+b[r];
   if(!y||y>UINT64_MAX||j==20000||steps==UINT64_MAX){
    fprintf(stderr,"unresolved seed %" PRIu64 "\n",n);return 1;
   }
   x=(uint64_t)y;j++;steps++;
   if(x>peak)peak=x;
  }
  if(j>maxsteps)maxsteps=j;
 }
 printf("{\"N\":%" PRIu64 ",\"checked\":%" PRIu64 ",\"max_steps\":%" PRIu64 ",\"total_steps\":%" PRIu64 ",\"peak\":%" PRIu64 ",\"success\":true}\n",N,N-1,maxsteps,steps,peak);
 free(a);free(b);free(c);return 0;
}

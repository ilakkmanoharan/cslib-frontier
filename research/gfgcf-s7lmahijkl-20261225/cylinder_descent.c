/* Exact interval/progression descent cover: every seed in [1,N) is accounted for.
   Each node carries n=n0+h*q, T^t(n)=y0+d*q, 0<=q<count.
   Discharge the portion y<n; split the remainder by exact next residue.
   Singleton leaves explicitly simulate to target or descent. No overflow wrap. */
#include <stdint.h>
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
typedef uint64_t U;
typedef __uint128_t W;
static U m,k,N,*a,*b,*c, covered, nodes, singles, depth_max;
static U gcd(U x,U y){while(y){U r=x%y;x=y;y=r;}return x;}
static int is_target(U x){for(U i=0;i<k;i++)if(x==c[i])return 1;return 0;}
static U cast(W x){if(x>UINT64_MAX){fprintf(stderr,"overflow\n");exit(1);}return (U)x;}
static U next(U y){U r=y%m;return cast((W)a[r]*(y/m)+b[r]);}
static void cover(U n,U h,U y,U d,U count,U t){
 if(!count)return;
 if(++nodes==0||t>20000||!y){fprintf(stderr,"unresolved\n");exit(1);}
 if(t>depth_max)depth_max=t;
 if(count==1){
  singles++;
  while(y>=n&&!is_target(y)){
   if(++t>20000||!y){fprintf(stderr,"unresolved %" PRIu64 "\n",n);exit(1);}
   y=next(y);
  }
  if(t>depth_max)depth_max=t;
  covered++;return;
 }
 /* Keep exact q interval satisfying y+d*q >= n+h*q. */
 U lo=0,hi=count-1;
 if(d==h){if(y<n){covered+=count;return;}}
 else if(d>h){if(y<n){U delta=n-y,v=d-h;lo=delta/v+(delta%v!=0);}}
 else {if(y<n){covered+=count;return;} U u=(y-n)/(h-d);if(u<hi)hi=u;}
 if(lo>hi){covered+=count;return;}
 covered+=count-(hi-lo+1);
 n=cast((W)n+(W)h*lo);y=cast((W)y+(W)d*lo);count=hi-lo+1;
 if(count==1){cover(n,0,y,0,1,t);return;}
 U g=gcd(d,m),p=m/g;
 for(U j=0;j<p&&j<count;j++){
  U nj=cast((W)n+(W)h*j),yj=cast((W)y+(W)d*j),ct=1+(count-1-j)/p;
  U nh=ct==1?0:cast((W)h*p);
  U nd=ct==1?0:cast((W)a[yj%m]*(d/g));
  cover(nj,nh,next(yj),nd,ct,t+1);
 }
}
int main(void){
 if(scanf("%" SCNu64 " %" SCNu64 " %" SCNu64,&m,&k,&N)!=3||m<2||k<1||N<2||m>1000000||k>1000000)return 2;
 a=calloc(m,sizeof(U));b=calloc(m,sizeof(U));c=calloc(k,sizeof(U));
 if(!a||!b||!c)return 2;
 for(U i=0;i<m;i++)if(scanf("%" SCNu64,&a[i])!=1||!a[i])return 2;
 for(U i=0;i<m;i++)if(scanf("%" SCNu64,&b[i])!=1)return 2;
 for(U i=0;i<k;i++)if(scanf("%" SCNu64,&c[i])!=1||!c[i])return 2;
 for(U i=0;i<k;i++)if(next(c[i])!=c[(i+1)%k])return 2;
 cover(1,1,1,1,N-1,0);
 if(covered!=N-1)return 3;
 printf("{\"N\":%" PRIu64 ",\"checked\":%" PRIu64 ",\"nodes\":%" PRIu64 ",\"singleton_leaves\":%" PRIu64 ",\"max_steps\":%" PRIu64 ",\"success\":true}\n",N,covered,nodes,singles,depth_max);
 return 0;
}

#include<stdio.h>
int main()
{
    int i,N,sum;
    sum=0;
    printf("Enter the value of N:\n");
    scanf("&d",& N);
    for(i=1;i<=N;i++){
        sum=sum+i;
    }
    printf("The sum of the numbers:%d\n",sum);
    return 0;
}

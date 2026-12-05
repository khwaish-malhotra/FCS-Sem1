#include<stdio.h>
#include "calc.h"

void main()
{
    int a,b,c;
    printf("Welcome to main\n");
    a = add(3,4);
    printf("sum is %d",a);
    b = sub(3,2);
    printf("sub is %d",b);
    c = mul(3,2);
    printf("mul is %d",b);
}

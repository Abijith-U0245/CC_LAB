#include<stdio.h>
int main()
{
    int y;
    printf("Enter the Year");
    scanf("%d",&y);
    if(y%4==0)
    {
        if(y%100==0)
        {
            if(y%400==0)
                printf("%d is a Leap Year");
            else
                printf("%d is not Leap Year");
        }
        else
            printf("%d is a Leap Year");
    }
    else
        printf("%d is not Leap Year");
    return 0;
}

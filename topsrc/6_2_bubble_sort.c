/* 6.2 bubble sort of 10 numbers (each <= 31) */
int main(void)
{
    int a[10] = {17, 5, 23, 1, 30, 12, 8, 27, 3, 19};
    int i, j, t;

    for (i = 0; i < 9; i++)
        for (j = 0; j < 9; j++)
            if (a[j + 1] < a[j]) {
                t = a[j];
                a[j] = a[j + 1];
                a[j + 1] = t;
            }

    return a[0];          /* 1,3,5,8,12,17,19,23,27,30 */
}

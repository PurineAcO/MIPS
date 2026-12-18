/*
 * calc_step1.c -- C reference for the scientific calculator, step 1
 *
 * The MIPS program uses signed Q16.16 fixed point:
 *     fixed_value = real_value * 65536
 * The extended ALU provides:
 *     qmul, qdiv, qpow, qsin, qcos, qexp, qln, qsqrt
 *
 * Expression implemented by the program:
 *     R = (sin(1)^2 + cos(1)^2) * ln(e^1) * sqrt(2^2) * (10/4) * (2*3)
 *       = 1 * 1 * 2 * 2.5 * 6 = 30.0
 *
 * The last qmul converts the Q16.16 result to a decimal integer scaled by
 * 10000:  display = R * 10000 = 300000, which means 30.0000.
 */

#include <stdio.h>
#include <math.h>

int main(void)
{
    double A = sin(1.0) * sin(1.0) + cos(1.0) * cos(1.0);  /* 1 */
    double B = log(exp(1.0));                              /* 1 */
    double C = sqrt(pow(2.0, 2.0));                        /* 2 */
    double D = 10.0 / 4.0;                                 /* 2.5 */
    double E = 2.0 * 3.0;                                  /* 6 */
    double R = A * B * C * D * E;                          /* 30.0 */

    printf("sin(1)      = %.8f\n", sin(1.0));
    printf("cos(1)      = %.8f\n", cos(1.0));
    printf("exp(1)      = %.8f\n", exp(1.0));
    printf("ln(2)       = %.8f\n", log(2.0));
    printf("sqrt(2)     = %.8f\n", sqrt(2.0));
    printf("pow(2,10)   = %.8f\n", pow(2.0, 10.0));
    printf("10/4        = %.8f\n", D);
    printf("2*3         = %.8f\n", E);
    printf("R           = %.8f\n", R);
    printf("display     = %.0f\n", R * 10000.0);

    return 0;
}

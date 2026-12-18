#define HOST_TEST
#include "mips_calc.c"
#include <stdio.h>

static int host_key_for_digit(int d)
{
    if (d == 0) return 13;
    if (d == 1) return 0;
    if (d == 2) return 1;
    if (d == 3) return 2;
    if (d == 4) return 4;
    if (d == 5) return 5;
    if (d == 6) return 6;
    if (d == 7) return 8;
    if (d == 8) return 9;
    return 10; /* 9 */
}

static void host_feed(int id)
{
    calc_handle_key(id);
}

static void host_type_digit(int d)
{
    calc_handle_key(host_key_for_digit(d));
}

static void host_type_number(const char *s)
{
    int d;
    while (*s != 0) {
        if (*s == '.') {
            calc_handle_key(14);
        } else {
            d = (int)(*s) - 48;
            calc_handle_key(host_key_for_digit(d));
        }
        s++;
    }
}

static int host_failures;

static void host_check_re(const char *name, u32 expected)
{
    if ((u32)out_re != expected) {
        printf("FAIL %s real=%08x expected=%08x st=%d\n",
               name, (unsigned)out_re, (unsigned)expected, out_status);
        host_failures++;
    } else {
        printf("PASS %s real=%08x\n", name, (unsigned)out_re);
    }
}

static void host_check_im(const char *name, u32 expected)
{
    if ((u32)out_im != expected) {
        printf("FAIL %s imag=%08x expected=%08x st=%d\n",
               name, (unsigned)out_im, (unsigned)expected, out_status);
        host_failures++;
    } else {
        printf("PASS %s imag=%08x\n", name, (unsigned)out_im);
    }
}

static void host_check_re_tol(const char *name, u32 expected, s32 tol)
{
    s32 d;
    d = out_re - (s32)expected;
    if ((d > tol) || (d < -tol)) {
        printf("FAIL %s real=%08x expected=%08x tol=%d st=%d\n",
               name, (unsigned)out_re, (unsigned)expected, (int)tol, out_status);
        host_failures++;
    } else {
        printf("PASS %s real=%08x\n", name, (unsigned)out_re);
    }
}

static void host_check_status(const char *name, int expected)
{
    if (out_status != expected) {
        printf("FAIL %s status=%d expected=%d\n", name, out_status, expected);
        host_failures++;
    } else {
        printf("PASS %s status=%d\n", name, out_status);
    }
}

static void host_check_math(const char *name, u32 got, u32 expected)
{
    if (got != expected) {
        printf("FAIL math %s = %08x expected %08x\n", name, (unsigned)got, (unsigned)expected);
        host_failures++;
    } else {
        printf("PASS math %s = %08x\n", name, (unsigned)got);
    }
}

static void host_func1(int fn, const char *arg)
{
    host_feed(fn);
    host_feed(21);
    host_type_number(arg);
    host_feed(22);
    host_feed(12);
}

static void host_escape(void)
{
    host_feed(28);
}

int main(void)
{
    int i;

    init_math_tables();

    /* Direct math sanity. */
    host_check_math("mul", (u32)fix_mul(131072, 196608), 0x00060000u);
    host_check_math("div", (u32)fix_div(393216, 196608), 0x00020000u);
    host_check_math("sqrt2", (u32)fix_sqrt(131072), 0x00016a09u);
    host_check_math("sin1", (u32)fix_sin(65536), 0x0000d76bu);
    host_check_math("cos1", (u32)fix_cos(65536), 0x00008a51u);
    host_check_math("tan1", (u32)fix_tan(65536), 0x00018eb3u);
    host_check_math("atan1", (u32)fix_atan(65536), 0x0000c910u);
    host_check_math("asin05", (u32)fix_asin(32768), 0x0000860au);
    host_check_math("acos05", (u32)fix_acos(32768), 0x00010c16u);
    host_check_math("exp1", (u32)fix_exp(65536), 0x0002b7e2u);
    host_check_math("ln2", (u32)fix_ln(131072), 0x0000b172u);

    /* 1+2 */
    reset_all();
    host_type_digit(1); host_feed(3); host_type_digit(2); host_feed(12);
    host_check_re("1+2", 0x00030000u);
    host_check_im("1+2", 0x00000000u);
    host_check_status("1+2", 0);

    /* (1+2)*3 */
    reset_all();
    host_feed(21); host_type_digit(1); host_feed(3); host_type_digit(2);
    host_feed(22); host_feed(11); host_type_digit(3); host_feed(12);
    host_check_re("(1+2)*3", 0x00090000u);

    /* sin(1) */
    reset_all();
    host_func1(16, "1");
    host_check_re("sin(1)", 0x0000d76bu);

    /* 2i */
    reset_all();
    host_type_number("2"); host_feed(29); host_feed(12);
    host_check_re("2i", 0x00000000u);
    host_check_im("2i", 0x00020000u);

    /* (1+i)*(1-i) */
    reset_all();
    host_feed(21); host_type_number("1"); host_feed(3); host_feed(29);
    host_feed(22); host_feed(11);
    host_feed(21); host_type_number("1"); host_feed(7); host_feed(29);
    host_feed(22); host_feed(12);
    host_check_re("(1+i)*(1-i)", 0x00020000u);
    host_check_im("(1+i)*(1-i)", 0x00000000u);

    /* (1+i)/(1-i) = i */
    reset_all();
    host_feed(21); host_type_number("1"); host_feed(3); host_feed(29);
    host_feed(22); host_feed(15);
    host_feed(21); host_type_number("1"); host_feed(7); host_feed(29);
    host_feed(22); host_feed(12);
    host_check_re("(1+i)/(1-i)", 0x00000000u);
    host_check_im("(1+i)/(1-i)", 0x00010000u);

    /* 2(3+4) */
    reset_all();
    host_type_number("2"); host_feed(21); host_type_number("3"); host_feed(3);
    host_type_number("4"); host_feed(22); host_feed(12);
    host_check_re("2(3+4)", 0x000e0000u);

    /* asin(0.6) */
    reset_all();
    host_func1(24, "0.6");
    host_check_re("asin(0.6)", 0x0000a4bcu);

    /* cos(1), tan(1), exp(1), ln(2), sqrt(2), atan(1), acos(0.5) */
    reset_all(); host_func1(17, "1"); host_check_re("cos(1)", 0x00008a51u);
    reset_all(); host_func1(18, "1"); host_check_re("tan(1)", 0x00018eb3u);
    reset_all(); host_func1(19, "1"); host_check_re("exp(1)", 0x0002b7e2u);
    reset_all(); host_func1(20, "2"); host_check_re("ln(2)", 0x0000b172u);
    reset_all(); host_func1(23, "2"); host_check_re("sqrt(2)", 0x00016a09u);
    reset_all(); host_func1(26, "1"); host_check_re("atan(1)", 0x0000c910u);
    reset_all(); host_func1(25, "0.5"); host_check_re("acos(0.5)", 0x00010c16u);

    /* pi */
    reset_all(); host_feed(27); host_feed(12);
    host_check_re("pi", 0x0003243fu);

    /* decimals and unary minus and precedence */
    reset_all();
    host_type_number("1.5"); host_feed(3); host_type_number("2.25"); host_feed(12);
    host_check_re("1.5+2.25", 0x0003c000u);

    reset_all();
    host_feed(7); host_type_number("2"); host_feed(11); host_type_number("3");
    host_feed(12);
    host_check_re("-2*3", 0xfffa0000u);

    reset_all();
    host_type_number("2"); host_feed(3); host_type_number("3"); host_feed(11);
    host_type_number("4"); host_feed(12);
    host_check_re("2+3*4", 0x000e0000u);

    /* complex multiply, divide, implicit multiply with function */
    reset_all();
    host_feed(29); host_feed(11); host_feed(29); host_feed(12);
    host_check_re("i*i", 0xffff0000u);
    host_check_im("i*i", 0x00000000u);

    reset_all();
    host_type_number("1"); host_feed(15); host_feed(21);
    host_type_number("1"); host_feed(3); host_feed(29); host_feed(22);
    host_feed(12);
    host_check_re("1/(1+i)", 0x00008000u);
    host_check_im("1/(1+i)", 0xffff8000u);

    reset_all();
    host_type_number("2"); host_func1(16, "1");
    host_check_re("2sin(1)", 0x0001aed6u);

    /* divide-by-zero and sqrt(negative) errors */
    reset_all();
    host_type_number("1"); host_feed(15); host_type_number("0"); host_feed(12);
    host_check_status("1/0", 3);
    host_escape();
    host_check_status("1/0 after ESC", 0);

    reset_all();
    host_feed(23); host_feed(21); host_feed(7); host_type_number("1");
    host_feed(22); host_feed(12);
    host_check_status("sqrt(-1)", 3);
    host_escape();

    /* syntax and domain errors */
    reset_all(); host_feed(30); host_feed(12);
    host_check_status("x without =", 3); host_escape();

    reset_all();
    host_type_number("1"); host_feed(3); host_type_number("2"); host_feed(31);
    host_type_number("2"); host_feed(12);
    host_check_status("equation without x", 3); host_escape();

    reset_all();
    host_feed(30); host_feed(11); host_feed(29); host_feed(31);
    host_type_number("2"); host_feed(12);
    host_check_status("equation with i", 3); host_escape();

    reset_all();
    host_feed(21); host_type_number("1"); host_feed(3); host_type_number("2");
    host_feed(12);
    host_check_status("unmatched parenthesis", 3); host_escape();

    reset_all();
    host_type_number("1"); host_feed(14); host_feed(14); host_type_number("2");
    host_feed(12);
    host_check_status("two decimal points", 3); host_escape();

    reset_all();
    host_feed(16); host_type_number("2"); host_feed(12);
    host_check_status("sin without parenthesis", 3); host_escape();

    reset_all();
    host_func1(19, "1000");
    host_check_status("exp overflow", 3); host_escape();

    reset_all();
    host_feed(29); host_feed(11); host_type_number("1000"); host_feed(12);
    host_check_status("imag display overflow", 3); host_escape();

    /* equation form valid, then CALC without initial value */
    reset_all();
    host_feed(30); host_feed(11); host_feed(30); host_feed(7); host_type_number("2");
    host_feed(31); host_type_number("0"); host_feed(12);
    host_check_status("equation form wait", 1);
    host_feed(12);
    host_check_status("empty initial value", 3);
    host_escape();

    /* x*x - 2 = 0, initial 1.5 */
    reset_all();
    host_feed(30); host_feed(11); host_feed(30); host_feed(7); host_type_number("2");
    host_feed(31); host_type_number("0"); host_feed(12);
    host_check_status("x*x-2 wait", 1);
    host_type_number("1.5"); host_feed(12);
    host_check_re("x*x-2=0", 0x00016a0au);
    host_check_status("x*x-2=0", 0);

    /* exp(x) = 2, initial 0.5 */
    reset_all();
    host_feed(19); host_feed(21); host_feed(30); host_feed(22);
    host_feed(31); host_type_number("2"); host_feed(12);
    host_check_status("exp(x)=2 wait", 1);
    host_type_number("0.5"); host_feed(12);
    host_check_re_tol("exp(x)=2", 0x0000b172u, 64);
    host_check_status("exp(x)=2", 0);

    /* cubic x*x*x - x - 1 = 0, initial 1.5 */
    reset_all();
    host_feed(30); host_feed(11); host_feed(30); host_feed(11); host_feed(30);
    host_feed(7); host_feed(30); host_feed(7); host_type_number("1");
    host_feed(31); host_type_number("0"); host_feed(12);
    host_check_status("cubic wait", 1);
    host_type_number("1.5"); host_feed(12);
    host_check_re_tol("cubic", 0x00015321u, 64);
    host_check_status("cubic", 0);

    /* derivative zero: x*x - 5*x + 6 = 0 at 2.5 */
    reset_all();
    host_feed(30); host_feed(11); host_feed(30); host_feed(7);
    host_type_number("5"); host_feed(11); host_feed(30); host_feed(3);
    host_type_number("6"); host_feed(31); host_type_number("0"); host_feed(12);
    host_check_status("deriv zero wait", 1);
    host_type_number("2.5"); host_feed(12);
    host_check_re("derivative zero", 0x00028000u);
    host_check_status("derivative zero", 0);

    /* negative initial: x*x - 2 = 0, initial -1.5 */
    reset_all();
    host_feed(30); host_feed(11); host_feed(30); host_feed(7); host_type_number("2");
    host_feed(31); host_type_number("0"); host_feed(12);
    host_check_status("negative initial wait", 1);
    host_feed(7); host_type_number("1.5"); host_feed(12);
    host_check_re_tol("negative initial", 0xfffe95f6u, 64);
    host_check_status("negative initial", 0);

    /* non-convergent 50-iteration case: x*x*x - 2*x + 2 = 0 from 0 */
    reset_all();
    host_feed(30); host_feed(11); host_feed(30); host_feed(11); host_feed(30);
    host_feed(7); host_type_number("2"); host_feed(11); host_feed(30);
    host_feed(3); host_type_number("2"); host_feed(31); host_type_number("0");
    host_feed(12);
    host_check_status("nonconvergent wait", 1);
    host_type_number("0"); host_feed(12);
    host_check_status("nonconvergent", 0);

    /* arithmetic and number overflow / limits */
    reset_all();
    host_type_number("300"); host_feed(11); host_type_number("300"); host_feed(12);
    host_check_status("multiply overflow", 3); host_escape();

    reset_all();
    host_type_number("30000"); host_feed(3); host_type_number("30000"); host_feed(12);
    host_check_status("add overflow", 3); host_escape();

    reset_all();
    host_type_number("40000"); host_feed(12);
    host_check_status("number overflow", 3); host_escape();

    reset_all();
    for (i = 0; i < 10; i++)
        host_type_number("1");
    host_check_status("10 digits", 3); host_escape();

    reset_all();
    for (i = 0; i < 64; i++) {
        host_feed(29);
        host_feed(11);
    }
    host_check_status("128 tokens", 0);
    host_feed(29);
    host_check_status("129 tokens", 3);
    host_escape();

    printf("\nHost-only summary: %d failure(s)\n", host_failures);
    return host_failures ? 1 : 0;
}

/*
 * mips_calc.c
 * Freestanding C scientific-calculator program for the MIPS_Stage01 core.
 *
 * Rules for this program:
 *   - only base MIPS instructions are allowed (no q* extended instructions)
 *   - no integer multiplication or division operators in the C source
 *   - no floating point, no libc, no char/short accesses
 *
 * The fixed-point format is signed Q16.16.  Multiplication/division and every
 * transcendental function are implemented with integer add/sub/shift/compare
 * operations only.
 */

typedef unsigned int u32;
typedef signed int s32;
typedef unsigned long long u64;
typedef signed long long s64;

#define FIX_ONE       65536
#define FIX_PI        205887
#define FIX_HALF_PI   102944
#define FIX_TWO_PI    411775
#define FIX_LN2       45426
#define FIX_INV_LN2   94548
#define FIX_EXP_LIMIT 908520
#define FIX_SQRT_LIMIT 0x80000000u

static int g_err;

static s32 atan_q20[21];
static s32 recip[12];

static u32 abs_u32(s32 a)
{
    if (a < 0)
        return (u32)(~(u32)a + 1u);
    return (u32)a;
}

static u64 mul_u32(u32 a, u32 b)
{
    u64 r = 0;
    u64 aa = a;
    while (b != 0u) {
        if ((b & 1u) != 0u)
            r += aa;
        b >>= 1;
        aa <<= 1;
    }
    return r;
}

static u32 udiv32(u32 a, u32 b, u32 *rem)
{
    u32 q = 0;
    u64 r = 0;
    int i;
    for (i = 31; i >= 0; i--) {
        r = (r << 1) | (u64)((a >> i) & 1u);
        if (r >= (u64)b) {
            r -= (u64)b;
            q |= (1u << i);
        }
    }
    *rem = (u32)r;
    return q;
}

static s32 fix_mul(s32 a, s32 b)
{
    u32 ua, ub, mag;
    u64 p, r, lim;
    int neg;
    if ((a == 0) || (b == 0))
        return 0;
    neg = ((u32)a ^ (u32)b) >> 31;
    ua = abs_u32(a);
    ub = abs_u32(b);
    p = mul_u32(ua, ub);
    r = (p + 32768u) >> 16;
    lim = neg ? 0x80000000u : 0x7fffffffu;
    if (r > lim) {
        g_err = 1;
        if (neg)
            return (s32)0x80000000u;
        return 0x7fffffff;
    }
    mag = (u32)r;
    if (neg)
        return (s32)(~mag + 1u);
    return (s32)mag;
}

static s32 fix_div(s32 a, s32 b)
{
    u32 neg, ua, ub, qint, rem, frac, mag;
    u64 r;
    int i;
    if (b == 0) {
        g_err = 1;
        return 0;
    }
    neg = ((u32)a ^ (u32)b) >> 31;
    ua = abs_u32(a);
    ub = abs_u32(b);
    qint = udiv32(ua, ub, &rem);
    r = (u64)rem;
    frac = 0;
    for (i = 0; i < 16; i++) {
        r <<= 1;
        frac <<= 1;
        if (r >= (u64)ub) {
            r -= (u64)ub;
            frac |= 1u;
        }
    }
    if ((qint > 0x8000u) ||
        ((qint == 0x8000u) && ((neg == 0u) || (frac != 0u)))) {
        g_err = 1;
        if (neg)
            return (s32)0x80000000u;
        return 0x7fffffff;
    }
    mag = (qint << 16) | frac;
    if (neg)
        return (s32)(~mag + 1u);
    return (s32)mag;
}

static s32 fix_add(s32 a, s32 b)
{
    u32 ur;
    s32 r;
    ur = (u32)a + (u32)b;
    r = (s32)ur;
    if ((((u32)(a ^ b)) & 0x80000000u) == 0u) {
        if ((((u32)(a ^ r)) & 0x80000000u) != 0u) {
            g_err = 1;
            return (a < 0) ? (s32)0x80000000u : 0x7fffffff;
        }
    }
    return r;
}

static s32 fix_sub(s32 a, s32 b)
{
    u32 ur;
    s32 r;
    ur = (u32)a - (u32)b;
    r = (s32)ur;
    if ((((u32)(a ^ b)) & 0x80000000u) != 0u) {
        if ((((u32)(a ^ r)) & 0x80000000u) != 0u) {
            g_err = 1;
            return (a < 0) ? (s32)0x80000000u : 0x7fffffff;
        }
    }
    return r;
}

static s32 fix_neg(s32 a)
{
    if (a == (s32)0x80000000u) {
        g_err = 1;
        return (s32)0x80000000u;
    }
    return (s32)(~(u32)a + 1u);
}

static s32 fix_sqrt(s32 a)
{
    u64 op, res, one;
    if (a < 0) {
        g_err = 1;
        return 0;
    }
    if (a == 0)
        return 0;
    op = ((u64)(u32)a) << 16;
    res = 0;
    one = (u64)1 << 46;
    while (one > op)
        one >>= 2;
    while (one != 0) {
        if (op >= res + one) {
            op -= res + one;
            res = (res >> 1) + one;
        } else {
            res >>= 1;
        }
        one >>= 2;
    }
    return (s32)res;
}

static s32 cordic_atan(u32 x)
{
    s32 X, Y, Z, Xn, Yn, Zn;
    int i;
    X = 1048576;
    Y = (s32)(x << 4);
    Z = 0;
    for (i = 0; i < 21; i++) {
        if (Y > 0) {
            Xn = X + (Y >> i);
            Yn = Y - (X >> i);
            Zn = Z + atan_q20[i];
        } else if (Y < 0) {
            Xn = X - (Y >> i);
            Yn = Y + (X >> i);
            Zn = Z - atan_q20[i];
        } else {
            Xn = X;
            Yn = Y;
            Zn = Z;
        }
        X = Xn;
        Y = Yn;
        Z = Zn;
    }
    return (Z + 8) >> 4;
}

static s32 fix_atan(s32 a)
{
    u32 ua;
    s32 ang, num, den, inv;
    if (a == 0)
        return 0;
    ua = abs_u32(a);
    if (ua <= (u32)FIX_ONE) {
        ang = cordic_atan(ua);
    } else if (ua == 0x80000000u) {
        ang = FIX_HALF_PI;
    } else if (ua >= 0x7fffff00u) {
        ang = FIX_HALF_PI;
    } else {
        num = FIX_ONE;
        den = (s32)ua;
        inv = fix_div(num, den);
        ang = FIX_HALF_PI - cordic_atan((u32)inv);
    }
    if (a < 0)
        return -ang;
    return ang;
}

static void fix_sincos(s32 angle, s32 *s, s32 *c)
{
    u32 mag, rem, q;
    s32 r, X, Y, Z, Xn, Yn, Zn;
    s32 co, si;
    int flip, neg, i;
    mag = abs_u32(angle);
    q = udiv32(mag, (u32)FIX_TWO_PI, &rem);
    neg = (angle < 0) ? 1 : 0;
    if (neg == 0) {
        if (rem > 205887u)
            r = (s32)rem - FIX_TWO_PI;
        else
            r = (s32)rem;
    } else {
        if (rem > 205887u)
            r = FIX_TWO_PI - (s32)rem;
        else
            r = -(s32)rem;
    }
    flip = 0;
    if (r > FIX_HALF_PI) {
        r = fix_sub(r, FIX_PI);
        flip = 1;
    } else if (r < -FIX_HALF_PI) {
        r = fix_add(r, FIX_PI);
        flip = 1;
    }
    Z = (s32)((u32)r << 4);
    X = 636751;
    Y = 0;
    for (i = 0; i < 21; i++) {
        if (Z >= 0) {
            Xn = X - (Y >> i);
            Yn = Y + (X >> i);
            Zn = Z - atan_q20[i];
        } else {
            Xn = X + (Y >> i);
            Yn = Y - (X >> i);
            Zn = Z + atan_q20[i];
        }
        X = Xn;
        Y = Yn;
        Z = Zn;
    }
    co = (X + 8) >> 4;
    si = (Y + 8) >> 4;
    if (flip != 0) {
        co = -co;
        si = -si;
    }
    *c = co;
    *s = si;
    (void)q;
}

static s32 fix_sin(s32 a)
{
    s32 s, c;
    fix_sincos(a, &s, &c);
    return s;
}

static s32 fix_cos(s32 a)
{
    s32 s, c;
    fix_sincos(a, &s, &c);
    return c;
}

static s32 fix_tan(s32 a)
{
    s32 s, c;
    fix_sincos(a, &s, &c);
    if (c == 0) {
        g_err = 1;
        return (s >= 0) ? 0x7fffffff : (s32)0x80000000u;
    }
    return fix_div(s, c);
}

static s32 fix_exp(s32 x)
{
    u32 mag, rem, q, nabs;
    s32 n, nln2, r, sum, term, v;
    u64 w;
    int neg, i;
    if (x > FIX_EXP_LIMIT) {
        g_err = 1;
        return 0x7fffffff;
    }
    if (x < -FIX_EXP_LIMIT)
        return 0;
    neg = (x < 0) ? 1 : 0;
    mag = abs_u32(x);
    q = udiv32(mag, (u32)FIX_LN2, &rem);
    nabs = q;
    if (rem >= 22713u)
        nabs += 1u;
    n = neg ? -(s32)nabs : (s32)nabs;
    nln2 = fix_mul((s32)((u32)n << 16), FIX_LN2);
    r = fix_sub(x, nln2);
    sum = FIX_ONE;
    term = FIX_ONE;
    for (i = 1; i <= 8; i++) {
        term = fix_mul(term, r);
        term = fix_mul(term, recip[i]);
        sum = fix_add(sum, term);
    }
    w = (u64)(u32)sum;
    if (n >= 0) {
        for (i = 0; i < n; i++) {
            if (w > 2147483647u) {
                g_err = 1;
                return 0x7fffffff;
            }
            w <<= 1;
        }
    } else {
        for (i = 0; i < -n; i++)
            w >>= 1;
    }
    if (w > 2147483647u) {
        g_err = 1;
        return 0x7fffffff;
    }
    v = (s32)w;
    return v;
}

static s32 fix_ln(s32 x)
{
    u32 u;
    s32 m, z, z2, pwr, sum, lnm, kln2;
    int p, k;
    if (x <= 0) {
        g_err = 1;
        return 0;
    }
    u = (u32)x;
    p = 31;
    while ((u & 0x80000000u) == 0u) {
        u <<= 1;
        p--;
    }
    k = p - 16;
    if (k >= 0)
        m = (s32)((u32)x >> k);
    else
        m = (s32)((u32)x << (-k));
    z = fix_div(m - FIX_ONE, m + FIX_ONE);
    z2 = fix_mul(z, z);
    sum = z;
    pwr = z;
    pwr = fix_mul(pwr, z2);
    sum = fix_add(sum, fix_mul(pwr, recip[3]));
    pwr = fix_mul(pwr, z2);
    sum = fix_add(sum, fix_mul(pwr, recip[5]));
    pwr = fix_mul(pwr, z2);
    sum = fix_add(sum, fix_mul(pwr, recip[7]));
    pwr = fix_mul(pwr, z2);
    sum = fix_add(sum, fix_mul(pwr, recip[9]));
    pwr = fix_mul(pwr, z2);
    sum = fix_add(sum, fix_mul(pwr, recip[11]));
    lnm = fix_add(sum, sum);
    kln2 = fix_mul((s32)((u32)k << 16), FIX_LN2);
    return fix_add(lnm, kln2);
}

static s32 fix_asin(s32 a)
{
    s32 x2, t, root, q;
    if ((a > FIX_ONE) || (a < -FIX_ONE)) {
        g_err = 1;
        return 0;
    }
    if (a == FIX_ONE)
        return FIX_HALF_PI;
    if (a == -FIX_ONE)
        return -FIX_HALF_PI;
    x2 = fix_mul(a, a);
    t = fix_sub(FIX_ONE, x2);
    if (t < 0)
        t = 0;
    root = fix_sqrt(t);
    if (root == 0)
        return (a < 0) ? -FIX_HALF_PI : FIX_HALF_PI;
    q = fix_div(a, root);
    return fix_atan(q);
}

static s32 fix_acos(s32 a)
{
    return fix_sub(FIX_HALF_PI, fix_asin(a));
}

static void init_math_tables(void)
{
    atan_q20[0]  = 823550;
    atan_q20[1]  = 486170;
    atan_q20[2]  = 256879;
    atan_q20[3]  = 130396;
    atan_q20[4]  = 65451;
    atan_q20[5]  = 32757;
    atan_q20[6]  = 16383;
    atan_q20[7]  = 8192;
    atan_q20[8]  = 4096;
    atan_q20[9]  = 2048;
    atan_q20[10] = 1024;
    atan_q20[11] = 512;
    atan_q20[12] = 256;
    atan_q20[13] = 128;
    atan_q20[14] = 64;
    atan_q20[15] = 32;
    atan_q20[16] = 16;
    atan_q20[17] = 8;
    atan_q20[18] = 4;
    atan_q20[19] = 2;
    atan_q20[20] = 1;

    recip[0]  = 0;
    recip[1]  = 65536;
    recip[2]  = 32768;
    recip[3]  = 21845;
    recip[4]  = 16384;
    recip[5]  = 13107;
    recip[6]  = 10923;
    recip[7]  = 9362;
    recip[8]  = 8192;
    recip[9]  = 7282;
    recip[10] = 6554;
    recip[11] = 5958;
}

/* ==========================================================================
 * Calculator state and memory
 * ========================================================================== */

#define TOK_NUM     0
#define TOK_PI      1
#define TOK_I       2
#define TOK_X       3
#define TOK_ADD     4
#define TOK_SUB     5
#define TOK_MUL     6
#define TOK_DIV     7
#define TOK_NEG     8
#define TOK_SIN     9
#define TOK_COS     10
#define TOK_TAN     11
#define TOK_EXP     12
#define TOK_LN      13
#define TOK_SQRT    14
#define TOK_ASIN    15
#define TOK_ACOS    16
#define TOK_ATAN    17
#define TOK_LPAREN  18
#define TOK_RPAREN  19
#define TOK_EQ      20

#define MAX_TOKENS  128
#define MAX_RPN     256
#define MAX_VSTACK  64

#define ST_INPUT    0
#define ST_INIT     1
#define ST_ERROR    2
#define ST_READY    3

#define KEY_CALC    12
#define KEY_ESC     28

#define NEWTON_H    0x00000100
#define NEWTON_TOL  16

static int tok_type[MAX_TOKENS];
static s32 tok_val[MAX_TOKENS];
static int tok_count;

static int rpn_type[MAX_RPN];
static s32 rpn_val[MAX_RPN];
static int rpn_count;

static int op_stack[MAX_TOKENS];
static int op_sp;

static int p_pos;
static int p_expect;
static int p_func_wait;
static int p_eq_seen;
static int p_saw_x;
static int p_saw_i;
static int p_paren;
static int p_error;
static int parsed_is_eq;

static int calc_state;
static s32 out_re;
static s32 out_im;
static int out_status;

static int num_active;
static int num_seen_dot;
static int num_has_digit;
static int num_digit_count;
static int num_frac_count;
static int lex_bad;
static int init_neg;
static s32 num_mantissa;

static s32 eval_x;
static s32 vst_re[MAX_VSTACK];
static s32 vst_im[MAX_VSTACK];
static int vsp;

#ifndef HOST_TEST
#define IO_BASE       0xFFFF0000u
#define IO_KEY_STATUS (*(volatile u32 *)(IO_BASE + 0u))
#define IO_KEY_DATA   (*(volatile u32 *)(IO_BASE + 4u))
#define IO_KEY_CTRL   (*(volatile u32 *)(IO_BASE + 0x0Cu))
#define IO_OUT_REAL   (*(volatile u32 *)(IO_BASE + 0x10u))
#define IO_OUT_IMAG   (*(volatile u32 *)(IO_BASE + 0x14u))
#define IO_OUT_STATUS (*(volatile u32 *)(IO_BASE + 0x18u))

static int hw_key_available(void)
{
    return ((IO_KEY_STATUS & 1u) != 0u) ? 1 : 0;
}

static int hw_key_read(void)
{
    return (int)(IO_KEY_DATA & 31u);
}
#endif

static void hw_key_flush(void)
{
#ifndef HOST_TEST
    IO_KEY_CTRL = 1u;
#endif
}

static void set_status(int st)
{
    out_status = st & 3;
#ifndef HOST_TEST
    IO_OUT_STATUS = (u32)(st & 3);
#endif
}

static void put_result(s32 re, s32 im, int st)
{
    out_re = re;
    out_im = im;
    out_status = st & 3;
#ifndef HOST_TEST
    IO_OUT_REAL = (u32)re;
    IO_OUT_IMAG = (u32)im;
    IO_OUT_STATUS = (u32)(st & 3);
#endif
}

static void num_reset(void)
{
    num_active = 0;
    num_seen_dot = 0;
    num_has_digit = 0;
    num_digit_count = 0;
    num_frac_count = 0;
    num_mantissa = 0;
}

static void clear_input(void)
{
    tok_count = 0;
    rpn_count = 0;
    lex_bad = 0;
    init_neg = 0;
    num_reset();
}

static void enter_error(void)
{
    g_err = 1;
    calc_state = ST_ERROR;
    set_status(3);
}

static int imag_display_ok(s32 im)
{
    if (im < -8388608)
        return 0;
    if (im > 8388607)
        return 0;
    return 1;
}

static void reset_all(void)
{
    clear_input();
    calc_state = ST_INPUT;
    parsed_is_eq = 0;
    g_err = 0;
    put_result(0, 0, 0);
    hw_key_flush();
}

static void enter_init_state(void)
{
    calc_state = ST_INIT;
    set_status(1);
    num_reset();
    lex_bad = 0;
    init_neg = 0;
    g_err = 0;
}

static int append_token(int t, s32 v)
{
    if (tok_count >= MAX_TOKENS)
        return 0;
    tok_type[tok_count] = t;
    tok_val[tok_count] = v;
    tok_count++;
    return 1;
}

static int handle_digit(int d)
{
    if (num_active) {
        if (num_digit_count >= 9)
            return 0;
        num_mantissa = (num_mantissa << 3) + (num_mantissa << 1) + d;
        num_digit_count++;
        num_has_digit = 1;
        if (num_seen_dot)
            num_frac_count++;
    } else {
        num_active = 1;
        num_seen_dot = 0;
        num_has_digit = 1;
        num_digit_count = 1;
        num_frac_count = 0;
        num_mantissa = d;
    }
    return 1;
}

static void handle_dot(void)
{
    if (!num_active) {
        num_active = 1;
        num_seen_dot = 1;
        num_has_digit = 0;
        num_digit_count = 0;
        num_frac_count = 0;
        num_mantissa = 0;
    } else if (!num_seen_dot) {
        num_seen_dot = 1;
    } else {
        lex_bad = 1;
    }
}

static int finalize_number(s32 *value)
{
    u32 p;
    s32 v;
    int i;
    if (!num_active)
        return 0;
    if (!num_has_digit) {
        lex_bad = 1;
        num_reset();
        return 0;
    }
    p = 1;
    for (i = 0; i < num_frac_count; i++)
        p = (p << 3) + (p << 1);
    g_err = 0;
    v = fix_div(num_mantissa, (s32)p);
    if (g_err) {
        num_reset();
        return 0;
    }
    *value = v;
    num_reset();
    return 1;
}

static int map_key(int id, int *arg)
{
    if ((id >= 0) && (id <= 2)) {
        *arg = id + 1;
        return 0;
    }
    if (id == 3) {
        *arg = TOK_ADD;
        return 4;
    }
    if ((id >= 4) && (id <= 6)) {
        *arg = id;
        return 0;
    }
    if (id == 7) {
        *arg = TOK_SUB;
        return 4;
    }
    if ((id >= 8) && (id <= 10)) {
        *arg = id - 1;
        return 0;
    }
    if (id == 11) {
        *arg = TOK_MUL;
        return 4;
    }
    if (id == KEY_CALC)
        return 2;
    if (id == 13) {
        *arg = 0;
        return 0;
    }
    if (id == 14)
        return 1;
    if (id == 15) {
        *arg = TOK_DIV;
        return 4;
    }
    if ((id >= 16) && (id <= 20)) {
        *arg = TOK_SIN + (id - 16);
        return 4;
    }
    if (id == 21) {
        *arg = TOK_LPAREN;
        return 4;
    }
    if (id == 22) {
        *arg = TOK_RPAREN;
        return 4;
    }
    if (id == 23) {
        *arg = TOK_SQRT;
        return 4;
    }
    if (id == 24) {
        *arg = TOK_ASIN;
        return 4;
    }
    if (id == 25) {
        *arg = TOK_ACOS;
        return 4;
    }
    if (id == 26) {
        *arg = TOK_ATAN;
        return 4;
    }
    if (id == 27) {
        *arg = TOK_PI;
        return 4;
    }
    if (id == KEY_ESC)
        return 3;
    if (id == 29) {
        *arg = TOK_I;
        return 4;
    }
    if (id == 30) {
        *arg = TOK_X;
        return 4;
    }
    if (id == 31) {
        *arg = TOK_EQ;
        return 4;
    }
    return -1;
}

/* ==========================================================================
 * Infix to postfix (shunting-yard)
 * ========================================================================== */

static int is_func_type(int t)
{
    return (t >= TOK_SIN) && (t <= TOK_ATAN);
}

static int is_real_op_type(int t)
{
    return (t == TOK_ADD) || (t == TOK_SUB) || (t == TOK_MUL) ||
           (t == TOK_DIV) || (t == TOK_NEG);
}

static int is_value_type(int t)
{
    return (t == TOK_NUM) || (t == TOK_PI) || (t == TOK_I) || (t == TOK_X);
}

static int is_operand_start(int t)
{
    return is_value_type(t) || (t == TOK_LPAREN) || is_func_type(t);
}

static int prec_of(int t)
{
    if ((t == TOK_ADD) || (t == TOK_SUB))
        return 1;
    if ((t == TOK_MUL) || (t == TOK_DIV))
        return 2;
    if (t == TOK_NEG)
        return 3;
    return 0;
}

static int p_emit(int t, s32 v)
{
    if (rpn_count >= MAX_RPN) {
        p_error = 1;
        return 0;
    }
    rpn_type[rpn_count] = t;
    rpn_val[rpn_count] = v;
    rpn_count++;
    return 1;
}

static int p_pop_emit(void)
{
    if (op_sp <= 0) {
        p_error = 1;
        return 0;
    }
    op_sp--;
    return p_emit(op_stack[op_sp], 0);
}

static int p_push_operator(int op, int prec, int left)
{
    int top;
    int tp;
    while (op_sp > 0) {
        top = op_stack[op_sp - 1];
        if (!is_real_op_type(top))
            break;
        tp = prec_of(top);
        if ((tp > prec) || ((tp == prec) && (left != 0))) {
            if (!p_pop_emit())
                return 0;
        } else {
            break;
        }
    }
    if (op_sp >= MAX_TOKENS) {
        p_error = 1;
        return 0;
    }
    op_stack[op_sp] = op;
    op_sp++;
    return 1;
}

static int p_flush_all(void)
{
    while (op_sp > 0) {
        if (!is_real_op_type(op_stack[op_sp - 1])) {
            p_error = 1;
            return 0;
        }
        if (!p_pop_emit())
            return 0;
    }
    return 1;
}

static int parse_tokens(void)
{
    int t;
    int f;
    p_pos = 0;
    op_sp = 0;
    rpn_count = 0;
    p_expect = 1;
    p_func_wait = 0;
    p_eq_seen = 0;
    p_saw_x = 0;
    p_saw_i = 0;
    p_paren = 0;
    p_error = 0;
    parsed_is_eq = 0;

    while (p_pos < tok_count) {
        t = tok_type[p_pos];

        if (p_func_wait) {
            if (t != TOK_LPAREN) {
                p_error = 1;
                return 0;
            }
            if (op_sp >= MAX_TOKENS) {
                p_error = 1;
                return 0;
            }
            op_stack[op_sp] = TOK_LPAREN;
            op_sp++;
            p_func_wait = 0;
            p_paren++;
            p_expect = 1;
            p_pos++;
            continue;
        }

        if ((p_expect == 0) && is_operand_start(t)) {
            if (!p_push_operator(TOK_MUL, 2, 1))
                return 0;
            p_expect = 1;
            continue;
        }

        if (is_func_type(t)) {
            if (op_sp >= MAX_TOKENS) {
                p_error = 1;
                return 0;
            }
            op_stack[op_sp] = t;
            op_sp++;
            p_func_wait = 1;
            p_expect = 1;
            p_pos++;
            continue;
        }

        if (is_value_type(t)) {
            if (!p_emit(t, (t == TOK_NUM) ? tok_val[p_pos] : 0))
                return 0;
            if (t == TOK_X)
                p_saw_x = 1;
            if (t == TOK_I)
                p_saw_i = 1;
            p_expect = 0;
            p_pos++;
            continue;
        }

        if (t == TOK_LPAREN) {
            if (op_sp >= MAX_TOKENS) {
                p_error = 1;
                return 0;
            }
            op_stack[op_sp] = TOK_LPAREN;
            op_sp++;
            p_paren++;
            p_expect = 1;
            p_pos++;
            continue;
        }

        if (t == TOK_RPAREN) {
            if ((p_expect != 0) || (p_func_wait != 0) || (p_paren == 0)) {
                p_error = 1;
                return 0;
            }
            while (op_sp > 0) {
                t = op_stack[op_sp - 1];
                if (t == TOK_LPAREN)
                    break;
                if (!is_real_op_type(t)) {
                    p_error = 1;
                    return 0;
                }
                if (!p_pop_emit())
                    return 0;
            }
            if (op_sp <= 0) {
                p_error = 1;
                return 0;
            }
            op_sp--;
            p_paren--;
            if ((op_sp > 0) && is_func_type(op_stack[op_sp - 1])) {
                f = op_stack[op_sp - 1];
                op_sp--;
                if (!p_emit(f, 0))
                    return 0;
            }
            p_expect = 0;
            p_pos++;
            continue;
        }

        if (t == TOK_EQ) {
            if ((p_expect != 0) || (p_func_wait != 0) ||
                (p_paren != 0) || (p_eq_seen != 0)) {
                p_error = 1;
                return 0;
            }
            if (!p_flush_all())
                return 0;
            p_eq_seen = 1;
            p_expect = 1;
            p_pos++;
            continue;
        }

        if ((t == TOK_ADD) || (t == TOK_SUB) || (t == TOK_MUL) ||
            (t == TOK_DIV)) {
            if (p_expect != 0) {
                if (t == TOK_SUB) {
                    if (!p_push_operator(TOK_NEG, 3, 0))
                        return 0;
                    p_expect = 1;
                    p_pos++;
                    continue;
                }
                p_error = 1;
                return 0;
            }
            if (!p_push_operator(t, prec_of(t), 1))
                return 0;
            p_expect = 1;
            p_pos++;
            continue;
        }

        p_error = 1;
        return 0;
    }

    if (!p_flush_all())
        return 0;
    if ((p_expect != 0) || (p_func_wait != 0) || (p_paren != 0)) {
        p_error = 1;
        return 0;
    }
    if (p_eq_seen != 0) {
        if ((p_saw_x == 0) || (p_saw_i != 0)) {
            p_error = 1;
            return 0;
        }
        if (!p_emit(TOK_SUB, 0))
            return 0;
        parsed_is_eq = 1;
    } else {
        if (p_saw_x != 0) {
            p_error = 1;
            return 0;
        }
        parsed_is_eq = 0;
    }
    return 1;
}

/* ==========================================================================
 * RPN evaluator (complex values)
 * ========================================================================== */

static int eval_rpn(s32 x, s32 *result_re, s32 *result_im)
{
    int i;
    int t;
    s32 lre, lim, rre, rim;
    s32 p1, p2, p3, p4, re, im, den, num_re, num_im;
    eval_x = x;
    vsp = 0;

    for (i = 0; i < rpn_count; i++) {
        t = rpn_type[i];

        if (t == TOK_NUM) {
            if (vsp >= MAX_VSTACK) {
                g_err = 1;
                return 0;
            }
            vst_re[vsp] = rpn_val[i];
            vst_im[vsp] = 0;
            vsp++;
        } else if (t == TOK_PI) {
            if (vsp >= MAX_VSTACK) {
                g_err = 1;
                return 0;
            }
            vst_re[vsp] = FIX_PI;
            vst_im[vsp] = 0;
            vsp++;
        } else if (t == TOK_I) {
            if (vsp >= MAX_VSTACK) {
                g_err = 1;
                return 0;
            }
            vst_re[vsp] = 0;
            vst_im[vsp] = FIX_ONE;
            vsp++;
        } else if (t == TOK_X) {
            if (vsp >= MAX_VSTACK) {
                g_err = 1;
                return 0;
            }
            vst_re[vsp] = eval_x;
            vst_im[vsp] = 0;
            vsp++;
        } else if ((t == TOK_ADD) || (t == TOK_SUB)) {
            if (vsp < 2) {
                g_err = 1;
                return 0;
            }
            lre = vst_re[vsp - 2];
            lim = vst_im[vsp - 2];
            rre = vst_re[vsp - 1];
            rim = vst_im[vsp - 1];
            if (t == TOK_ADD) {
                re = fix_add(lre, rre);
                im = fix_add(lim, rim);
            } else {
                re = fix_sub(lre, rre);
                im = fix_sub(lim, rim);
            }
            vst_re[vsp - 2] = re;
            vst_im[vsp - 2] = im;
            vsp--;
        } else if (t == TOK_NEG) {
            if (vsp < 1) {
                g_err = 1;
                return 0;
            }
            re = fix_neg(vst_re[vsp - 1]);
            im = fix_neg(vst_im[vsp - 1]);
            vst_re[vsp - 1] = re;
            vst_im[vsp - 1] = im;
        } else if (t == TOK_MUL) {
            if (vsp < 2) {
                g_err = 1;
                return 0;
            }
            lre = vst_re[vsp - 2];
            lim = vst_im[vsp - 2];
            rre = vst_re[vsp - 1];
            rim = vst_im[vsp - 1];
            p1 = fix_mul(lre, rre);
            p2 = fix_mul(lim, rim);
            re = fix_sub(p1, p2);
            p3 = fix_mul(lre, rim);
            p4 = fix_mul(lim, rre);
            im = fix_add(p3, p4);
            vst_re[vsp - 2] = re;
            vst_im[vsp - 2] = im;
            vsp--;
        } else if (t == TOK_DIV) {
            if (vsp < 2) {
                g_err = 1;
                return 0;
            }
            lre = vst_re[vsp - 2];
            lim = vst_im[vsp - 2];
            rre = vst_re[vsp - 1];
            rim = vst_im[vsp - 1];
            den = fix_add(fix_mul(rre, rre), fix_mul(rim, rim));
            num_re = fix_add(fix_mul(lre, rre), fix_mul(lim, rim));
            num_im = fix_sub(fix_mul(lim, rre), fix_mul(lre, rim));
            re = fix_div(num_re, den);
            im = fix_div(num_im, den);
            vst_re[vsp - 2] = re;
            vst_im[vsp - 2] = im;
            vsp--;
        } else if (is_func_type(t)) {
            if (vsp < 1) {
                g_err = 1;
                return 0;
            }
            if (vst_im[vsp - 1] != 0) {
                g_err = 1;
                return 0;
            }
            if (t == TOK_SIN)
                re = fix_sin(vst_re[vsp - 1]);
            else if (t == TOK_COS)
                re = fix_cos(vst_re[vsp - 1]);
            else if (t == TOK_TAN)
                re = fix_tan(vst_re[vsp - 1]);
            else if (t == TOK_EXP)
                re = fix_exp(vst_re[vsp - 1]);
            else if (t == TOK_LN)
                re = fix_ln(vst_re[vsp - 1]);
            else if (t == TOK_SQRT)
                re = fix_sqrt(vst_re[vsp - 1]);
            else if (t == TOK_ASIN)
                re = fix_asin(vst_re[vsp - 1]);
            else if (t == TOK_ACOS)
                re = fix_acos(vst_re[vsp - 1]);
            else if (t == TOK_ATAN)
                re = fix_atan(vst_re[vsp - 1]);
            else {
                g_err = 1;
                return 0;
            }
            vst_re[vsp - 1] = re;
            vst_im[vsp - 1] = 0;
        } else {
            g_err = 1;
            return 0;
        }

        if (g_err != 0)
            return 0;
    }

    if (vsp != 1) {
        g_err = 1;
        return 0;
    }
    *result_re = vst_re[0];
    *result_im = vst_im[0];
    return 1;
}

/* ==========================================================================
 * Newton equation solver
 * ========================================================================== */

static void solve_equation(s32 x0)
{
    s32 x, xp, xm, f0, fp, fm, diff, deriv, delta, xnew;
    s32 re, im;
    int iter;

    x = x0;
    put_result(x, 0, 2);

    for (iter = 0; iter < 50; iter++) {
        g_err = 0;
        if (!eval_rpn(x, &re, &im)) {
            enter_error();
            return;
        }
        if (im != 0) {
            enter_error();
            return;
        }
        f0 = re;

        xp = fix_add(x, NEWTON_H);
        if (g_err != 0) {
            enter_error();
            return;
        }
        g_err = 0;
        if (!eval_rpn(xp, &re, &im)) {
            enter_error();
            return;
        }
        if (im != 0) {
            enter_error();
            return;
        }
        fp = re;

        xm = fix_sub(x, NEWTON_H);
        if (g_err != 0) {
            enter_error();
            return;
        }
        g_err = 0;
        if (!eval_rpn(xm, &re, &im)) {
            enter_error();
            return;
        }
        if (im != 0) {
            enter_error();
            return;
        }
        fm = re;

        diff = fix_sub(fp, fm);
        if (g_err != 0) {
            enter_error();
            return;
        }
        deriv = fix_div(diff, 0x200);
        if (g_err != 0) {
            enter_error();
            return;
        }
        if (deriv == 0) {
            put_result(x, 0, 0);
            calc_state = ST_READY;
            return;
        }

        delta = fix_div(f0, deriv);
        if (g_err != 0) {
            enter_error();
            return;
        }
        xnew = fix_sub(x, delta);
        if (g_err != 0) {
            enter_error();
            return;
        }

        put_result(xnew, 0, 2);

        if ((delta >= -NEWTON_TOL) && (delta <= NEWTON_TOL)) {
            put_result(xnew, 0, 0);
            calc_state = ST_READY;
            return;
        }
        if (iter == 49) {
            put_result(xnew, 0, 0);
            calc_state = ST_READY;
            return;
        }
        x = xnew;
    }

    put_result(x, 0, 0);
    calc_state = ST_READY;
}

static void parse_and_run(void)
{
    s32 re, im;

    if (!parse_tokens()) {
        enter_error();
        return;
    }
    if (parsed_is_eq != 0) {
        enter_init_state();
        return;
    }

    set_status(1);
    g_err = 0;
    if (!eval_rpn(0, &re, &im)) {
        enter_error();
        return;
    }
    if (!imag_display_ok(im)) {
        enter_error();
        return;
    }
    put_result(re, im, 0);
    calc_state = ST_READY;
}

/* ==========================================================================
 * Key handling state machine
 * ========================================================================== */

static void process_init_key(int id)
{
    int kind, arg;
    s32 v;
    kind = map_key(id, &arg);
    if (kind < 0)
        return;

    if (kind == 0) {
        if (!handle_digit(arg))
            enter_error();
        return;
    }
    if (kind == 1) {
        handle_dot();
        return;
    }
    if (kind == 4) {
        if (arg == TOK_SUB) {
            if ((num_active == 0) && (num_has_digit == 0) &&
                (num_seen_dot == 0) && (init_neg == 0))
                init_neg = 1;
            else
                lex_bad = 1;
        }
        return;
    }
    if (kind == 2) {
        if ((lex_bad != 0) || (num_active == 0) || (num_has_digit == 0)) {
            enter_error();
            return;
        }
        g_err = 0;
        if (!finalize_number(&v)) {
            enter_error();
            return;
        }
        if (init_neg != 0) {
            v = fix_neg(v);
            if (g_err != 0) {
                enter_error();
                return;
            }
        }
        solve_equation(v);
        return;
    }
}

static void process_input_key(int id)
{
    int kind, arg;
    int ok;
    s32 v;
    kind = map_key(id, &arg);
    if (kind < 0)
        return;

    if (kind == 0) {
        if (!handle_digit(arg))
            enter_error();
        return;
    }
    if (kind == 1) {
        handle_dot();
        return;
    }
    if (kind == 2) {
        if (num_active != 0) {
            g_err = 0;
            ok = finalize_number(&v);
            if (g_err != 0) {
                enter_error();
                return;
            }
            if (ok != 0) {
                if (!append_token(TOK_NUM, v)) {
                    enter_error();
                    return;
                }
            }
        }
        if (lex_bad != 0) {
            enter_error();
            return;
        }
        parse_and_run();
        return;
    }
    if (kind == 4) {
        if (num_active != 0) {
            g_err = 0;
            ok = finalize_number(&v);
            if (g_err != 0) {
                enter_error();
                return;
            }
            if (ok != 0) {
                if (!append_token(TOK_NUM, v)) {
                    enter_error();
                    return;
                }
            }
        }
        if (!append_token(arg, 0)) {
            enter_error();
            return;
        }
        return;
    }
}

static void calc_handle_key(int id)
{
    if (id == KEY_ESC) {
        reset_all();
        return;
    }
    if ((id < 0) || (id > 31))
        return;
    if (calc_state == ST_ERROR)
        return;

    if (calc_state == ST_READY) {
        if (id == KEY_CALC)
            return;
        clear_input();
        calc_state = ST_INPUT;
    }

    if (calc_state == ST_INIT) {
        process_init_key(id);
        return;
    }

    process_input_key(id);
}

#ifndef HOST_TEST
int main(void)
{
    init_math_tables();
    reset_all();
    for (;;) {
        while (!hw_key_available()) {
        }
        calc_handle_key(hw_key_read());
    }
}
#endif

/* Host-only tests live in host_calc_test.c. */


/*
 /  ███████╗██╗░░░░░░█████╗░███╗░░░███╗██████╗░██╗░░██╗
 /  ██╔════╝██║░░░░░██╔══██╗████╗░████║╚════██╗██║░░██║
 /  █████╗░░██║░░░░░███████║██╔████╔██║░█████╔╝███████║
 /  ██╔══╝░░██║░░░░░██╔══██║██║╚██╔╝██║░╚═══██╗██╔══██║
 /  ██║░░░░░███████╗██║░░██║██║░╚═╝░██║██████╔╝██║░░██║
 /  ╚═╝░░░░░╚══════╝╚═╝░░╚═╝╚═╝░░░░░╚═╝╚═════╝░╚═╝░░╚═╝
 /
 /  THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 /  WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 /  MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
 /  ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 /  WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
 /  ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR
 /  IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 /
 /  Tested on:  Houdini 20.5
 /              Houdini 21.0
 /              Houdini 22.0
 /
 /  Title:      FLAM3H™. SideFX Houdini FLAM3: 2D
 /  Author:     Alessandro Nardini
 /  date:       December 2025, Last revised December 2026
 /  License:    GPL
 /  Copyright:  2021, © F stands for liFe ( made in Italy )
 /
 /  info:       Based on the original: "The Fractal Flame Algorithm"
 /  Authors:    Scott Draves, Erik Reckase
 /
 /  Paper:      https://flam3.com/flame_draves.pdf
 /  Date:       September 2003, Last revised November 2008
 /
 /  Github:     https://github.com/scottdraves/flam3
 /  Date:       December 2002, Last revised May 2015
 /
 /  Name:       CL FLAM3 "OPENCL" (From the CVEX code base as a starting point)
 /
 /  Comment:    OpenCL FLAM3
 /
 /              To take advantage of GPU parallelism, most, if not all, variations have been adapted to be GPU-friendly.
 /              Where possible, they have been made branchless and include both a ground-truth implementation 
 /              and a performance-oriented variant that relies exclusively on OpenCL `native_*()` functions.
 /              Many mathematical blocks have also been rewritten using lighter-weight approximations better suited to GPU execution.
 /
 /              A kernels specialization mode is also provided, 
 /              stripping away almost all unnecessary code and retaining only 
 /              the functionality and execution paths required by the current configuration.
*/


/* For now we are compiling using: -cl-fast-relaxed-math
 / so the USE_NATIVE wont make much difference as the compiler will optimize aggressively anyway.
*/


// The following have been added as OpenCL compiler options flags in Houdini and can be toggled on/off for testing and performance/accuracy tradeoffs.
/*
#ifndef USE_FMA
    #define USE_FMA         // Enable fused multiply-add if desired
#endif
#ifndef USE_NATIVE
    #define USE_NATIVE      // Enable OpenCL native trascendental functions (implementation-dependent and device-specific in their accuracy and performance characteristics)
#endif
#ifndef USE_RNG_X128
    #define USE_RNG_X128    // Enable RNG x128 random number generator instead of x64 (32bit vs 24bit)
#endif
*/

// This is defined in the Houdini environment and must match.
#define PSCL 0.001f         // Default point scale ( @pscale )

// ----------------------------
// Constants
// ----------------------------
enum {

    _TMP                        = 0,

#ifdef USE_SPECIALIZE
    #ifdef USE_RES
        MAX_XFORMS                  = USE_RES, 
        #if (defined(USE_XAOS) && defined(USE_XAOS_SIZE))
            MAX_XFORMS_XAOS_SIZE        = USE_XAOS_SIZE,
        #else
            // backup
            MAX_XFORMS_XAOS_SIZE        = 20 * 20, 
        #endif
        #if (defined(USE_RES) && defined(USE_SHD_SIZE))
            MAX_XFORMS_SHD_SIZE         = USE_SHD_SIZE,
        #else
            // backup
            SHD_NUM_SIZE                = 3, 
            MAX_XFORMS_SHD_SIZE         = 20 * SHD_NUM_SIZE,
        #endif
    #else
        MAX_XFORMS                  = 20, 
        MAX_XFORMS_XAOS_SIZE        = MAX_XFORMS * MAX_XFORMS,
        SHD_NUM_SIZE                = 3, 
        MAX_XFORMS_SHD_SIZE         = MAX_XFORMS * SHD_NUM_SIZE,
    #endif
#else
    MAX_XFORMS                  = 20, 
    MAX_XFORMS_XAOS_SIZE        = MAX_XFORMS * MAX_XFORMS,
    SHD_NUM_SIZE                = 3, 
    MAX_XFORMS_SHD_SIZE         = MAX_XFORMS * SHD_NUM_SIZE,
#endif

    // ----------------------------
    // RES PRM FF -> FF and PP (2)  
    // ----------------------------
    FF_RES_PRM                  = 2,

    // ----------------------------
    // PRM F sizes  
    // ----------------------------
    PRM_NUM_F                   = 8,
#ifdef USE_SPECIALIZE
    #ifdef USE_RES
        PRM_NUM_F_SIZE              = PRM_NUM_F * MAX_XFORMS,
    #else
        // backup
        PRM_NUM_F_SIZE              = PRM_NUM_F * 20,
    #endif
#else
    PRM_NUM_F_SIZE              = PRM_NUM_F * MAX_XFORMS,
#endif
    FF_PRM_NUM_F_SIZE           = PRM_NUM_F * FF_RES_PRM,
    // ----------------------------
    // PRM F parametrics indexes  
    // ----------------------------
    PRM_F_IDX_RINGS2VAL         = 0,    // value
    PRM_F_IDX_BIPOLARSHIFT      = 1,    // shift
    PRM_F_IDX_CELLSIZE          = 2,    // size
    PRM_F_IDX_RADIALBLUR        = 3,    // angle
    PRM_F_IDX_ESCHERBETA        = 4,    // beta
    PRM_F_IDX_POPCORN2C         = 5,    // c
    PRM_F_IDX_FLUXSPREAD        = 6,    // spread
    PRM_F_IDX_UNUSED_0          = 7,    // unused - Done also in vex land, so they are multiple of 4 and we do not need to copy a remainder of 1-3 floats when copying to local memory using float4 vectors

    // ----------------------------
    // PRM F2 sizes  
    // ----------------------------
    PRM_NUM_F2                  = 30,
#ifdef USE_SPECIALIZE
    #ifdef USE_RES
        PRM_NUM_F2_SIZE             = PRM_NUM_F2 * MAX_XFORMS,
    #else
        // backup
        PRM_NUM_F2_SIZE             = PRM_NUM_F2 * 20,
    #endif
#else
    PRM_NUM_F2_SIZE             = PRM_NUM_F2 * MAX_XFORMS,
#endif
    FF_PRM_NUM_F2_SIZE          = PRM_NUM_F2 * FF_RES_PRM,
    // ----------------------------
    // PRM F2 parametrics indexes  
    // ----------------------------
    PRM_F2_IDX_CURL             = 0,    // c1, c2
    PRM_F2_IDX_JULIAN           = 1,    // power, distance
    PRM_F2_IDX_JULIASCOPE       = 2,    // power, distance
    PRM_F2_IDX_FAN2             = 3,    // size, rotation
    PRM_F2_IDX_RECTANGLES       = 4,    // x, y
    PRM_F2_IDX_DISC2            = 5,    // rot, twist
    PRM_F2_IDX_FLOWER           = 6,    // petals, holes
    PRM_F2_IDX_CONIC            = 7,    // eccentricity, holes
    PRM_F2_IDX_PARABOLA         = 8,    // height, width
    PRM_F2_IDX_BENT2            = 9,    // x, y
    PRM_F2_IDX_LAZYSUSAN        = 10,   // x, y
    PRM_F2_IDX_MODULUS          = 11,   // x, y
    PRM_F2_IDX_POPCORN2         = 12,   // x, y
    PRM_F2_IDX_SEPARATION       = 13,   // x, y
    PRM_F2_IDX_SEPARATIONIN     = 14,   // inside_x, inside_y
    PRM_F2_IDX_SPLIT            = 15,   // x, y
    PRM_F2_IDX_SPLITS           = 16,   // x, y
    PRM_F2_IDX_STRIPES          = 17,   // space, warp
    PRM_F2_IDX_WHORL            = 18,   // inside, outside
    PRM_F2_IDX_WAVES2SCALE      = 19,   // scale_x, scale_y
    PRM_F2_IDX_WAVES2FREQ       = 20,   // frequency_x,  frequency_y
    PRM_F2_IDX_CURVELENGTH      = 21,   // lenght_x, lenght_y
    PRM_F2_IDX_CURVEAMP         = 22,   // amplitude_x, amplitude_y
    PRM_F2_IDX_PERSP            = 23,   // angle, distance
    PRM_F2_IDX_BWRAPTWIST       = 24,   // in_twist, out_twist
    PRM_F2_IDX_POLYNOMIALPOW    = 25,   // pow_x, pow_y
    PRM_F2_IDX_POLYNOMIALLC     = 26,   // Lc_x, Lc_y
    PRM_F2_IDX_POLYNOMIALSC     = 27,   // Sc_x, Sc_y
    PRM_F2_IDX_CROP             = 28,   // area, zero
    PRM_F2_IDX_UNUSED_0         = 29,   // unused - Done also in vex land, so they are multiple of 4 and we do not need to copy a remainder of 1 float2 when copying to local memory using float4 vectors

    // ----------------------------
    // PRM F3 sizes  
    // ----------------------------
    PRM_NUM_F3                  = 9,
#ifdef USE_SPECIALIZE
    #ifdef USE_RES
        PRM_NUM_F3_SIZE             = PRM_NUM_F3 * MAX_XFORMS,
    #else
        // backup
        PRM_NUM_F3_SIZE             = PRM_NUM_F3 * 20,
    #endif
#else
    PRM_NUM_F3_SIZE             = PRM_NUM_F3 * MAX_XFORMS,
#endif
    FF_PRM_NUM_F3_SIZE          = PRM_NUM_F3 * FF_RES_PRM,
    // ----------------------------
    // PRM F3 parametrics indexes  
    // ----------------------------
    PRM_F3_IDX_BLOB             = 0,    // low, high, wave
    PRM_F3_IDX_PIE              = 1,    // slices, thickness, rotation
    PRM_F3_IDX_SUPERSHAPE       = 2,    // m, rnd, holes
    PRM_F3_IDX_SUPERSHAPEN      = 3,    // n1, n2, n3
    PRM_F3_IDX_CPOW             = 4,    // power, r, i
    PRM_F3_IDX_LAZYSUSANSTS     = 5,    // spin, twist, space
    PRM_F3_IDX_BWRAPS           = 6,    // size, space, gain
    PRM_F3_IDX_PTSYM            = 7,    // order, center_x, center_y
    // ----------------------------
    // PRM F3 precalc  
    PRM_F3_IDX_DISC2_PRECALC    = 8,    // timespi, sinadd, cosadd, unused(1.0)

    // ----------------------------
    // PRM F4 sizes  
    // ----------------------------
    PRM_NUM_F4                  = 11,
#ifdef USE_SPECIALIZE
    #ifdef USE_RES
        PRM_NUM_F4_SIZE             = PRM_NUM_F4 * MAX_XFORMS,
    #else
        // backup
        PRM_NUM_F4_SIZE             = PRM_NUM_F4 * 20,
    #endif
#else
    PRM_NUM_F4_SIZE             = PRM_NUM_F4 * MAX_XFORMS,
#endif
    FF_PRM_NUM_F4_SIZE          = PRM_NUM_F4 * FF_RES_PRM,
    // ----------------------------
    // PRM F4 parametrics indexes  
    // ----------------------------
    PRM_F4_IDX_NGON             = 0,    // pow, sides, corners, circle
    PRM_F4_IDX_PDJW             = 1,    // wA, wB, wC, wD
    PRM_F4_IDX_OSCOPE           = 2,    // frequency, amplitude, damping, separation
    PRM_F4_IDX_WEDGE            = 3,    // swirl, angle, hole, count
    PRM_F4_IDX_WEDGEJULIA       = 4,    // power, angle, dist, count
    PRM_F4_IDX_WEDGESPH         = 5,    // swirl, angle, hole, count
    PRM_F4_IDX_AUGER            = 6,    // frequency, scale, symmetry, weight
    PRM_F4_IDX_MOBIUSRE         = 7,    // reA, reB, reC, reD
    PRM_F4_IDX_MOBIUSIM         = 8,    // imA, imB, imC, imD
    PRM_F4_IDX_CROPLTRB         = 9,    // left, top, right, bottom
    // ----------------------------
    // PRM F4 precalc  
    PRM_F4_IDX_NGON_PRECALC     = 10,   // cpower, csides, csidesinv, unusued(1.0)

};


// ----------------------------
// GPU RNG: Xoshiro128+ | mwc64x
//
// This RNG was originally MWC64X in Fractorium.
// Updated to use Xoshiro128+ instead for better randomness and longer period.
// It is basically upgrading MWC64X functionality while keeping the same type of helper functions.
//
// Source Xoshiro128:   https://prng.di.unimi.it/xoshiro128plus.c
// Source mwc64x:       https://github.com/bstatcomp/RandomCL/blob/master/generators/mwc64x.cl
// ----------------------------

// ----------------------------
// RNG state per thread
// 128 | 64 bit
// ----------------------------
#ifdef USE_RNG_X128
    typedef struct {
        uint s0;
        uint s1;
        uint s2;
        uint s3;
    } rng_state_t;
#else
    typedef struct {
        uint s0;
        uint s1;
    } rng_state_t;
#endif
// ----------------------------
// Rotate left
// ----------------------------
static inline uint rotate_left(uint x, int k) 
{
    return (x << k) | (x >> (32 - k));
}

// ----------------------------
// SplitMix32 for per-thread seeding
// ----------------------------
static inline uint splitmix32(uint seed) 
{
    uint z = seed + 0x9E3779B9u;
    z = (z ^ (z >> 16)) * 0x85EBCA6Bu;
    z = (z ^ (z >> 13)) * 0xC2B2AE35u;
    return z ^ (z >> 16);
}

// ----------------------------
// Initialize RNG state for a work-item
// gid = get_global_id(0) or other unique thread index
// 128 | 64 bit
// ----------------------------
#ifdef USE_RNG_X128
    static inline void x_rng_init(rng_state_t* restrict state, uint gid) 
    {
        uint id = gid << 2;
        state->s0 = splitmix32(id);
        state->s1 = splitmix32(id + 1u);
        state->s2 = splitmix32(id + 2u);
        state->s3 = splitmix32(id + 3u);
    }
#else
    #define MWC_A 4294883355U
    static inline void x_rng_init(rng_state_t* restrict state, uint gid) 
    {
        uint id = gid << 1;
        state->s0 = splitmix32(id);
        state->s1 = splitmix32(id + 1u);
        
        if(state->s1 >= MWC_A) state->s1 -= MWC_A;
    }
#endif

// ----------------------------
// Next uint random
// 128 | 64 bit
// ----------------------------
#ifdef USE_RNG_X128
    static inline uint x_rng_next_uint(rng_state_t* restrict state) 
    {
        uint result = state->s0 + state->s3;

        uint t = state->s1 << 9;

        state->s2 ^= state->s0;
        state->s3 ^= state->s1;
        state->s1 ^= state->s2;
        state->s0 ^= state->s3;

        state->s2 ^= t;

        state->s3 = rotate_left(state->s3, 11);

        return result;
    }
#else
    static inline uint x_rng_next_uint(rng_state_t *restrict state)
    {
        uint x = state->s0;
        uint c = state->s1;

        uint result = x ^ c;

        uint hi = mul_hi(x, MWC_A);
        x = x * MWC_A + c;
        c = hi + (x < c);

        state->s0 = x;
        state->s1 = c;

        return result;
    }
#endif

// ----------------------------
// Float in [0,1)
// ----------------------------
static inline float x_rng_next_float(rng_state_t* restrict state) 
{
    return (float)(x_rng_next_uint(state) >> 8) * 0x1p-24f; // 1/2^24 -> 1.0f / 16777216.0f -> 5.960464477539063e-8f -> 0.000000059604644775390625f -> 0x1p-24f
}

// ----------------------------
// Float in [lower, upper)
// ----------------------------
static inline float x_rng_next_float_range(rng_state_t* restrict state, float lower, float upper) 
{
    float f = x_rng_next_float(state);
#ifdef USE_FMA
    return fma(f, upper - lower, lower);
#else
    return f * (upper - lower) + lower;
#endif
}

// ----------------------------
// Float in [-1,1)
// ----------------------------
static inline float x_rng_next_neg1pos1(rng_state_t* restrict state) 
{
    float f = x_rng_next_float(state);
#ifdef USE_FMA
    return fma(f, 2.0f, -1.0f);
#else
    return f * 2.0f - 1.0f;
#endif
}

// ----------------------------
// Float in [-0.5,0.5)
// ----------------------------
static inline float x_rng_next_0505(rng_state_t* restrict state) 
{
    float f = x_rng_next_float(state);
    return f - 0.5f;
}


// ----------------------------
// CL FLAM3 SAMPLE CDF binary
//
// This will need to be revised and battle tested more at some point
// because for a max of 20 xforms it might not be the fastest option,
// even tho with more capable GPUs the xform limit may easily increase.
// ----------------------------
static inline int sample_cdf_binary(__local const float* CDF, int high, const float u_rand) 
{
    // Houdini OpenCL SOP can detect Zero sized attributes and will do nothing in that case
    // so the following can be omitted
    // if (length <= 0) return 0;

    int low = 0;

    // scale u_rand to the range of the CDF
    float target = u_rand * CDF[high];

    // binary search for first CDF[idx] > target
    while (low < high) {
        int mid = low + ((high - low) >> 1);
        
        // branchless
        int cond = (CDF[mid] > target);
        high = select(high, mid, cond);
        low  = select(mid + 1, low, cond);
        
        // branch
        // if (CDF[mid] > target) {
        //     high = mid;
        // } else {
        //     low = mid + 1;
        // }
    }

    return low; // first index where CDF[idx] > target
}

// ----------------------------
// CL FLAM3 affine transform
// 32-byte aligned
// ----------------------------
typedef struct {
    float4 xy;  // X.x X.y Y.x Y.y
    float4 o;   // O.x O.y unused unused
} affine_t;
static inline float2 affine(const float2 in, const affine_t affine)
{
    // Referece affine
    // /*A*/in.x * X.x + /*B*/in.y * Y.x + /*C*/O.x,
    // /*D*/in.x * X.y + /*E*/in.y * Y.y + /*F*/O.y

    /*
    Correct mapping:

        affine.xy.x → X.x

        affine.xy.y → X.y

        affine.xy.z → Y.x

        affine.xy.w → Y.y

        affine.o.x → O.x

        affine.o.y → O.y
    */

#ifdef USE_FMA
    return (float2)(
        fma(/*A*/in.x, affine.xy.x, fma(/*B*/in.y, affine.xy.z, /*C*/affine.o.x)),
        fma(/*D*/in.x, affine.xy.y, fma(/*E*/in.y, affine.xy.w, /*F*/affine.o.y))
    );
#else
    return (float2)(
        /*A*/in.x * affine.xy.x + /*B*/in.y * affine.xy.z + /*C*/affine.o.x,
        /*D*/in.x * affine.xy.y + /*E*/in.y * affine.xy.w + /*F*/affine.o.y
    );
#endif
}


// ----------------------------
// CL FLAM3 helper functions
//
// They are used across all variations to perform their computation.
// Mostly ported from the CVEX code base but also upgraded using OpenCL specific instructions.
// They can make distinctions between native and not native OpenCl functions.
// ----------------------------


// Automatically included from Houdini (if not already defined)
// Mathematical reference value.
// Currently evaluated in float precision (remove 'f' for double precision).
#ifndef M_PI
    #define M_PI 3.141592653589793238462f       // M_PI
#endif
#ifndef M_1_PI
    #define M_1_PI  0.318309886183790671538f    // (1.0f / M_PI);
#endif
#ifndef M_2_PI
    #define M_2_PI  0.636619772367581343076f    // (2.0f / M_PI);
#endif
// end just in case

// Machine epsilon for double precison
// #define EPS     2.220446049250313e-016

// Machine epsilon for single precision
#define EPS     1.1920929e-7f
#define Zeps(x) select((x), (x) + EPS, isequal((x), (x) * 0.0f))

#define M_TAU   6.283185307179586476925f        // (2.0f * M_PI);
#define M_1_2PI 0.159154943091895335769f        // (1.0f / M_TAU);
#define FLOAT_MAX_TAN 8388607.0f
#define FLOAT_MIN_TAN -FLOAT_MAX_TAN

static inline float ATAN(const float2 p){return atan2(p.x, p.y); }

static inline float ATANYX(const float2 p){ return atan2(p.y, p.x); }

static inline float SUMSQ(const float2 p){ return dot(p, p); }

static inline float SQRT(const float2 p){
#ifdef USE_NATIVE
    return native_sqrt(dot(p, p));
#else
    return sqrt(dot(p, p));
#endif
}

static inline float SafeTan(const float x)
{ 
#ifdef USE_NATIVE
    return native_tan(clamp(x, FLOAT_MIN_TAN, FLOAT_MAX_TAN));
#else
    return tan(clamp(x, FLOAT_MIN_TAN, FLOAT_MAX_TAN)); 
#endif
}

static inline float sgn(const float n){ return (float)((0.0f < n) - (n < 0.0f)); }

static inline float fmod_custom(
    const float a, 
    const float b
    )
{
    float safe_b = Zeps(b); 
#ifdef USE_NATIVE
    #ifdef USE_FMA
        return fma(trunc(native_divide(a, safe_b)), -safe_b, a);
    #else
        return a - trunc(native_divide(a, safe_b)) * safe_b;
    #endif
#else
    #ifdef USE_FMA
        return fma(trunc(a / safe_b), -safe_b, a);
    #else
        return a - trunc(a / safe_b) * safe_b;
    #endif
#endif
}

static inline void sincos_fast(
    const float a, 
    __private float* restrict s, 
    __private float* restrict c
    )
{
#ifdef USE_NATIVE
    *s = native_sin(a);
    *c = native_cos(a);
#else
    *s = sincos(a, c);
#endif
}

// To be used with an improved Elliptic version which helps with rounding errors.
// For 64bit(DP, when and if I'll find the time to add support for it)
// Source: https://mathr.co.uk/blog/2017-11-01_a_more_accurate_elliptic_variation.html
static inline float Sqrt1pm1(const float x)
{
    if (-0.0625 < x && x < 0.0625)
    {
        float num = 0;
        float den = 0;
    #ifdef USE_NATIVE
        num += native_recip(32.0f);
        den += native_recip(256.0f);
    #else
        num += 1.0f / 32;
        den += 1.0f / 256;
    #endif
        num *= x;
        den *= x;
    #ifdef USE_NATIVE
        num += native_divide(5.0f, 16.0f);
        den += native_divide(5.0f, 32.0f);
    #else
        num += 5.0f / 16;
        den += 5.0f / 32;
    #endif
        num *= x;
        den *= x;
    #ifdef USE_NATIVE
        num += native_divide(3.0f, 4.0f);
        den += native_divide(15.0f, 16.0f);
    #else
        num += 3.0f / 4;
        den += 15.0f / 16;
    #endif
        num *= x;
        den *= x;
    #ifdef USE_NATIVE
        num += native_recip(2.0f);
        den += native_divide(7.0f, 4.0f);
    #else
        num += 1.0f / 2;
        den += 7.0f / 4;
    #endif
        num *= x;
        den *= x;
        den += 1;
    #ifdef USE_NATIVE
        return native_divide(num, den);
    #else
        return num / den;
    #endif
    }
#ifdef USE_NATIVE
    return native_sqrt(1 + x) - 1;
#else
    return sqrt(1 + x) - 1;
#endif
}


// ----------------------------
// CL FLAM3 variations
//
// All the variations/plugins being implemented.
// The CVEX code base has been the starting point
// and they have been upgraded to be GPU friendly.
// ----------------------------

// ----------------------------
// 000 VAR LINEAR
// ----------------------------
static float2 CL_V_LINEAR(
    const float2 in, 
    const float w
    )
{
    return w * in;
}
// ----------------------------
// 001 VAR SINUSOIDAL
// ----------------------------
static float2 CL_V_SINUSOIDAL(
    const float2 in, 
    const float w
    )
{
#ifdef USE_NATIVE
    return w * native_sin(in);
#else
    return w * sin(in);
#endif
}
// ----------------------------
// 002 VAR SPHERICAL
// ----------------------------
static float2 CL_V_SPHERICAL(
    const float2 in, 
    const float w
    )
{
#ifdef USE_NATIVE
    float r2 = native_divide(w, Zeps(SUMSQ(in)));
#else
    float r2 = w / Zeps(SUMSQ(in));
#endif

    return r2 * in;
}
// ----------------------------
// 003 VAR SWIRL
// ----------------------------
static float2 CL_V_SWIRL(
    float2 in, 
    float w
    )
{
    
    float r = SUMSQ(in);

    float sr, cr;
    sincos_fast(r, &sr, &cr);

    return w * (float2)(
    #ifdef USE_FMA
         fma(sr, in.x, -cr * in.y),
         fma(cr, in.x, sr * in.y)
    #else
        sr * in.x - cr * in.y,
        cr * in.x + sr * in.y
    #endif
    );
}
// ----------------------------
// 004 VAR HORSESHOWE
// ----------------------------
static float2 CL_V_HORSESHOE(
    const float2 in, 
    const float w
    )
{

    float xx = in.x * in.x;
    float yy = in.y * in.y;
    float xy = in.x * in.y;

#ifdef USE_NATIVE
    float r = native_divide(w, Zeps(SQRT(in)));
#else
    float r = w / Zeps(SQRT(in));
#endif

    return r * (float2)(
        (xx - yy),
        (2.0f * xy)
    );
}
// ----------------------------
// 005 VAR POLAR
// ----------------------------
static float2 CL_V_POLAR(
    const float2 in, 
    const float w
    )
{

    float nx = ATAN(in) * M_1_PI;
    float ny = SQRT(in) - 1.0f;

    return w * (float2)(nx, ny);
}
// ----------------------------
// 006 VAR HANDKERCHIEF
// ----------------------------
static float2 CL_V_HANDKERCHIEF(
    const float2 in, 
    const float w
    )
{

    float a = ATAN(in);
    float _SQRT = SQRT(in);
    float w_SQRT = w * _SQRT;

#ifdef USE_NATIVE
    return w_SQRT * (float2)(
        native_sin(a + _SQRT), 
        native_cos(a - _SQRT)
    );
#else
    return w_SQRT * (float2)(
        sin(a + _SQRT), 
        cos(a - _SQRT)
    );
#endif
}
// ----------------------------
// 007 VAR HEART
// ----------------------------
static float2 CL_V_HEART(
    const float2 in, 
    const float w
    )
{

    float _SQRT = SQRT(in);
    float a = _SQRT * ATAN(in);
    float r = w * _SQRT;

#ifdef USE_NATIVE
    return (float2)(
        r * native_sin(a),
        (-r) * native_cos(a)
    );
#else
    return (float2)(
        r * sin(a),
        (-r) * cos(a)
    );
#endif
}
// ----------------------------
// 008 VAR DISC
// ----------------------------
static float2 CL_V_DISC(
    const float2 in, 
    const float w
    )
{

    float a  = ATAN(in) * M_1_PI;
    float r = SQRT(in) * M_PI;

    float sr, cr;
    sincos_fast(r, &sr, &cr);

    float wa = w * a;

    return wa * (float2)(sr, cr);
}
// ----------------------------
// 009 VAR SPIRAL
// ----------------------------
static float2 CL_V_SPIRAL(
    const float2 in, 
    const float w
    )
{
    
#ifdef USE_NATIVE
    float inv_sqrt = native_rsqrt(dot(in, in));
    float2 precalc = in * inv_sqrt;
    float r = Zeps(native_recip(inv_sqrt));
    float r1 = native_divide(w, r);
#else
    float inv_sqrt = rsqrt(dot(in, in));
    float2 precalc = in * inv_sqrt;
    float r = Zeps(1.0f / inv_sqrt);
    float r1 = w / r;
#endif

    float sr, cr;
    sincos_fast(r, &sr, &cr);

    return r1 * (float2)(
        precalc.y + sr,
        precalc.x - cr
    );
}
// ----------------------------
// 010 VAR HIPERBOLIC
// ----------------------------
static float2 CL_V_HIPERBOLIC(
    const float2 in, 
    const float w
    )
{

    float _SQRT = SQRT(in);
    float r = Zeps(_SQRT);
#ifdef USE_NATIVE
    float2 precalc = native_divide(in, _SQRT);
#else
    float2 precalc = in / _SQRT;
#endif

    return w * (float2)(
    #ifdef USE_NATIVE
        native_divide(precalc.x, r),
    #else
        precalc.x / r, 
    #endif
        precalc.y * r
    );
}
// ----------------------------
// 011 VAR DIAMOND
// ----------------------------
static float2 CL_V_DIAMOND(
    const float2 in,
    const float w
    )
{

    float a = atan2(in.x, in.y);
    float r = SQRT(in);

#ifdef USE_NATIVE
    return w * (float2)(
        native_sin(a) * native_cos(r), 
        native_cos(a) * native_sin(r)
    );
#else
    return w * (float2)(
        sin(a) * cos(r), 
        cos(a) * sin(r)
    );
#endif
}
// ----------------------------
// 012 VAR EX
// ----------------------------
static float2 CL_V_EX(
    const float2 in, 
    const float w
    )
{

    float a = ATAN(in);
    float r = SQRT(in);
#ifdef USE_NATIVE
    float n0 = native_sin(a + r);
    float n1 = native_cos(a - r);
#else
    float n0 = sin(a + r);
    float n1 = cos(a - r);
#endif
    float m0 = n0 * n0 * n0 * r;
    float m1 = n1 * n1 * n1 * r;

    return w * (float2)(
        m0 + m1, 
        m0 - m1
    );
}
// ----------------------------
// 013 VAR JULIA
// ----------------------------
static float2 CL_V_JULIA(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float a = 0.5 * ATAN(in);
    a += select(0.0f, (float)M_PI, x_rng_next_float(state) < 0.5f);
#ifdef USE_NATIVE
    float r = w * native_sqrt(SQRT(in));
#else
    float r = w * sqrt(SQRT(in));
#endif

    float sa, ca;
    sincos_fast(a, &sa, &ca);

    return r * (float2)(ca, sa);
}
// ----------------------------
// 014 VAR BENT
// ----------------------------
static float2 CL_V_BENT(
    const float2 in, 
    const float w
    )
{
    float nx = select(in.x, in.x * 2.0f, in.x < 0.0f);
    float ny = select(in.y, in.y * 0.5f, in.y < 0.0f);

    return w * (float2)(nx, ny);
}
// ----------------------------
// 015 VAR WAVES
// ----------------------------
static float2 CL_V_WAVES(
    const float2 in, 
    const float w, 
    const float b, 
    const float c, 
    const float e, 
    const float f
    )
{

#ifdef USE_NATIVE
    float2 m_D2 = native_recip(Zeps((float2)(c*c, f*f)));

    return w * 
    #ifdef USE_FMA
        fma((float2)(b, e), native_sin(in.yx * m_D2), in);
    #else
        (in + (float2)(b, e) * native_sin(in.yx * m_D2));
    #endif
#else
    float2 m_D2 = 1.0f / Zeps((float2)(c*c, f*f));

    return w * 
    #ifdef USE_FMA
        fma((float2)(b, e), sin(in.yx * m_D2), in);
    #else
        (in + (float2)(b, e) * sin(in.yx * m_D2));
    #endif
#endif
}
// ----------------------------
// 016 VAR FISHEYE
// ----------------------------
static float2 CL_V_FISHEYE(
    const float2 in, 
    const float w
    )
{
    float r = SQRT(in);

#ifdef USE_NATIVE
    r = 2.0f * native_divide(w, (r + 1.0f));
#else
    r = 2.0f * w / (r + 1.0f);
#endif

    return r * in.yx;
}
// ----------------------------
// 017 VAR POPCORN
// ----------------------------
static float2 CL_V_POPCORN(
    const float2 in, 
    const float w, 
    const float c, 
    const float f
    )
{
#ifdef USE_NATIVE
    return w * (in + (float2)(c, f) * native_sin(native_tan(3.0f * in.yx)));
#else
    return w * (in + (float2)(c, f) * sin(tan(3.0f * in.yx)));
#endif
}
// ----------------------------
// 018 VAR EXPONENTIAL
// ----------------------------
static float2 CL_V_EXPONENTIAL(
    const float2 in, 
    const float w
    )
{

#ifdef USE_NATIVE
    float dx = w * native_exp(in.x - 1.0f);
#else
    float dx = w * exp(in.x - 1.0f);
#endif
    float dy = M_PI * in.y;

    float sdy, cdy;
    sincos_fast(dy, &sdy, &cdy);

    return dx * (float2)(cdy, sdy);
}
// ----------------------------
// 019 VAR POWER
// ----------------------------
static float2 CL_V_POWER(
    const float2 in, 
    const float w
    )
{

    float r2 = SUMSQ(in);
    if (r2 == 0.0f)
        return (float2)(0.0f);
#ifdef USE_NATIVE
    float inv_r = native_rsqrt(r2);
#else
    float inv_r = rsqrt(r2);
#endif
    float r = r2 * inv_r;
    float2 n = in * inv_r;
#ifdef USE_NATIVE
    float amp = w * native_exp(n.x * native_log(r));
#else
    float amp = w * exp(n.x * log(r));
#endif

    return amp * (float2)(n.y, n.x);
}
// ----------------------------
// 020 VAR COSINE
// ----------------------------
static float2 CL_V_COSINE(
    const float2 in, 
    const float w
    )
{
    
    float a = in.x * M_PI;

    float sa, ca;
    sincos_fast(a, &sa, &ca);

    return w * (float2)(
        ca  * cosh(in.y), 
        -sa * sinh(in.y)
    );
}
// ----------------------------
// 021 VAR RINGS
// ----------------------------
static float2 CL_V_RINGS(
    const float2 in, 
    const float w, 
    const float c
    )
{

    float _SQRT = SQRT(in);

#ifdef USE_NATIVE
    float2 precalc = in * native_recip(_SQRT);
#else
    float2 precalc = in / _SQRT; 
#endif

    float dx = Zeps(c * c);
    float rr = _SQRT;

    float divisor = 2.0f * dx;
    float safe_divisor = select(divisor, EPS, divisor == 0.0f);
    
#ifdef USE_NATIVE
    float q = (rr + dx) * native_recip(safe_divisor);
#else
    float q = (rr + dx) / safe_divisor; 
#endif

    float wrapped_shifted = rr - trunc(q) * safe_divisor;

#ifdef USE_FMA
    float inner = fma(rr, 1.0f - dx, wrapped_shifted);
    rr = w * inner;
#else
    rr = w * (wrapped_shifted + rr * (1.0f - dx));
#endif

    return rr * precalc.yx;
}
// ----------------------------
// 022 VAR FAN
// ----------------------------
static float2 CL_V_FAN(
    const float2 in, 
    const float w, 
    const float c, 
    const float f
    )
{

    float dx = M_PI * Zeps(c * c);
    float dx2 = 0.5f * dx;
    float a = ATAN(in);
    
#ifdef USE_NATIVE
    float t = (a + f) * native_recip(dx);
    float wrapped = (t - trunc(t)) * dx;
    a += (wrapped > dx2) ? -dx2 : dx2;
#else
    a += (fmod(a + f, dx) > dx2) ? -dx2 : dx2;
#endif

    float sa, ca;
    sincos_fast(a, &sa, &ca);

    return w * SQRT(in) * (float2)(ca, sa);
}
// ----------------------------
// 023 VAR BUBBLE
// ----------------------------
static float2 CL_V_BUBBLE(
    const float2 in, 
    const float w
    )
{
#ifdef USE_FMA
    #ifdef USE_NATIVE
        float r = native_divide(w, fma(0.25f, SUMSQ(in), 1.0f));
    #else
        float r = w / fma(0.25f, SUMSQ(in), 1.0f);
    #endif
#else
    #ifdef USE_NATIVE
        float r = native_divide(w, (0.25f * SUMSQ(in) + 1.0f));
    #else
        float r = w / (0.25f * SUMSQ(in) + 1.0f);
    #endif
#endif

    return r * in;
}
// ----------------------------
// 024 VAR CYLINDER
// ----------------------------
static float2 CL_V_CYLINDER(
    const float2 in, 
    const float w
    )
{
#ifdef USE_NATIVE
    return w * (float2)(
        native_sin(in.x), 
        in.y
    );
#else
    return w * (float2)(
        sin(in.x), 
        in.y
    );
#endif
}
// ----------------------------
// 025 VAR EYEFISH
// ----------------------------
static float2 CL_V_EYEFISH(
    const float2 in, 
    const float w
    )
{
#ifdef USE_NATIVE
    float r = native_divide(w * 2.0f, (1.0f + SQRT(in)));
#else
    float r = (w * 2.0f) / (1.0f + SQRT(in));
#endif

    return r * in;
}
// ----------------------------
// 026 VAR BLUR
// ----------------------------
static float2 CL_V_BLUR(const float w, 
                        rng_state_t* restrict state
                        )
{

    float tmpr = x_rng_next_float(state) * M_TAU;

    float sr, cr;
    sincos_fast(tmpr, &sr, &cr);

    float r = w * x_rng_next_float(state);

    return r * (float2)(cr, sr);
}
// ----------------------------
// 027 VAR CURL
// ----------------------------
static float2 CL_V_CURL(
    const float2 in, 
    const float w, 
    const float2 c    // c1, c2
    )
{

    float x2 = in.x * in.x;
    float y2 = in.y * in.y;
#ifdef USE_FMA
    float re = fma(c.y, (x2 - y2), fma(c.x, in.x, 1.0f));
    float im = fma(2.0f * c.y, in.x * in.y, c.x * in.y);
    float value = fma(re, re, im * im);
#else
    float re = 1.0f + c.x * in.x + c.y * (x2 - y2);
    float im = c.x * in.y + (2.0f * c.y) *  in.x * in.y;
    float value = (re * re) + (im * im);
#endif
#ifdef USE_NATIVE
    float r = w * native_recip(Zeps(value));
#else
    float r = w * 1.0f / Zeps(value);
#endif

    return r * (float2)(
    #ifdef USE_FMA
        fma(in.x, re, in.y * im), 
        fma(in.y, re, -in.x * im)
    #else
        in.x * re + in.y * im, 
        in.y * re - in.x * im
    #endif
    );
}
// ----------------------------
// 028 VAR NGON
// ----------------------------
static float2 CL_V_NGON(
    const float2 in, 
    const float w, 
    const float4 ngon,        // pow, sides, corners, circle
    const float4 ngon_precalc // cpower, csides, csidesinv, unusued(1.0)
    )
{

    float r2 = SUMSQ(in);
#ifdef USE_NATIVE
    float r_factor = (r2 == 0.0f) ? 0.0f : native_exp(ngon_precalc.x * native_log(r2));
#else
    float r_factor = (r2 == 0.0f) ? 0.0f : exp(ngon_precalc.x * log(r2));
#endif

    float theta = atan2(in.y, in.x);

    float phi = theta - ngon_precalc.y * floor(theta * ngon_precalc.z);
    phi -= ngon_precalc.y * (phi > 0.5f * ngon_precalc.y);

#ifdef USE_NATIVE
    float r = native_recip(native_cos(phi));
#else
    float r = 1.0f / cos(phi);
#endif
    float s = w * r_factor;
    
#ifdef USE_FMA
    float amp = fma(ngon.z, r, ngon.w - ngon.z) * s;
#else
    float amp = (ngon.z * r + (ngon.w - ngon.z)) * s;
#endif

    return amp * in;
}
// ----------------------------
// 029 VAR PDG
// ----------------------------
static float2 CL_V_PDJ(
    const float2 in, 
    const float w, 
    const float4 pdj  // wA, wB, wC, wD
    )
{

#ifdef USE_NATIVE
    float ox = native_sin(pdj.x * in.y) - native_cos(pdj.y * in.x);
    float oy = native_sin(pdj.z * in.x) - native_cos(pdj.w * in.y);
#else
    float ox = sin(pdj.x * in.y) - cos(pdj.y * in.x);
    float oy = sin(pdj.z * in.x) - cos(pdj.w * in.y);
#endif

    return w * (float2)(ox, oy);
}
// ----------------------------
// 030 VAR BLOB
// ----------------------------
static float2 CL_V_BLOB(
    const float2 in, 
    const float w, 
    const float4 blob // low, high, wave, unused
    )
{

    float _SQRT = SQRT(in);
#ifdef USE_NATIVE
    float2 precalc = native_divide(in, _SQRT);
#else
    float2 precalc = in / _SQRT;
#endif

    float aa = ATAN(in);
    float bdiff = blob.y - blob.x;
#ifdef USE_NATIVE
    #ifdef USE_FMA
        float r = _SQRT * fma(bdiff, fma(0.5f, native_sin(blob.z * aa), 0.5f), blob.x);
    #else
        float r = _SQRT * (blob.x + bdiff * (0.5f + 0.5f * native_sin(blob.z * aa)));
    #endif
#else
    #ifdef USE_FMA
        float r = _SQRT * fma(bdiff, fma(0.5f, sin(blob.z * aa), 0.5f), blob.x);
    #else
        float r = _SQRT * (blob.x + bdiff * (0.5f + 0.5f * sin(blob.z * aa)));
    #endif
#endif

    float wrr = w * r;

    return wrr * precalc;
}
// ----------------------------
// 031 VAR JULIAN
// ----------------------------
static float2 CL_V_JULIAN(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float2 julian   // power, distance
    )
{

#ifdef USE_NATIVE
    float inv_jx = native_recip(julian.x);
#else
    float inv_jx = 1.0f / julian.x;
#endif
    float julian_cn = julian.y * inv_jx * 0.5f;

    float r2 = SUMSQ(in);
    float a  = ATANYX(in);

    int t_rnd = (int)(fabs(julian.x) * x_rng_next_float(state));

#ifdef USE_FMA
    float tmpr = fma(M_TAU, t_rnd, a) * inv_jx;
#else
    float tmpr = (a + M_TAU * t_rnd) * inv_jx;
#endif

#ifdef USE_NATIVE
    float r = w * native_powr(r2, julian_cn);
#else
    float r = w * powr(r2, julian_cn);
#endif

    float sa, ca;
    sincos_fast(tmpr, &sa, &ca);

    return r * (float2)(ca, sa);
}
// ----------------------------
// 032 VAR JULIASCOPE
// ----------------------------
static float2 CL_V_JULIASCOPE(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float2 juliascope   // power(julian_rN), distance
    )
{
    
#ifdef USE_NATIVE
    float inv_jx = native_recip(juliascope.x);
#else
    float inv_jx = 1.0f / juliascope.x;
#endif

    float _ATANYX = ATANYX(in);
    float julian_cn = juliascope.y * inv_jx * 0.5f;

    int t_rnd = (int)(fabs(juliascope.x) * x_rng_next_float(state));

    float sign = (t_rnd & 1) ? -1.0f : 1.0f;
#ifdef USE_FMA
    float tmpr = fma(M_TAU, t_rnd, sign * _ATANYX) * inv_jx;
#else
    float tmpr = (M_TAU * t_rnd + sign * _ATANYX) * inv_jx;
#endif

    float sa, ca;
    sincos_fast(tmpr, &sa, &ca);

#ifdef USE_NATIVE
    float r = w * native_powr(SUMSQ(in), julian_cn);
#else
    float r = w * powr(SUMSQ(in), julian_cn);
#endif

    return r * (float2)(ca, sa);
}
// ----------------------------
// 033 VAR GAUSSIAN BLUR
// ----------------------------
static float2 CL_V_GAUSSIAN_BLUR(
    const float w, 
    rng_state_t* restrict state
    )
{

    float rndG = w * (
        x_rng_next_float(state) + 
        x_rng_next_float(state) + 
        x_rng_next_float(state) + 
        x_rng_next_float(state) - 
        2.0f
        );
    
    float rndA = x_rng_next_float(state) * M_TAU;
    float sa, ca;
    sincos_fast(rndA, &sa, &ca);

    return rndG * (float2)(ca, sa);
}
// ----------------------------
// 034 VAR FAN2
// ----------------------------
static float2 CL_V_FAN2(
    const float2 in, 
    const float w, 
    const int F3C, 
    const float2 fan2 // size, rotation
    )
{
    
    float dx  = M_PI * Zeps(fan2.x * fan2.x);
    float dx2 = 0.5f * dx;
#ifdef USE_NATIVE
    float inv_dx = native_recip(dx);
#else
    float inv_dx = 1.0f / dx;
#endif

    float a = ATAN(in);
#ifdef USE_NATIVE
    float r = w * native_sqrt(SUMSQ(in));
#else
    float r = w * sqrt(SUMSQ(in));
#endif

    float ady = a + fan2.y;
    float t = ady - dx * (int)(ady * inv_dx);
#ifdef USE_FMA
    a += dx2 * fma(-2.0f, step(dx2, t), 1.0f);
#else
    a += dx2 * (1.0f - 2.0f * step(dx2, t));
#endif

    float sa, ca;
    sincos_fast(a, &sa, &ca);

    float2 v = (float2)(ca, sa);


#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        return r * v.yx;
    #else
        return r * v;
    #endif
#else
    return r * (F3C ? v.yx : v);
#endif
}
// ----------------------------
// 035 VAR RINGS2
// ----------------------------
static float2 CL_V_RINGS2(
    const float2 in, 
    const float w, 
    const float rings2val // value
    )
{

    float _SQRT = SQRT(in);
#ifdef USE_NATIVE
    float2 precalc = native_divide(in, _SQRT);
#else
    float2 precalc = in / _SQRT;
#endif
    float r = _SQRT;
    float dx = rings2val * rings2val;
#ifdef USE_NATIVE
    #ifdef USE_FMA
        r += fma(-2.0f * dx, (int)(native_divide(r + dx, 2.0f * dx)), r * (1.0f - dx));
    #else
        r += -2.0f * dx * (int)(native_divide(r + dx, 2.0f * dx)) + r * (1.0f - dx);
    #endif
#else
    #ifdef USE_FMA
        r += fma(-2.0f * dx, (int)((r + dx) / (2.0f * dx)), r * (1.0f - dx));
    #else
        r += -2.0f * dx * (int)((r + dx) / (2.0f * dx)) + r * (1.0f - dx);
    #endif
#endif
    float wr = w * r;

    return wr * precalc;
}
// ----------------------------
// 036 VAR RECTANGLES
// ----------------------------
static float2 CL_V_RECTANGLES(
    const float2 in, 
    const float w, 
    const float2 rectangles // x, y
    )
{

#ifdef USE_NATIVE
    float2 invr = native_recip(rectangles);
#else
    float2 invr = 1.0f / rectangles;
#endif

#ifdef USE_FMA
    float2 t = floor(in * invr);
    float2 m = fma(t, 2.0f * rectangles, rectangles) - in;
#else
    float2 m = (2.0f * floor(in * invr) + 1.0f) * rectangles - in;
#endif

    return w * select(
        m, 
        in, 
        rectangles == 0.0f
    );
}
// ----------------------------
// 037 VAR RADIAL BLUR
// ----------------------------
static float2 CL_V_RADIALBLUR(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float angle // angle
    )
{
    float m_spin, m_zoom;
    sincos_fast(angle * M_PI_2, &m_spin, &m_zoom);  // TO DO: compute in vex land
    
    float rndG = w * (
        x_rng_next_float(state) +
        x_rng_next_float(state) +
        x_rng_next_float(state) +
        x_rng_next_float(state) - 
        2.0f
        );

    float ra = SQRT(in);
#ifdef USE_FMA
    float tmpa = fma(m_spin, rndG, ATANYX(in));

    float sa, ca;
    sincos_fast(tmpa, &sa, &ca);

    float rz = fma(m_zoom, rndG, -1.0f);

    return fma(rz, in, ra * (float2)(ca, sa));
#else
    float tmpa = ATANYX(in) + m_spin * rndG;

    float sa, ca;
    sincos_fast(tmpa, &sa, &ca);

    float rz = m_zoom * rndG - 1.0f;

    return ra * (float2)(ca, sa) + rz * in;
#endif
}
// ----------------------------
// 038 VAR PIE
// ----------------------------
static float2 CL_V_PIE(
    const float w, 
    rng_state_t* restrict state, 
    const float4 pie  // slices, thickness, rotation
    )
{

#ifdef USE_FMA
    float sl = (int)(fma(x_rng_next_float(state), pie.x, 0.5f));
#else
    float sl = (int)(x_rng_next_float(state) * pie.x + 0.5f);
#endif

#ifdef USE_NATIVE
    float a = pie.z + native_divide(M_TAU * (sl + x_rng_next_float(state) * pie.y), pie.x);
#else
    float a = pie.z + M_TAU * (sl + x_rng_next_float(state) * pie.y) / pie.x;
#endif

    float r = w * x_rng_next_float(state);

    float sa, ca;
    sincos_fast(a, &sa, &ca);

    return r * (float2)(ca, sa);
}
// ----------------------------
// 039 VAR ARCH
// ----------------------------
static float2 CL_V_ARCH(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{
    
    float a = x_rng_next_float(state) * w * M_PI;

    float sa, ca;
    sincos_fast(a, &sa, &ca);

    float sa2 = sa * sa;

#ifdef USE_NATIVE
    
    float inv_ca = native_recip(ca);
#else
    float inv_ca = 1.0f / ca;
#endif

    return w * (float2)(
        sa, 
        sa2 * inv_ca
    );
}
// ----------------------------
// 040 VAR TANGENT
// ----------------------------
static float2 CL_V_TANGENT(
    const float2 in, 
    const float w
    )
{
#ifdef USE_NATIVE
    return w * (float2)(
        native_divide(native_sin(in.x), native_cos(in.y)), 
        native_tan(in.y)
    );
#else
    return w * (float2)(
        sin(in.x) / cos(in.y), 
        tan(in.y)
    );
#endif
}
// ----------------------------
// 041 VAR SQUARE
// ----------------------------
static float2 CL_V_SQUARE(
    const float w, 
    rng_state_t* restrict state
    )
{
    return w * (float2)(
        x_rng_next_float(state) - 0.5f, 
        x_rng_next_float(state) - 0.5f
    );
}
// ----------------------------
// 042 VAR RAYS
// ----------------------------
static float2 CL_V_RAYS(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float ang = w * x_rng_next_float(state) * M_PI;
#ifdef USE_NATIVE
    float r = w * native_recip(Zeps(SUMSQ(in)));
    float tanr = w * native_tan(ang) * r;

    return tanr * (float2)(
        native_cos(in.x), 
        native_sin(in.y)
    );
#else
    float r = w * (1.0f / Zeps(SUMSQ(in)));
    float tanr = w * tan(ang) * r;

    return tanr * (float2)(
        cos(in.x), 
        sin(in.y)
    );
#endif
}
// ----------------------------
// 043 VAR BLADE
// ----------------------------
static float2 CL_V_BLADE(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float r = w * x_rng_next_float(state) * SQRT(in);

    float sr, cr;
    sincos_fast(r, &sr, &cr);

    float wx = w * in.x;

    return wx * (float2)(
        cr + sr, 
        cr - sr
    );
}
// ----------------------------
// 044 VAR SECANT2
// ----------------------------
static float2 CL_V_SECANT2(
    const float2 in, 
    const float w
    )
{

    float r = w * SQRT(in);

#ifdef USE_NATIVE
    float cr = native_cos(r);
    float icr = native_recip(cr);
#else
    float cr = cos(r);
    float icr = 1.0f / cr;
#endif

    return w * (float2)(
        in.x, 
        select(icr - 1.0f, icr + 1.0f, cr < 0)
    );
}
// ----------------------------
// 045 VAR TWINTRIAN
// ----------------------------
static float2 CL_V_TWINTRIAN(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float r = x_rng_next_float(state) * w * SQRT(in);

    float sr, cr;
    sincos_fast(r, &sr, &cr);

    float ss = sr * sr;
#ifdef USE_NATIVE
    // diff = native_log10(ss) + cr;
    #ifdef USE_FMA
        float diff = fma(native_log(ss), 0.434294481903251827651f, cr);
    #else
        float diff = native_log(ss) * 0.434294481903251827651f + cr;
    #endif
#else
    float diff = log10(ss) + cr;
#endif
    diff = select(diff, -30.0f, !isfinite(diff));

    float wx = w * in.x;

    return wx * (float2)(
        diff,
    #ifdef USE_FMA
        fma(-sr, (float)M_PI, diff)
    #else
        diff - sr * M_PI
    #endif
    );
}
// ----------------------------
// 046 VAR TWINTRIAN
// ----------------------------
static float2 CL_V_CROSS(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

    float inxy = (in.x - in.y) * (in.x + in.y);
#ifdef USE_SPECIALIZE
    #if USE_F3C
        #ifdef USE_NATIVE
            float r = native_divide(w, Zeps(fabs(inxy)));
        #else
            float r = w / Zeps(fabs(inxy));
        #endif
    #else
        #ifdef USE_NATIVE
            float r = native_divide(w, Zeps(inxy));
        #else
            float r = w / Zeps(inxy);
        #endif
    #endif
#else
    #ifdef USE_NATIVE
        float r = native_divide(w, select(Zeps(inxy), Zeps(fabs(inxy)), F3C));
    #else
        float r = w / select(Zeps(inxy), Zeps(fabs(inxy)), F3C);
    #endif
#endif

    return r * in;
}
// ----------------------------
// 047 VAR DISC2
// ----------------------------
static float2 CL_V_DISC2(
    const float2 in, 
    const float w, 
    const float2 disc2,   // rot, twist
    const float4 disc2_pc // (F3) disc2_timespi, disc2_sinadd, disc2_cosadd
    )
{

    float t = disc2_pc.x * (in.x + in.y);

    float sr, cr;
    sincos_fast(t, &sr, &cr);

#ifdef USE_NATIVE
    float r = native_divide(w * ATAN(in), (float)M_PI);
#else
    float r = w * ATAN(in) / M_PI;
#endif

    return r * (float2)(
        sr + disc2_pc.z, 
        cr + disc2_pc.y
    );
}
// ----------------------------
// 048 VAR SUPERSHAPE
// ----------------------------
static float2 CL_V_SUPERSHAPE(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float4 supershape,  // (F3) m, rnd, holes
    const float4 supershape_n // (F3) n1, n2, n3
    )
{

    // TO DO: compute in vex land
    // I did but made no difference and I prefer to keep it here
    // so the wrangle core node in Houdini's land remain more performant.
    float ss_pm_4 = supershape.x * 0.25f;
#ifdef USE_NATIVE
    float ss_pneg1_n1 = -native_recip(supershape_n.x);
#else
    float ss_pneg1_n1 = -1.0f / supershape_n.x;
#endif
    float inv_sy = 1.0f - supershape.y;

    float _SQRT = SQRT(in);
#ifdef USE_NATIVE
    float inv_sqrt = native_recip(_SQRT);
#else
    float inv_sqrt = 1.0f / _SQRT;
#endif
#ifdef USE_FMA
    float theta = fma(ss_pm_4, ATANYX(in), (float)M_PI_4);

    float st, ct;
    sincos_fast(theta, &st, &ct);

    float rnd = fma(supershape.y, x_rng_next_float(state), fma(inv_sy, _SQRT, -supershape.z));
#else
    float theta = ss_pm_4 * ATANYX(in) + M_PI_4;

    float st, ct;
    sincos_fast(theta, &st, &ct);

    float rnd = supershape.y * x_rng_next_float(state) + inv_sy * _SQRT - supershape.z;
#endif
#ifdef USE_NATIVE
    float t = native_powr(fabs(ct), supershape_n.y) + native_powr(fabs(st), supershape_n.z);
    float r = w * rnd * native_powr(t, ss_pneg1_n1) * inv_sqrt;
#else
    float t = powr(fabs(ct), supershape_n.y) + powr(fabs(st), supershape_n.z);
    float r = w * rnd * powr(t, ss_pneg1_n1) * inv_sqrt;
#endif

    return r * in;
}
// ----------------------------
// 049 VAR FLOWER
// ----------------------------
static float2 CL_V_FLOWER(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float2 flower   // petals, holes
    )
{

    float theta = ATANYX(in);
#ifdef USE_NATIVE
    float n_theta = native_cos(flower.x * theta);
    float r = w * (x_rng_next_float(state) - flower.y) * n_theta * native_rsqrt(dot(in, in));
#else
    float n_theta = cos(flower.x * theta);
    float r = w * (x_rng_next_float(state) - flower.y) * n_theta / SQRT(in);
#endif

    return r * in;
}
// ----------------------------
// 050 VAR CONIC
// ----------------------------
static float2 CL_V_CONIC(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float2 conic    // eccentricity, holes
    )
{

    float rnd = x_rng_next_float(state) - conic.y;
    
#ifdef USE_NATIVE
    float inv_len = native_rsqrt(dot(in, in));
    float ct = in.x * inv_len;
    #ifdef USE_FMA
        float r = native_divide(w * rnd * conic.x * inv_len, fma(conic.x, ct, 1.0f));
    #else
        float r = native_divide(w * rnd * conic.x * inv_len, (1.0f + conic.x * ct));
    #endif
#else
    float inv_len = rsqrt(dot(in, in));
    float ct = in.x * inv_len;
    #ifdef USE_FMA
        float r = w * rnd * conic.x * inv_len / fma(conic.x, ct, 1.0f);
    #else
        float r = w * rnd * conic.x * inv_len / (1.0f + conic.x * ct);
    #endif
#endif

    return r * in;
}
// ----------------------------
// 051 VAR PARABOLA
// ----------------------------
static float2 CL_V_PARABOLA(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float2 parabola // height, width
    )
{

    float r = SQRT(in);

    float sr, cr;
    sincos_fast(r, &sr, &cr);

    float sr2 = sr * sr;

    return w * (float2)(
        parabola.x * sr2 * x_rng_next_float(state), 
        parabola.y * cr  * x_rng_next_float(state)
    );
}
// ----------------------------
// 052 VAR BENT2
// ----------------------------
static float2 CL_V_BENT2(
    const float2 in, 
    const float w, 
    const float2 bent2    // x, y
    )
{
    float2 r = select(in, in * bent2, in < 0.0f);

    return w * r;
}
// ----------------------------
// 053 VAR BIPOLAR - The most expensive so far
// ----------------------------
static float2 CL_V_BIPOLAR(
    const float2 in, 
    const float w, 
    const float shift // shift
    )
{

    float x2y2 = dot(in, in);
    float ps = -M_PI_2 * shift;
    
#ifdef USE_FMA
    float y = fma(0.5f, atan2(2.0f * in.y, x2y2 - 1.0f), ps);
#else
    float y = 0.5f * atan2(2.0f * in.y, x2y2 - 1.0f) + ps;
#endif

    y = y - M_PI * floor((y + M_PI_2) * M_1_PI);

    float tt = x2y2 + 1.0f;
#ifdef USE_NATIVE
    #ifdef USE_FMA
        float lx = native_log(native_divide(fma(2.0f, in.x, tt), fma(-2.0f, in.x, tt)));
    #else
        float lx = native_log(native_divide(tt + 2.0f * in.x, tt - 2.0f * in.x));
    #endif
#else
    #ifdef USE_FMA
        float lx = log((fma(2.0f, in.x, tt)) / (fma(-2.0f, in.x, tt)));   
    #else
        float lx = log((tt + 2.0f * in.x) / (tt - 2.0f * in.x));
    #endif
#endif

    return w * (float2)(
        M_1_2PI * lx,
        M_2_PI * y
    );
}
// ----------------------------
// 054 VAR BOARDERS
// ----------------------------
static float2 CL_V_BOARDERS(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float roundX  = rint(in.x);
    float roundY  = rint(in.y);

    float offsetX = in.x - roundX;
    float offsetY = in.y - roundY;

#ifdef USE_FMA
    float baseX   = fma(offsetX, 0.5f, roundX);
    float baseY   = fma(offsetY, 0.5f, roundY);
#else
    float baseX   = offsetX * 0.5f + roundX;
    float baseY   = offsetY * 0.5f + roundY;
#endif

    float rnd = x_rng_next_float(state);

    if (rnd >= 0.75f)
        return w * (float2)(baseX, baseY);

    if (fabs(offsetX) >= fabs(offsetY)) {
        // Horizontal
    #ifdef USE_NATIVE
        float invX = native_recip(offsetX);
    #else
        float invX = 1.0f / offsetX;
    #endif
        float signX = copysign(0.25f, offsetX);
        #ifdef USE_FMA
            return w * (float2)(
                baseX + signX,
                fma(signX * offsetY, invX, baseY)
            );
        #else
            return w * (float2)(
                baseX + signX, 
                baseY + signX * offsetY * invX
            );
        #endif

    } else {
        // Vertical
    #ifdef USE_NATIVE
        float invY = native_recip(offsetY);
    #else
        float invY = 1.0f / offsetY;
    #endif
        float signY = copysign(0.25f, offsetY);
        #ifdef USE_FMA
            return w * (float2)(
                fma(signY * offsetX, invY, baseX),
                baseY + signY
            );
        #else
            return w * (float2)(
                baseX + signY * offsetX * invY, 
                baseY + signY
            );
        #endif
    }
}
// ----------------------------
// 055 VAR BUTTERFLY
// ----------------------------
static float2 CL_V_BUTTERFLY(
    const float2 in, 
    const float w
    )
{

    float wx = w * 1.3029400317411197908970256609023f;
    float y2 = 2.0f * in.y;
#ifdef USE_NATIVE
    #ifdef USE_FMA
        float r = wx * native_sqrt(native_divide(fabs(in.y * in.x), (Zeps(fma(in.x, in.x, y2 * y2)))));
    #else
        float r = wx * native_sqrt(native_divide(fabs(in.y * in.x), (Zeps(in.x * in.x + y2 * y2))));
    #endif
#else
    #ifdef USE_FMA
        float r = wx * sqrt(fabs(in.y * in.x) / (Zeps(fma(in.x, in.x, y2 * y2))));
    #else
        float r = wx * sqrt(fabs(in.y * in.x) / (Zeps(in.x * in.x + y2 * y2)));
    #endif
#endif

    return r * (float2)(in.x, y2);
}
// ----------------------------
// 056 VAR CELL
// ----------------------------
static float2 CL_V_CELL(
    const float2 in, 
    const float w, 
    const float size  // size
    )
{

#ifdef USE_NATIVE
    float inv_cell_size = native_recip(size);
#else
    float inv_cell_size = 1.0f / size;
#endif

    float x = floor(in.x * inv_cell_size);
    float y = floor(in.y * inv_cell_size);

#ifdef USE_FMA
    float dx = fma(-x, size, in.x);
    float dy = fma(-y, size, in.y);
#else
    float dx = in.x - x * size;
    float dy = in.y - y * size;
#endif

#ifdef USE_NATIVE
    int ix = (int)x;
    int iy = (int)y;

    ix = (ix << 1) ^ (ix >> 31);
    iy = (iy << 1) ^ (iy >> 31);

    #ifdef USE_FMA
        return (float2)(
            w * fma((float)ix, size, dx),
            -w * fma((float)iy, size, dy)
        );
    #else
        return (float2)(
            w * ((float)ix * size + dx),
            -w * ((float)iy * size + dy)
        );
    #endif

#else
    
    if(y >= 0){
        if(x >= 0){
            y *= 2.0f;
            x *= 2.0f;
        }
        else{
            y *= 2.0f;
        #ifdef USE_FMA
            x = -fma(2.0f, x, 1.0f);
        #else
            x = -(2.0f * x + 1.0f);
        #endif
        }
    }
    else{
        if(x >= 0){
        #ifdef USE_FMA
            y = -fma(2.0f, y, 1.0f);
        #else
            y = -(2.0f * y + 1.0f);
        #endif
            x *= 2.0f;
        }
        else{
        #ifdef USE_FMA
            y = -fma(2.0f, y, 1.0f);
            x = -fma(2.0f, x, 1.0f);
        #else
            y = -(2.0f * y + 1.0f);
            x = -(2.0f * x + 1.0f);
        #endif
        }
    }
    #ifdef USE_FMA
        return (float2)(
            w * fma(x, size, dx), 
            -(w * fma(y, size, dy))
        );
    #else
        return (float2)(
            w * (dx + x * size), 
            -(w * (dy + y * size))
        );
    #endif

#endif
}
// ----------------------------
// 057 VAR CPOW
// ----------------------------
static float2 CL_V_CPOW(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float4 cpow // power, r, i
    )
{

    float aa = ATANYX(in);
#ifdef USE_NATIVE
    float lnr = 0.5f * native_log(SUMSQ(in));
    float va = native_divide((float)M_TAU, cpow.x);
    float vc = native_divide(cpow.y, cpow.x);
    float vd = native_divide(cpow.z, cpow.x);
#else
    float lnr = 0.5f * log(SUMSQ(in));
    float va = M_TAU  / cpow.x;
    float vc = cpow.y / cpow.x;
    float vd = cpow.z / cpow.x;
#endif
#ifdef USE_FMA
    float term = va * floor(cpow.x * x_rng_next_float(state));
    float ang = fma(vc, aa, fma(vd, lnr, term));
#else
    float ang = vc * aa + vd * lnr + va * floor(cpow.x * x_rng_next_float(state));
#endif
#ifdef USE_NATIVE
    #ifdef USE_FMA
        float mm = w * native_exp(fma(vc, lnr, -vd * aa));
    #else
        float mm = w * native_exp(vc * lnr - vd * aa);
    #endif
#else
    #ifdef USE_FMA
        float mm = w * exp(fma(vc, lnr, -vd * aa));
    #else
        float mm = w * exp(vc * lnr - vd * aa);
    #endif
#endif

    float sa, ca;
    sincos_fast(ang, &sa, &ca);

    return mm * (float2)(ca, sa);
}
// ----------------------------
// 058 VAR EDISC
// ----------------------------
static float2 CL_V_EDISC(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

    float tmp  = SUMSQ(in) + 1.0f;
    float tmp2 = 2.0f * in.x;
#ifdef USE_NATIVE
    float r1 = native_sqrt(tmp + tmp2);
    float r2 = native_sqrt(tmp - tmp2);
#else
    float r1 = sqrt(tmp + tmp2);
    float r2 = sqrt(tmp - tmp2);
#endif

    float xmax = fmax((r1 + r2) * 0.5f, 1.0f);

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        #ifdef USE_NATIVE
            float t = native_sqrt(xmax - 1.0f);
            float aa1 = native_log(xmax + t);
            float aa2 = -acos(clamp(native_divide(in.x, xmax), -1.0f, 1.0f));
        #else
            float t = sqrt(xmax - 1.0f);
            float aa1 = log(xmax + t);
            float aa2 = -acos(clamp(in.x / xmax, -1.0f, 1.0f));
        #endif
    #else
        #ifdef USE_NATIVE
            float t = native_sqrt(xmax - 1.0f);
            float aa1 = native_log(xmax + t);
            float aa2 = acos(clamp(native_divide(in.x, xmax), -1.0f, 1.0f));
        #else
            float t = sqrt(xmax - 1.0f);
            float aa1 = log(xmax + t);
            float aa2 = acos(clamp(in.x / xmax, -1.0f, 1.0f));
        #endif
    #endif
#else
    #ifdef USE_NATIVE
        float t = native_sqrt(xmax - 1.0f);
        float aa1 = native_log(xmax + t);
        #ifdef USE_FMA
            float aa2 = fma(-2.0f, (float)F3C, 1.0f) * acos(clamp(native_divide(in.x, xmax), -1.0f, 1.0f));
        #else
            float aa2 = (1.0f - 2.0f * (float)F3C) * acos(clamp(native_divide(in.x, xmax), -1.0f, 1.0f));
        #endif
    #else
        float t = sqrt(xmax - 1.0f);
        float aa1 = log(xmax + t);
        #ifdef USE_FMA
            float aa2 = fma(-2.0f, (float)F3C, 1.0f) * acos(clamp(in.x / xmax, -1.0f, 1.0f));
        #else
            float aa2 = (1.0f - 2.0f * (float)F3C) * acos(clamp(in.x / xmax, -1.0f, 1.0f));
        #endif
    #endif
#endif

#ifdef USE_NATIVE
    float e = native_exp(aa2);
    float ei = native_recip(e);
#else
    float e = exp(aa2);
    float ei = 1.0f / e;
#endif
    float snhu = 0.5f * (e - ei);
    float cshu = 0.5f * (e + ei);

    float ww = w * 0.086424247393025485907f;  // precomputed 1/11.57034632

    float snv, csv;
    sincos_fast(aa1, &snv, &csv);
    snv = (in.y > 0.0f) ? -snv : snv;

    return ww * (float2)(
        cshu * csv, 
        snhu * snv
    );
}
// ----------------------------
// 059 VAR ELLIPTIC
// ----------------------------
static float2 CL_V_ELLIPTIC(
    const float2 in, 
    const float w
    )
{

    float x2 = 2.0f * in.x;
    float sq = SUMSQ(in);
    float u = sq + x2;
    float v = sq - x2;

    float xmaxm1 = 0.5f * (Sqrt1pm1(u) + Sqrt1pm1(v));
#ifdef USE_NATIVE
    float a = native_divide(in.x, (1.0f + xmaxm1));
    float ssx = native_sqrt(fmax(xmaxm1, 0.0f));
#else
    float a = in.x / (1.0f + xmaxm1);
    float ssx = sqrt(fmax(xmaxm1, 0.0f));
#endif

    float wscale = w * M_2_PI;
    float logterm = log1p(xmaxm1 + ssx);
    float y = wscale * copysign(logterm, in.y);

    return (float2)(
        wscale * asin(clamp(a, -1.0f, 1.0f)),
        y
    );
}
// ----------------------------
// 060 VAR NOISE
// ----------------------------
static float2 CL_V_NOISE(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float tmpr = x_rng_next_float(state) * M_TAU;

    float sr, cr;
    sincos_fast(tmpr, &sr, &cr);

    float r = w * x_rng_next_float(state);

    return r * in * (float2)(cr, sr);
}
// ----------------------------
// 061 VAR ESCHER
// ----------------------------
static float2 CL_V_ESCHER(
    const float2 in, 
    const float w, 
    const int F3C, 
    const float beta  // beta
    )
{
    
#ifdef USE_NATIVE
    float lnr = 0.5f * native_log(SUMSQ(in));
#else
    float lnr = 0.5f * log(SUMSQ(in));
#endif

    float seb, ceb;
    sincos_fast(beta, &seb, &ceb);

    float vc = 0.5f * (1.0f + ceb);
    float vd = 0.5f * seb;

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float aa = ATAN(in.yx);
    #else
        float aa = ATAN(in);
    #endif
#else
    float2 _in = F3C ? in.yx : in;
    float aa = ATAN(_in);
#endif

#ifdef USE_FMA
    float exp_arg = fma(vc, lnr, -vd * aa);
#else
    float exp_arg = vc * lnr - vd * aa;
#endif

#ifdef USE_FMA
    float nn = fma(vc, aa, vd * lnr);
#else
    float nn = vc * aa + vd * lnr;
#endif

    float sn, cn;
    sincos_fast(nn, &sn, &cn);

#ifdef USE_NATIVE
    float mm = w * native_exp(exp_arg);
#else
    float mm = w * exp(exp_arg);
#endif

    return mm * (float2)(cn, sn);
}
// ----------------------------
// 062 VAR FOCI
// ----------------------------
static float2 CL_V_FOCI(
    const float2 in, 
    const float w
    )
{

#ifdef USE_NATIVE
    float expx = 0.5f * native_exp(in.x);
    float expnx = 0.25f * native_recip(Zeps(expx));
#else
    float expx = 0.5f * exp(in.x);
    float expnx = 0.25f * (1.0f / Zeps(expx));
#endif

    float sn, cn;
    sincos_fast(in.y, &sn, &cn);

#ifdef USE_NATIVE
    float tmp = w * native_recip(Zeps(expx + expnx - cn));
#else
    float tmp = w * (1.0f / Zeps(expx + expnx - cn));
#endif

    return tmp * (float2)(
        expx - expnx, 
        sn
    );
}
// ----------------------------
// 063 VAR LAZYSUSAN
// ----------------------------
static float2 CL_V_LAZYSUSAN(
    const float2 in, 
    const float w, 
    const float4 lazysusan,   // spin, twist, space
    const float2 lazy         // x, y
    )
{

    float xx = in.x - lazy.x;
    float yy = in.y + lazy.y;
    float r = SQRT((float2)(xx, yy));

    if(r < w){
        float a = ATANYX((float2)(xx, yy)) + lazysusan.x + lazysusan.y * (w - r);

        float sa, ca;
        sincos_fast(a, &sa, &ca);

        r = w * r;

        return r * (float2)(ca, sa) + (float2)(lazy.x, -lazy.y);

    }
    else{

    #ifdef USE_NATIVE
        r = w * (1.0f + native_divide(lazysusan.z, r));
    #else
        r = w * (1.0f + lazysusan.z / r);
    #endif

        return r * (float2)(xx, yy) + (float2)(lazy.x, -lazy.y);

    }
}
// ----------------------------
// 064 VAR LOONIE
// ----------------------------
static float2 CL_V_LOONIE(
    const float2 in, 
    const float w
    )
{

    float r2 = SUMSQ(in);
    float w2 = w * w;

    if(r2 < w2){
#ifdef USE_NATIVE
        float r = w * native_sqrt(native_divide(w2, r2) - 1.0f);
#else
        float r = w * sqrt(w2 / r2 - 1.0f);
#endif
        return r * in;
    }
    else{
        return w * in;
    }
}
// ----------------------------
// 065 VAR PREBLUR
// Not dispached but hard coded inside the Chaos Game instead
// ----------------------------
static float2 CL_V_PREBLUR(
    const float w, 
    rng_state_t* restrict state
    )
{
    
    float rndG = w * (
        x_rng_next_float(state) + 
        x_rng_next_float(state) + 
        x_rng_next_float(state) + 
        x_rng_next_float(state) - 
        2.0f
        );

    float rndA = x_rng_next_float(state) * M_TAU;
    float sa, ca;
    sincos_fast(rndA, &sa, &ca);

    return rndG * (float2)(ca, sa);
}
// ----------------------------
// 066 VAR MODULUS
// ----------------------------
static float2 CL_V_MODULUS(
    const float2 in, 
    const float w, 
    const float2 modulus  // x, y
    )
{
    
    float2 period = 2.0f * modulus;

#ifdef USE_NATIVE
    float2 invPeriod = native_recip(period);
#else
    float2 invPeriod = 1.0f / period;
#endif

    float2 a = in + modulus;
    float2 b = modulus - in;
    float2 qa = trunc(a * invPeriod);
    float2 qb = trunc(b * invPeriod);

#ifdef USE_FMA
    float2 branchA = fma(-qa, period, in);
    float2 branchB = fma(qb, period, in);
#else
    float2 branchA = in - qa * period;
    float2 branchB = in + qb * period;
#endif

    float2 result = select(in, branchB, in < -modulus);
    result = select(result, branchA, in > modulus);

    return w * result;
}
// ----------------------------
// 067 VAR OSCOPE
// ----------------------------
static float2 CL_V_OSCOPE(
    const float2 in, 
    const float w, 
    const float4 oscope   // frequency, amplitude, damping, separation
    )
{

    float tpf = M_TAU * oscope.x;
    float absx = fabs(in.x);
#ifdef USE_NATIVE
    float cosval = native_cos(tpf * in.x);
    float decay = (oscope.z == 0.0f) ? 1.0f : native_exp(-absx * oscope.z);
#else
    float cosval = cos(tpf * in.x);
    float decay = (oscope.z == 0.0f) ? 1.0f : exp(-absx * oscope.z);
#endif

#ifdef USE_FMA
    float t = fma(oscope.y * decay, cosval, oscope.w);
#else
    float t = oscope.y * decay * cosval + oscope.w;
#endif

    float2 flipped = w * (float2)(in.x, -in.y);
    float2 normal  = w * in;

    float cond = (fabs(in.y) <= t) ? 1.0f : 0.0f;
#ifdef USE_FMA
    return fma(normal, 1.0f - cond, flipped * cond);
#else
    return normal * (1.0f - cond) + flipped * cond;
#endif
}
// ----------------------------
// 068 VAR POLAR2
// ----------------------------
static float2 CL_V_POLAR2(
    const float2 in, 
    const float w
    )
{
    
#ifdef USE_NATIVE
    float p2v = native_divide(w, (float)M_PI);
    return (float2)(
        p2v * ATAN(in), 
        (0.5f * p2v) * native_log(SUMSQ(in))
    );
#else
    float p2v = w / M_PI;
    return (float2)(
        p2v * ATAN(in), 
        (0.5f * p2v) * log(SUMSQ(in))
    );
#endif
}
// ----------------------------
// 069 VAR POPCORN2
// ----------------------------
static float2 CL_V_POPCORN2(
    const float2 in, 
    const float w, 
    const float pop2c,    // c
    const float2 pop2     // x, y
    )
{
#ifdef USE_NATIVE
    return w * (in + pop2 * (float2)(
        native_sin(SafeTan(in.y * pop2c)), 
        native_sin(SafeTan(in.x * pop2c))
        )
    );
#else
    return w * (in + pop2 * (float2)(
        sin(SafeTan(in.y * pop2c)), 
        sin(SafeTan(in.x * pop2c))
        )
    );
#endif
}
// ----------------------------
// 070 VAR SCRY
// ----------------------------
static float2 CL_V_SCRY(
    const float2 in, 
    const float w
    )
{

    float t = SUMSQ(in);
#ifdef USE_NATIVE
    float val = (SQRT(in) * (t + native_recip(Zeps(w))));
    float r = native_recip(val);
#else
    float val = (SQRT(in) * (t + 1.0f / Zeps(w)));
    float r = 1.0f / val;
#endif

    return r * in;
}
// ----------------------------
// 071 VAR SEPARATION
// ----------------------------
static float2 CL_V_SEPARATION(
    const float2 in, 
    const float w, 
    const float2 sep, // x, y 
    const float2 ins  // inside_x, inside_y
    )
{

    float sx2 = sep.x * sep.x;
    float sy2 = sep.y * sep.y;
#ifdef USE_NATIVE
    #ifdef USE_FMA
        float sqrt_sx2 = native_sqrt(fma(in.x, in.x, sx2));
        float sqrt_sy2 = native_sqrt(fma(in.y, in.y, sy2));
    #else
        float sqrt_sx2 = native_sqrt(in.x * in.x + sx2);
        float sqrt_sy2 = native_sqrt(in.y * in.y + sy2);
    #endif
#else
    #ifdef USE_FMA
        float sqrt_sx2 = sqrt(fma(in.x, in.x, sx2));
        float sqrt_sy2 = sqrt(fma(in.y, in.y, sy2));
    #else
        float sqrt_sx2 = sqrt(in.x * in.x + sx2);
        float sqrt_sy2 = sqrt(in.y * in.y + sy2);
    #endif
#endif
    float insx = in.x * ins.x;
    float insy = in.y * ins.y;

    float sx = (in.x > 0.0f) ? 1.0f : -1.0f;
    float sy = (in.y > 0.0f) ? 1.0f : -1.0f;

    #ifdef USE_FMA
        float x = w * fma(sx, sqrt_sx2, -insx);
        float y = w * fma(sy, sqrt_sy2, -insy);
    #else
        float x = w * (sx * sqrt_sx2 - insx);
        float y = w * (sy * sqrt_sy2 - insy);
    #endif

    return (float2)(x, y);
}
// ----------------------------
// 072 VAR SPLIT
// ----------------------------
static float2 CL_V_SPLIT(
    const float2 in, 
    const float w, 
    const float2 split    // x, y
    )
{
#ifdef USE_NATIVE
    float tx, ty, sx, sy;

    #ifdef USE_FMA
        tx = floor(fma(in.x, split.x, 0.5f));
        ty = floor(fma(in.y, split.y, 0.5f));
        sx = fma(-2.0f, (float)((int)tx & 1), 1.0f);
        sy = fma(-2.0f, (float)((int)ty & 1), 1.0f);
    #else
        tx = floor(in.x * split.x + 0.5f);
        ty = floor(in.y * split.y + 0.5f);
        sx = 1.0f - 2.0f * (float)((int)tx & 1);
        sy = 1.0f - 2.0f * (float)((int)ty & 1);
    #endif

    return w * in * (float2)(sy, sx);

#else
    float x, y;

    if(cos(in.x * split.x * M_PI) >= 0) y = w * in.y;
    else y = w * -in.y;
    if(cos(in.y * split.y * M_PI) >= 0) x = w * in.x;
    else x = w * -in.x;

    return (float2)(x, y);
#endif
}
// ----------------------------
// 073 VAR SPLITS
// ----------------------------
static float2 CL_V_SPLITS(
    const float2 in, 
    const float w, 
    const float2 splits   // x, y
    )
{
    #ifdef USE_FMA
        float2 s = fma(2.0f, step(0.0f, in), -1.0f);
        return w * fma(s, splits, in);
    #else
        float2 s = 2.0f * step(0.0f, in) - 1.0f;
        return w * (in + s * splits);
    #endif
}
// ----------------------------
// 074 VAR STRIPES
// ----------------------------
static float2 CL_V_STRIPES(
    const float2 in, 
    const float w, 
    const float2 stripes  // space, warp
    )
{

    float roundx = floor(in.x + 0.5f);
    float offsetx = in.x - roundx;
#ifdef USE_FMA
    return w * (float2)(
        fma(offsetx, (1.0f - stripes.x), roundx), 
        fma(offsetx, offsetx * stripes.y, in.y)
    );
#else
    return w * (float2)(
        (offsetx * (1.0f - stripes.x) + roundx), 
        (in.y + offsetx * offsetx * stripes.y)
    );
#endif
}
// ----------------------------
// 075 VAR WEDGE
// ----------------------------
static float2 CL_V_WEDGE(
    const float2 in, 
    const float w, 
    const float4 wedge    // swirl, angle, hole, count
    )
{

    float m_CompFac = 1 - wedge.y * wedge.w * M_1_2PI;
    float r = SQRT(in);
    float a = ATANYX(in) + wedge.x * r;

#ifdef USE_FMA
    float cc = floor(fma(wedge.w, a, (float)M_PI) * M_1_2PI);
    a = fma(a, m_CompFac, cc * wedge.y);
#else
    float cc = floor( (wedge.w * a + M_PI) * M_1_2PI );
    a = a * m_CompFac + cc * wedge.y;
#endif
    r = w * (r + wedge.z);
#ifdef USE_NATIVE
    return r * (float2)(
        native_cos(a), 
        native_sin(a)
    );
#else
    return r * (float2)(
        cos(a), 
        sin(a)
    );
#endif
}
// ----------------------------
// 076 VAR WEDGEJULIA
// ----------------------------
static float2 CL_V_WEDGEJULIA(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float4 wedgejulia   // power, angle, dist, count
    )
{

    float wedgeJulia_rN = fabs(wedgejulia.x);
    
#ifdef USE_NATIVE
    float t_rnd = (int)((wedgeJulia_rN) * x_rng_next_float(state));
    #ifdef USE_FMA
        float a = native_divide(fma(M_TAU, t_rnd, ATANYX(in)), wedgejulia.x);
    #else
        float a = native_divide(ATANYX(in) + M_TAU * t_rnd, wedgejulia.x);
    #endif
#else
    float t_rnd = (int)((wedgeJulia_rN) * x_rng_next_float(state));
    #ifdef USE_FMA
        float a = fma(M_TAU, t_rnd, ATANYX(in)) / wedgejulia.x;
    #else
        float a = (ATANYX(in) + M_TAU * t_rnd) / wedgejulia.x;
    #endif
#endif

#ifdef USE_FMA
    float cc = floor(fma(wedgejulia.w, a, (float)M_PI) * M_1_2PI);
#else
    float cc = floor( (wedgejulia.w * a + M_PI) * M_1_2PI );
#endif

    float wedgeJulia_cf = 1.0f - wedgejulia.y * wedgejulia.w * M_1_2PI;

    a = a * wedgeJulia_cf + cc * wedgejulia.y;

    float sa, ca;
    sincos_fast(a, &sa, &ca);

#ifdef USE_NATIVE
    float wedgeJulia_cn = native_divide(wedgejulia.z, wedgejulia.x * 2.0f);
    float rr = w * native_powr(SUMSQ(in), wedgeJulia_cn);
#else
    float wedgeJulia_cn = wedgejulia.z / (wedgejulia.x * 2.0f);
    float rr = w * powr(SUMSQ(in), wedgeJulia_cn);
#endif

    return rr * (float2)(ca, sa);
}
// ----------------------------
// 077 VAR WEDGESPH
// ----------------------------
static float2 CL_V_WEDGESPH(
    const float2 in, 
    const float w, 
    const float4 wedgesph // swirl, angle, hole, count
    )
{

#ifdef USE_NATIVE
    float r = native_recip(Zeps(SQRT(in)));
#else
    float r = 1.0f / Zeps(SQRT(in));
#endif

    float a = ATANYX(in) + wedgesph.x * r;
#ifdef USE_FMA
    float cc = floor(fma(wedgesph.w, a, (float)M_PI) * M_1_2PI);
#else
    float cc = floor( (wedgesph.w * a + M_PI) * M_1_2PI );
#endif

    float comp_fac = 1.0f - wedgesph.y * wedgesph.w * M_1_2PI;
#ifdef USE_FMA
    a = fma(a, comp_fac, cc * wedgesph.y);
#else
    a = a * comp_fac + cc * wedgesph.y;
#endif

    float sa, ca;
    sincos_fast(a, &sa, &ca);
    r = w * (r + wedgesph.z);

    return r * (float2)(ca, sa);
}
// ----------------------------
// 078 VAR WHORL
// ----------------------------
static float2 CL_V_WHORL(
    const float2 in, 
    const float w, 
    const float2 whorl    // inside, outside
    )
{

    float r = SQRT(in);
#ifdef USE_NATIVE
    float2 Owmr = native_divide(whorl, (w - r));
#else
    float2 Owmr = whorl / (w - r);
#endif
    float base = ATANYX(in);
    float a = base + select(Owmr.y, Owmr.x, r < w);

    float sa, ca;
    sincos_fast(a, &sa, &ca);
    
    return w * r * (float2)(ca, sa);
}
// ----------------------------
// 079 VAR WAVES2
// ----------------------------
static float2 CL_V_WAVES2(
    const float2 in, 
    const float w, 
    const float2 scl,     // scale x, scale y
    const float2 freq     // frequency x, frequency y
    )
{
#ifdef USE_NATIVE
    #ifdef USE_FMA
        return w * fma(scl, native_sin(in.yx * freq), in);
    #else
        return w * (in + scl * native_sin(in.yx * freq));
    #endif
#else
    #ifdef USE_FMA
        return w * fma(scl, sin(in.yx * freq), in);
    #else
        return w * (in + scl * sin(in.yx * freq));
    #endif
#endif
}
// ----------------------------
// 080 VAR EXP
// ----------------------------
static float2 CL_V_EXP(
    const float2 in, 
    const float w
    )
{

#ifdef USE_NATIVE
    float expe = w * native_exp(in.x);
#else
    float expe = w * exp(in.x);
#endif

    float sy, cy;
    sincos_fast(in.y, &sy, &cy);

    return expe * (float2)(cy, sy);
}
// ----------------------------
// 081 VAR LOG
// ----------------------------
static float2 CL_V_LOG(
    const float2 in, 
    const float w
    )
{
#ifdef USE_NATIVE
    return w * (float2)(
        0.5 * native_log(SUMSQ(in)), 
        ATANYX(in)
    );
#else
    return w * (float2)(
        0.5 * log(SUMSQ(in)), 
        ATANYX(in)
    );
#endif
}
// ----------------------------
// 082 VAR SIN
// ----------------------------
static float2 CL_V_SIN(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        #ifdef USE_NATIVE
            return w * (float2)(
                native_sin(in.x) * cosh(in.y),
                native_cos(in.x) * sinh(in.y)
            );
        #else
            return w * (float2)(
                sin(in.x) * cosh(in.y),
                cos(in.x) * sinh(in.y)
            );
        #endif
    #else
        float2 xy = in * (float)M_PI_2;
        #ifdef USE_NATIVE
            return w * (float2)(
                native_sin(xy.x) * cosh(xy.y),
                native_cos(xy.x) * sinh(xy.y)
            );
        #else
            return w * (float2)(
                sin(xy.x) * cosh(xy.y),
                cos(xy.x) * sinh(xy.y)
            );
        #endif
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_2);
    #ifdef USE_NATIVE
        return w * (float2)(
            native_sin(xy.x) * cosh(xy.y),
            native_cos(xy.x) * sinh(xy.y)
        );
    #else
        return w * (float2)(
            sin(xy.x) * cosh(xy.y),
            cos(xy.x) * sinh(xy.y)
        );
    #endif
#endif
}
// ----------------------------
// 083 VAR COS
// ----------------------------
static float2 CL_V_COS(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        #ifdef USE_NATIVE
            return w * (float2)(
                native_cos(in.x)  * cosh(in.y),
                -native_sin(in.x) * sinh(in.y)
            );
        #else
            return w * (float2)(
                cos(in.x)  * cosh(in.y),
                -sin(in.x) * sinh(in.y)
            );
        #endif
    #else
        float2 xy = in * (float)M_PI_2;
        #ifdef USE_NATIVE
            return w * (float2)(
                native_cos(xy.x)  * cosh(xy.y),
                -native_sin(xy.x) * sinh(xy.y)
            );
        #else
            return w * (float2)(
                cos(xy.x)  * cosh(xy.y),
                -sin(xy.x) * sinh(xy.y)
            );
        #endif
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_2);
    #ifdef USE_NATIVE
        return w * (float2)(
            native_cos(xy.x)  * cosh(xy.y),
            -native_sin(xy.x) * sinh(xy.y)
        );
    #else
        return w * (float2)(
            cos(xy.x)  * cosh(xy.y),
            -sin(xy.x) * sinh(xy.y)
        );
    #endif
#endif
}
// ----------------------------
// 084 VAR TAN
// ----------------------------
static float2 CL_V_TAN(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float tansin, tancos;
        sincos_fast(2.0f * in.x, &tansin, &tancos);

        float iny2 = 2.0f * in.y;
        float tansinh = sinh(iny2);
        float tancosh = cosh(iny2);
        #ifdef USE_NATIVE
            float den = w * native_recip(Zeps(tancos + tancosh));
        #else
            float den = w / Zeps(tancos + tancosh);
        #endif
            return den * (float2)(tansin, tansinh);
    #else
        float2 xy = in * (float)M_PI_2;

        #ifdef USE_NATIVE
            float den = native_divide(w, Zeps(native_cos(xy.x) + cosh(xy.y)));
            return den * (float2)(
                native_sin(xy.x), 
                sinh(xy.y)
            );
        #else
            float den = w / Zeps(cos(xy.x) + cosh(xy.y));
            return den * (float2)(
                sin(xy.x), 
                sinh(xy.y)
            );
        #endif
    #endif
#else
    if(F3C){
        float tansin, tancos;
        sincos_fast(2.0f * in.x, &tansin, &tancos);

        float iny2 = 2.0f * in.y;
        float tansinh = sinh(iny2);
        float tancosh = cosh(iny2);
    #ifdef USE_NATIVE
        float den = w * native_recip(Zeps(tancos + tancosh));
    #else
        float den = w / Zeps(tancos + tancosh);
    #endif
        return den * (float2)(tansin, tansinh);
    }
    else{
        float2 xy = in * (float)M_PI_2;

    #ifdef USE_NATIVE
        float den = native_divide(w, Zeps(native_cos(xy.x) + cosh(xy.y)));
        return den * (float2)(
            native_sin(xy.x), 
            sinh(xy.y)
        );
    #else
        float den = w / Zeps(cos(xy.x) + cosh(xy.y));
        return den * (float2)(
            sin(xy.x), 
            sinh(xy.y)
        );
    #endif
    }
#endif
}
// ----------------------------
// 085 VAR SEC
// ----------------------------
static float2 CL_V_SEC(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float secsin, seccos;
        sincos_fast(in.x, &secsin, &seccos);

        float secsinh = sinh(in.y);
        float seccosh = cosh(in.y);
        float2 xy2 = in * 2.0f;
    #else
        float2 xy = in * (float)M_PI;

        float secsin, seccos;
        sincos_fast(xy.x, &secsin, &seccos);

        float secsinh = sinh(xy.y);
        float seccosh = cosh(xy.y);
        float2 xy2 = xy * 2.0f;
    #endif

#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI);

    float secsin, seccos;
    sincos_fast(xy.x, &secsin, &seccos);

    float secsinh = sinh(xy.y);
    float seccosh = cosh(xy.y);
    float2 xy2 = xy * 2.0f;
#endif

#ifdef USE_NATIVE
    float den = w * (native_divide(2.0f, Zeps(native_cos(xy2.x) + cosh(xy2.y))));
#else
    float den = w * (2.0f / Zeps(cos(xy2.x) + cosh(xy2.y)));
#endif

    return den * (float2)(
        seccos * seccosh, 
        secsin * secsinh
    );
}
// ----------------------------
// 086 VAR CSC
// ----------------------------
static float2 CL_V_CSC(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float cscsin, csccos;
        sincos_fast(in.x, &cscsin, &csccos);

        float cscsinh = sinh(in.y);
        float csccosh = cosh(in.y);
        float2 xy2 = in * 2.0f;
    #else
        float2 xy = in * (float)M_PI_2;

        float cscsin, csccos;
        sincos_fast(xy.x, &cscsin, &csccos);

        float cscsinh = sinh(xy.y);
        float csccosh = cosh(xy.y);
        float2 xy2 = xy * 2.0f;
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_2);

    float cscsin, csccos;
    sincos_fast(xy.x, &cscsin, &csccos);

    float cscsinh = sinh(xy.y);
    float csccosh = cosh(xy.y);
    float2 xy2 = xy * 2.0f;
#endif

#ifdef USE_NATIVE
    float den = native_divide(w * 2.0f, Zeps(cosh(xy2.y) - native_cos(xy2.x)));
#else
    float den = w * 2.0f / Zeps(cosh(xy2.y) - cos(xy2.x));
#endif

    float y_sign = F3C ? -1.0f : 1.0f;

    return den * (float2)(
        cscsin * csccosh, 
        y_sign * csccos * cscsinh
    );
}
// ----------------------------
// 087 VAR COT
// ----------------------------
static float2 CL_V_COT(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float2 xy = in * 2.0f;

        float cotsin, cotcos;
        sincos_fast(xy.x, &cotsin, &cotcos);

        float cotsinh = sinh(xy.y);
        float cotcosh = cosh(xy.y);
    #else
        float2 xy = in * (float)M_PI_2;

        float cotsin, cotcos;
        sincos_fast(xy.x, &cotsin, &cotcos);

        float cotsinh = sinh(xy.y);
        float cotcosh = cosh(xy.y);
    #endif
#else
    float2 xy = in * (F3C ? 2.0f : (float)M_PI_2);

    float cotsin, cotcos;
    sincos_fast(xy.x, &cotsin, &cotcos);

    float cotsinh = sinh(xy.y);
    float cotcosh = cosh(xy.y);
#endif

#ifdef USE_NATIVE
    float den = native_divide(w, Zeps(cotcosh - cotcos));
#else
    float den = w / Zeps(cotcosh - cotcos);
#endif

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        return den * (float2)(
            cotsin, 
            -cotsinh
        );
    #else
        return den * (float2)(
            cotsin, 
            cotsinh
        );
    #endif
#else
    float y_sign = F3C ? -1.0f : 1.0f;
    return den * (float2)(
        cotsin, 
        y_sign * cotsinh
    );
#endif
}
// ----------------------------
// 088 VAR SINH
// ----------------------------
static float2 CL_V_SINH(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float sinhsin, sinhcos;
        sincos_fast(in.y, &sinhsin, &sinhcos);

        float sinhsinh = sinh(in.x);
        float sinhcosh = cosh(in.x);
    #else
        float2 xy = in * (float)M_PI_4;

        float sinhsin, sinhcos;
        sincos_fast(xy.y, &sinhsin, &sinhcos);

        float sinhsinh = sinh(xy.x);
        float sinhcosh = cosh(xy.x);
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_4);

    float sinhsin, sinhcos;
    sincos_fast(xy.y, &sinhsin, &sinhcos);

    float sinhsinh = sinh(xy.x);
    float sinhcosh = cosh(xy.x);
#endif

    return w * (float2)(
        sinhsinh * sinhcos, 
        sinhcosh * sinhsin
    );
}
// ----------------------------
// 089 VAR COSH
// ----------------------------
static float2 CL_V_COSH(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float coshsin, coshcos;
        sincos_fast(in.y, &coshsin, &coshcos);

        float coshsinh = sinh(in.x);
        float coshcosh = cosh(in.x);
    #else
        float2 xy = in * (float)M_PI_2;

        float coshsin, coshcos;
        sincos_fast(xy.y, &coshsin, &coshcos);

        float coshsinh = sinh(xy.x);
        float coshcosh = cosh(xy.x);
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_2);

    float coshsin, coshcos;
    sincos_fast(xy.y, &coshsin, &coshcos);

    float coshsinh = sinh(xy.x);
    float coshcosh = cosh(xy.x);
#endif

    return w * (float2)(
        coshcosh * coshcos, 
        coshsinh * coshsin
    );
}
// ----------------------------
// 090 VAR TANH
// ----------------------------
static float2 CL_V_TANH(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float2 xy = in * 2.0f;

        float tanhsin, tanhcos;
        sincos_fast(xy.y, &tanhsin, &tanhcos);

        float tanhsinh = sinh(xy.x);
        float tanhcosh = cosh(xy.x);
    #else
        float2 xy = in * (float)M_PI_2;

        float tanhsin, tanhcos;
        sincos_fast(xy.y, &tanhsin, &tanhcos);

        float tanhsinh = sinh(xy.x);
        float tanhcosh = cosh(xy.x);
    #endif
#else
    float2 xy = in * (F3C ? 2.0f : (float)M_PI_2);

    float tanhsin, tanhcos;
    sincos_fast(xy.y, &tanhsin, &tanhcos);

    float tanhsinh = sinh(xy.x);
    float tanhcosh = cosh(xy.x);
#endif

#ifdef USE_NATIVE
    float den = native_recip(Zeps(tanhcos + tanhcosh));
#else
    float den = 1.0f / Zeps(tanhcos + tanhcosh);
#endif

    return w * den * (float2)(tanhsinh, tanhsin);
}
// ----------------------------
// 091 VAR TANH
// ----------------------------
static float2 CL_V_SECH(
    const float2 in, 
    const float w, 
    const int F3C
    )
{
    
#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float sechsin, sechcos;
        sincos_fast(in.y, &sechsin, &sechcos);

        float sechsinh = sinh(in.x);
        float sechcosh = cosh(in.x);

        #ifdef USE_NATIVE
            float den = native_divide(w * 2.0f, Zeps(native_cos(2.0f * in.y) + cosh(2.0f * in.x)));
        #else
            float den = w * 2.0f / Zeps(cos(2.0f * in.y) + cosh(2.0f * in.x));
        #endif
    #else
        float2 xy = in * (float)M_PI_4;

        float sechsin, sechcos;
        sincos_fast(xy.y, &sechsin, &sechcos);

        float sechsinh = sinh(xy.x);
        float sechcosh = cosh(xy.x);

        #ifdef USE_NATIVE
            float den = native_divide(w * 2.0f, Zeps(native_cos(2.0f * xy.y) + cosh(2.0f * xy.x)));
        #else
            float den = w * 2.0f / Zeps(cos(2.0f * xy.y) + cosh(2.0f * xy.x));
        #endif
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_4);

    float sechsin, sechcos;
    sincos_fast(xy.y, &sechsin, &sechcos);

    float sechsinh = sinh(xy.x);
    float sechcosh = cosh(xy.x);

    #ifdef USE_NATIVE
        float den = native_divide(w * 2.0f, Zeps(native_cos(2.0f * xy.y) + cosh(2.0f * xy.x)));
    #else
        float den = w * 2.0f / Zeps(cos(2.0f * xy.y) + cosh(2.0f * xy.x));
    #endif
#endif

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        return den * (float2)(
            sechcos * sechcosh, 
            -(sechsin * sechsinh)
        );
    #else
        return den * (float2)(
            sechcos * sechcosh, 
            sechsin * sechsinh
        );
    #endif
#else
    float y_sign = F3C ? -1.0f : 1.0f;

    return den * (float2)(
        sechcos * sechcosh, 
        y_sign * sechsin * sechsinh
    );
#endif
}
// ----------------------------
// 092 VAR CSCH
// ----------------------------
static float2 CL_V_CSCH(
    const float2 in, 
    const float w, 
    const int F3C
    )
{
    
#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float cschsin, cschcos;
        sincos_fast(in.y, &cschsin, &cschcos);

        float cschsinh = sinh(in.x);
        float cschcosh = cosh(in.x);

        float2 in2 = 2.0f * in;
    #else
        float2 xy = in * (float)M_PI_4;

        float cschsin, cschcos;
        sincos_fast(xy.y, &cschsin, &cschcos);

        float cschsinh = sinh(xy.x);
        float cschcosh = cosh(xy.x);

        float2 in2 = 2.0f * xy;
    #endif
#else
    float2 xy = in * (F3C ? 1.0f : (float)M_PI_4);

    float cschsin, cschcos;
    sincos_fast(xy.y, &cschsin, &cschcos);

    float cschsinh = sinh(xy.x);
    float cschcosh = cosh(xy.x);

    float2 in2 = 2.0f * xy;
#endif

#ifdef USE_NATIVE
    float den = native_divide(w * 2.0f, Zeps(cosh(in2.x) - native_cos(in2.y)));
#else
    float den = w * 2.0f / Zeps(cosh(in2.x) - cos(in2.y));
#endif

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        return den * (float2)(
            cschsinh * cschcos, 
            -(cschcosh * cschsin)
        );
    #else
        return den * (float2)(
            cschsinh * cschcos, 
            cschcosh * cschsin
        );
    #endif
#else
    float y_sign = F3C ? -1.0f : 1.0f;

    return den * (float2)(
        cschsinh * cschcos, 
        y_sign * cschcosh * cschsin
    );
#endif
}
// ----------------------------
// 093 VAR COTH
// ----------------------------
static float2 CL_V_COTH(
    const float2 in, 
    const float w, 
    const int F3C
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        float2 xy = in * 2.0f;

        float cothsin, cothcos;
        sincos_fast(xy.y, &cothsin, &cothcos);

        float cothsinh = sinh(xy.x);
        float cothcosh = cosh(xy.x);
    #else
        float2 xy = in * (float)M_PI_2;

        float cothsin, cothcos;
        sincos_fast(xy.y, &cothsin, &cothcos);

        float cothsinh = sinh(xy.x);
        float cothcosh = cosh(xy.x);
    #endif
#else
    float2 xy = in * (F3C ? 2.0f : (float)M_PI_2);

    float cothsin, cothcos;
    sincos_fast(xy.y, &cothsin, &cothcos);

    float cothsinh = sinh(xy.x);
    float cothcosh = cosh(xy.x);
#endif

#ifdef USE_NATIVE
    float den = native_divide(w, Zeps(cothcosh - cothcos));
#else
    float den = w / Zeps(cothcosh - cothcos);
#endif

    return den * (float2)(cothsinh, cothsin);
}
// ----------------------------
// 094 VAR AUGER
// ----------------------------
static float2 CL_V_AUGER(
    const float2 in, 
    const float w, 
    const float4 auger    // frequency, scale, symmetry, weight
    )
{

#ifdef USE_NATIVE
    float m_HalfScale = native_divide(auger.y, 2.0f);
#else
    float m_HalfScale = auger.y / 2.0f;
#endif
    float2 sta = auger.x * in;

#ifdef USE_NATIVE
    float s = native_sin(sta.x);
    float t = native_sin(sta.y);
#else
    float s = sin(sta.x);
    float t = sin(sta.y);
#endif
#ifdef USE_FMA
    float dx = fma(auger.w, fma(m_HalfScale, t, fabs(in.x) * t), in.x);
    float dy = fma(auger.w, fma(m_HalfScale, s, fabs(in.y) * s), in.y);
#else
    float dx = in.x + auger.w * (m_HalfScale * t + fabs(in.x) * t);
    float dy = in.y + auger.w * (m_HalfScale * s + fabs(in.y) * s);
#endif
#ifdef USE_FMA
    return w * (float2)(
        fma(auger.z, (dx - in.x), in.x), 
        dy
    );
#else
    return w * (float2)(
        in.x + auger.z * (dx - in.x), 
        dy
    );
#endif
}
// ----------------------------
// 095 VAR FLUX
// ----------------------------
static float2 CL_V_FLUX(
    const float2 in, 
    const float w, 
    const float spread    // spread
    )
{

    float xpw = in.x + w;
    float xmw = in.x - w;

    float iny2 = in.y * in.y;

#ifdef USE_FMA
    float r1 = fma(xpw, xpw, iny2);
    float r2 = fma(xmw, xmw, iny2);
#else
    float r1 = iny2 + xpw * xpw;
    float r2 = iny2 + xmw * xmw;
#endif

#ifdef USE_NATIVE
    float avgr = w * (2.0f + spread) * native_sqrt(native_sqrt(native_divide(r1, r2)));
#else
    float avgr = w * (2.0f + spread) * sqrt(sqrt(r1 / r2));
#endif
    float avga = 0.5f * (atan2(in.y, xmw) - atan2(in.y, xpw));

    float sa, ca;
    sincos_fast(avga, &sa, &ca);

    return avgr * (float2)(ca, sa);
}
// ----------------------------
// 096 VAR MOBIUS
// ----------------------------
static float2 CL_V_MOBIUS(
    const float2 in, 
    const float w, 
    const float4 re,  // reA, reB, reC, reD -> real
    const float4 im   // imA, imB, imC, imD -> imaginary
    )
{

#ifdef USE_FMA
    float reu = fma(re.x, in.x, fma(-im.x, in.y, re.y));
    float imu = fma(re.x, in.y, fma(im.x, in.x, im.y));
    float rev = fma(re.z, in.x, fma(-im.z, in.y, re.w));
    float imv = fma(re.z, in.y, fma(im.z, in.x, im.w));
#else
    float reu = re.x * in.x - im.x * in.y + re.y;
    float imu = re.x * in.y + im.x * in.x + im.y;
    float rev = re.z * in.x - im.z * in.y + re.w;
    float imv = re.z * in.y + im.z * in.x + im.w;
#endif

#ifdef USE_NATIVE
    float inv = native_rsqrt(rev * rev + imv * imv);
#else
    float inv = rsqrt(rev * rev + imv * imv);
#endif
    inv *= inv;
    inv *= w;

    return inv * (float2)(
    #ifdef USE_FMA
        fma(reu, rev, imu * imv),
        fma(imu, rev, -reu * imv)
    #else
        reu * rev + imu * imv,
        imu * rev - reu * imv
    #endif
    );
}
// ----------------------------
// 097 VAR CURVE
// ----------------------------
static float2 CL_V_CURVE(
    const float2 in, 
    const float w, 
    const int F3C, 
    rng_state_t* restrict state, 
    const float2 lenght,      // lenght_x, lenght_y
    const float2 amplitude    // amplitude_x, amplitude_y
    )
{

#ifdef USE_SPECIALIZE
    #ifdef USE_F3C
        #ifdef USE_NATIVE

            float2 l = native_recip(fmax(lenght * lenght, 1e-20f));

            #ifdef USE_FMA
                return w * fma(amplitude, native_exp(-in.yx * in.yx * l), in);
            #else
                return w * (in + amplitude * native_exp(-in.yx * in.yx * l));
            #endif
        #else

            float2 l = 1.0f / fmax((lenght * lenght), 1e-20f);

            #ifdef USE_FMA
                return w * fma(amplitude, exp(-in.yx * in.yx * l), in);
            #else
                return w * (in + amplitude * exp(-in.yx * in.yx * l));
            #endif
        #endif
    #else
        #ifdef USE_NATIVE
            #ifdef USE_FMA
                return w * fma(amplitude, native_exp(native_divide(-in.yx * in.yx, Zeps(lenght))), in);
            #else
                return w * (in + amplitude * native_exp(native_divide(-in.yx * in.yx, Zeps(lenght))));
            #endif
        #else
            #ifdef USE_FMA
                return w * fma(amplitude, exp(-in.yx * in.yx / Zeps(lenght)), in);
            #else
                return w * (in + amplitude * exp(-in.yx * in.yx / Zeps(lenght)));
            #endif
        #endif
    #endif

#else
    if(F3C){
    #ifdef USE_NATIVE

        float2 l = native_recip(fmax(lenght * lenght, 1e-20f));

        #ifdef USE_FMA
            return w * fma(amplitude, native_exp(-in.yx * in.yx * l), in);
        #else
            return w * (in + amplitude * native_exp(-in.yx * in.yx * l));
        #endif
    #else

        float2 l = 1.0f / fmax((lenght * lenght), 1e-20f);

        #ifdef USE_FMA
            return w * fma(amplitude, exp(-in.yx * in.yx * l), in);
        #else
            return w * (in + amplitude * exp(-in.yx * in.yx * l));
        #endif
    #endif
    }
    else{

    #ifdef USE_NATIVE
        #ifdef USE_FMA
            return w * fma(amplitude, native_exp(native_divide(-in.yx * in.yx, Zeps(lenght))), in);
        #else
            return w * (in + amplitude * native_exp(native_divide(-in.yx * in.yx, Zeps(lenght))));
        #endif
    #else
        #ifdef USE_FMA
            return w * fma(amplitude, exp(-in.yx * in.yx / Zeps(lenght)), in);
        #else
            return w * (in + amplitude * exp(-in.yx * in.yx / Zeps(lenght)));
        #endif
    #endif
    }
#endif
}
// ----------------------------
// 098 VAR PERSPECTIVE
// ----------------------------
static float2 CL_V_PERSPECTIVE(
    const float2 in, 
    const float w, 
    const float2 presp    // angle, distance
    )
{

    float ang = presp.x * M_PI_2;
#ifdef USE_NATIVE
    float vsin = native_sin(ang);
    float vfcos = presp.y * native_cos(ang);
    #ifdef USE_FMA
        float t = native_divide(w, fma(-in.y, vsin, presp.y));
    #else
        float t = native_divide(w, (presp.y - in.y * vsin));
    #endif
#else
    float vsin = sin(ang);
    float vfcos = presp.y * cos(ang);
    #ifdef USE_FMA
        float t = w / fma(-in.y, vsin, presp.y);
    #else
        float t = w / (presp.y - in.y * vsin);
    #endif
#endif

    return t * (float2)(
        presp.y * in.x, 
        vfcos * in.y
    );
}
// ----------------------------
// 099 VAR BWRAPS
// ----------------------------
static float2 CL_V_BWRAPS(
    const float2 in, 
    const float w, 
    const float4 bwraps,  // size, space, gain
    const float2 twist    // in_twist, out_twist
    )
{

#ifdef USE_NATIVE
    // precalc
    #ifdef USE_FMA
        float radius = 0.5f * (native_divide(bwraps.x, fma(bwraps.y, bwraps.y, 1.0f)));
    #else
        float radius = 0.5f * (native_divide(bwraps.x, (1.0f + bwraps.y * bwraps.y)));
    #endif

    // Apophysis
    float g2 = native_divide((bwraps.z * bwraps.z), bwraps.x) + 1e-6f;
    // Fractorium
    // float g2 = (bwraps.z * bwraps.z) + 1e-6f;
    
#else
    // precalc
    #ifdef USE_FMA
        float radius = 0.5f * (bwraps.x / fma(bwraps.y, bwraps.y, 1.0f));
    #else
        float radius = 0.5f * (bwraps.x / (1.0f + bwraps.y * bwraps.y));
    #endif

    // Apophysis
    float g2 = (bwraps.z * bwraps.z) / bwraps.x + 1e-6f;
    // Fractorium
    // float g2 = (bwraps.z * bwraps.z) + 1e-6f;

#endif

    float max_bubble = g2 * radius;
    float mb2 = max_bubble * max_bubble;

#ifdef USE_NATIVE
    #ifdef USE_FMA
        float den = fma(0.25f, mb2, 1.0f);
    #else
        float den = 0.25f * mb2 + 1.0f;
    #endif

    max_bubble = (max_bubble > 2.0f) ? 1.0f : max_bubble * native_recip(den);
    float rfactor = radius * native_recip(max_bubble);

#else
    #ifdef USE_FMA
        max_bubble = (max_bubble > 2.0f) ? 1.0f : max_bubble / fma(0.25f, mb2, 1.0f);
    #else
        max_bubble = (max_bubble > 2.0f) ? 1.0f : max_bubble / (0.25f * mb2 + 1.0f);
    #endif

    float rfactor = radius / max_bubble;

#endif

    if (bwraps.x == 0.0f)
    {
        return w * in;
    }
    else
    {
        float vx = in.x;
        float vy = in.y;

    #ifdef USE_NATIVE
        float inv_bw = native_recip(bwraps.x);
    #else
        float inv_bw = 1.0f / bwraps.x;
    #endif

        float cx = (floor(vx * inv_bw) + 0.5f) * bwraps.x;
        float cy = (floor(vy * inv_bw) + 0.5f) * bwraps.x;

        float lx = vx - cx;
        float ly = vy - cy;

    #ifdef USE_FMA
        float l2 = fma(lx, lx, ly * ly);
    #else
        float l2 = lx * lx + ly * ly;
    #endif

        float r2 = radius * radius;
        if (l2 > r2)
        {
            return w * in;
        }
        else
        {
            lx *= g2;
            ly *= g2;
        #ifdef USE_FMA
            l2 = fma(lx, lx, ly * ly);
        #else
            l2 = lx * lx + ly * ly;
        #endif
            
        #ifdef USE_NATIVE
            #ifdef USE_FMA
                float r = rfactor * native_recip(Zeps(fma(l2, 0.25f, 1.0f)));
            #else
                float r = rfactor * native_recip(Zeps(l2 * 0.25f + 1.0f));
            #endif
        #else
            #ifdef USE_FMA
                float r = rfactor / Zeps(fma(l2, 0.25f, 1.0f));
            #else
                float r = rfactor / Zeps(l2 * 0.25f + 1.0f);
            #endif
        #endif

            lx *= r;
            ly *= r;

        #ifdef USE_FMA
            l2 = fma(lx, lx, ly * ly);
        #else
            l2 = lx * lx + ly * ly;
        #endif

        #ifdef USE_NATIVE
            r = native_divide(l2, r2);
        #else
            r = l2 / r2;
        #endif

        #ifdef USE_FMA
            float theta = fma(twist.x, (1.0f - r), twist.y * r);
        #else
            float theta = twist.x * (1.0f - r) + twist.y * r;
        #endif

            float sa, ca;
            sincos_fast(theta, &sa, &ca);

        #ifdef USE_FMA
            vx = fma(sa, ly, fma(ca, lx, cx));
            vy = fma(-sa, lx, fma(ca, ly, cy));
        #else
            vx = cx + ca * lx + sa * ly;
            vy = cy - sa * lx + ca * ly;
        #endif

            return w * (float2)(vx, vy);
        }
    }
}
// ----------------------------
// 100 VAR HEMISPHERE
// ----------------------------
static float2 CL_V_HEMISPHERE(
    const float2 in, 
    const float w 
    )
{
#ifdef USE_NATIVE
    float t = w * native_rsqrt(SUMSQ(in) + 1.0f);
#else
    float t = w * rsqrt(SUMSQ(in) + 1.0f);
#endif

    return t * in;
}
// ----------------------------
// 101 VAR POLYNOMIAL
// ----------------------------
static float2 CL_V_POLYNOMIAL(
    const float2 in, 
    const float w, 
    const float2 powr,    // pow_x, pow_y
    const float2 lc,      // lc_x, lc_y
    const float2 sc       // sc_x, sc_y
    )
{

    float abs_w = fabs(w);
    float2 in_abs_w = abs_w * fabs(in);

#ifdef USE_NATIVE
    float xp = native_powr(in_abs_w.x, powr.x);
    float yp = native_powr(in_abs_w.y, powr.y);
#else
    float xp = pow(in_abs_w.x, powr.x);
    float yp = pow(in_abs_w.y, powr.y);
#endif
#ifdef USE_FMA
    return (float2)(
        fma(xp, sgn(in.x), fma(lc.x, in.x, sc.x)), 
        fma(yp, sgn(in.y), fma(lc.y, in.y, sc.y))
    );
#else
    return (float2)(
        xp * sgn(in.x) + lc.x * in.x + sc.x, 
        yp * sgn(in.y) + lc.y * in.y + sc.y
    );
#endif
}
// ----------------------------
// 102 VAR CROP
// ----------------------------
static float2 CL_V_CROP(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float4 ltrb,    // left, top, right, bottom
    const float2 az       // area, zero
    )
{

    float x0 = fmin(ltrb.x, ltrb.z);
    float x1 = fmax(ltrb.x, ltrb.z);
    float y0 = fmin(ltrb.y, ltrb.w);
    float y1 = fmax(ltrb.y, ltrb.w);

    float w2 = (x1 - x0) * (0.5f * az.x);
    float h2 = (y1 - y0) * (0.5f * az.x);

    float rx = x_rng_next_float(state);
    float ry = x_rng_next_float(state);

    // replacements
#ifdef USE_FMA
    float xL = fma(rx, w2, x0);
    float xR = fma(-rx, w2, x1);
    float yB = fma(ry, h2, y0);
    float yT = fma(-ry, h2, y1);
#else
    float xL = x0 + rx * w2;
    float xR = x1 - rx * w2;
    float yB = y0 + ry * h2;
    float yT = y1 - ry * h2;
#endif

    float2 p = in;

    // conditions
    bool left   = p.x < x0;
    bool top    = p.y > y1;
    bool right  = p.x > x1;
    bool bottom = p.y < y0;

    p.x = left   ? xL : p.x;
    p.y = top    ? yT : p.y;
    p.x = right  ? xR : p.x;
    p.y = bottom ? yB : p.y;

    bool outside = left || right || bottom || top;

    if ((outside && az.y != 0.0f)) return (float2)(1e-18f, 0.0f);

    return w * p;
}
// ----------------------------
// 103 VAR UNPOLAR
// ----------------------------
static float2 CL_V_UNPOLAR(
    const float2 in, 
    const float w 
    )
{

#ifdef USE_NATIVE
    float m_Vvar2 = native_divide(w, (float)M_PI) * 0.5f;
    float r = native_exp(in.y);
#else
    float m_Vvar2 = (w / M_PI) * 0.5f;
    float r = exp(in.y);
#endif

    float sa, ca;
    sincos_fast(in.x, &sa, &ca);

    return m_Vvar2 * r * (float2)(sa, ca);
}
// ----------------------------
// 104 VAR GLYNNIA
// ----------------------------
static float2 CL_V_GLYNNIA(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state
    )
{

    float r = SQRT(in);
    float d = r + in.x;
    bool cond = x_rng_next_float(state) > 0.5f;

    if (r > 1.0f)
    {
        if(cond)
        {
        #ifdef USE_NATIVE
            float rs = native_rsqrt(d);
        #else
            float rs = rsqrt(d);
        #endif
            float s  = d * rs;
            float m_V2 = w * 0.707106781186547524401f;
            float mv2_rs = m_V2 * rs;

            return (float2)(
                m_V2 * s,
                -mv2_rs * in.y
            );
        }
        else
        {
            float y2 = in.y * in.y;
        #ifdef USE_FMA
            float dd_y2 = fma(d, d, y2);
        #else
            float dd_y2 = d * d + y2;
        #endif

        #ifdef USE_NATIVE
            float denom = native_sqrt(r * dd_y2);
            float inv = native_divide(w, Zeps(denom));
        #else
            float denom = sqrt(r * dd_y2);
            float inv = w / Zeps(denom);
        #endif

            return inv * (float2)(d, in.y);
        }
    }
    else
    {
        if(cond)
        {
        #ifdef USE_NATIVE
            float rs = native_rsqrt(d);
        #else
            float rs = rsqrt(d);
        #endif

            float s = d * rs;
            float m_V2 = w * 0.707106781186547524401f;
            float k = m_V2 * rs;

            return (float2)(
                -(m_V2 * s),
                -k * in.y
            );
        }
        else
        {
            float y2 = in.y * in.y;
        #ifdef USE_FMA
            float dd_y2 = fma(d, d, y2);
        #else
            float dd_y2 = d * d + y2;
        #endif

        float t = r * dd_y2;

        #ifdef USE_NATIVE
            float denom = native_sqrt(t);
            float inv = native_divide(w, Zeps(denom));
        #else
            float denom = sqrt(t);
            float inv = w / Zeps(denom);
        #endif

            return (float2)(
                -(inv * d),
                inv * in.y
            );
        }
    }
}
// ----------------------------
// 105 VAR POINT SYMMETRY
// ----------------------------
static float2 CL_V_POINT_SYMMETRY(
    const float2 in, 
    const float w, 
    rng_state_t* restrict state, 
    const float4 ptsym    // order, center_x, center_y
    )
{

    float order = Zeps(ptsym.x);
#ifdef USE_NATIVE
    float twoPiDivOrder = native_divide((float)M_TAU, order);
#else
    float twoPiDivOrder = M_TAU / order;
#endif
    int k = (int)(x_rng_next_float(state) * order);

    float cx = ptsym.y;
    float cy = ptsym.z;
    float dx = (in.x - cx) * w;
    float dy = (in.y - cy) * w;

    float sa, ca;
    sincos_fast(k * twoPiDivOrder, &sa, &ca);

#ifdef USE_FMA
    float x = fma(dx, ca, dy * sa);
    float y = fma(dy, ca, -dx * sa);
#else
    float x = dx * ca + dy * sa;
    float y = dy * ca - dx * sa;
#endif

    return (float2)(
        cx + x, 
        cy + y
    );
}


// ----------------------------
// CL FLAM3 variations dispatch
//
// GENERAL-PURPOSE
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

static float2 CL_V_DISPATCH(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
        case 0:     return CL_V_LINEAR(in, w);
        case 1:     return CL_V_SINUSOIDAL(in, w);
        case 2:     return CL_V_SPHERICAL(in, w);
        case 3:     return CL_V_SWIRL(in, w);
        case 4:     return CL_V_HORSESHOE(in, w);
        case 5:     return CL_V_POLAR(in, w);
        case 6:     return CL_V_HANDKERCHIEF(in, w);
        case 7:     return CL_V_HEART(in, w);
        case 8:     return CL_V_DISC(in, w);
        case 9:     return CL_V_SPIRAL(in, w);
        case 10:    return CL_V_HIPERBOLIC(in, w);
        case 11:    return CL_V_DIAMOND(in, w);
        case 12:    return CL_V_EX(in, w);
        case 13:    return CL_V_JULIA(in, w, state);
        case 14:    return CL_V_BENT(in, w);
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
        case 16:    return CL_V_FISHEYE(in, w);
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
        case 18:    return CL_V_EXPONENTIAL(in, w);
        case 19:    return CL_V_POWER(in, w);
        case 20:    return CL_V_COSINE(in, w);
        case 21:    return CL_V_RINGS(in, w, o.x);
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
        case 23:    return CL_V_BUBBLE(in, w);
        case 24:    return CL_V_CYLINDER(in, w);
        case 25:    return CL_V_EYEFISH(in, w);
        case 26:    return CL_V_BLUR(w, state);
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
        case 39:    return CL_V_ARCH(in, w, state);
        case 40:    return CL_V_TANGENT(in, w);
        case 41:    return CL_V_SQUARE(w, state);
        case 42:    return CL_V_RAYS(in, w, state);
        case 43:    return CL_V_BLADE(in, w, state);
        case 44:    return CL_V_SECANT2(in, w);
        case 45:    return CL_V_TWINTRIAN(in, w, state);
        case 46:    return CL_V_CROSS(in, w, F3C);
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
        case 54:    return CL_V_BOARDERS(in, w, state);
        case 55:    return CL_V_BUTTERFLY(in, w);
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
        case 58:    return CL_V_EDISC(in, w, F3C);
        case 59:    return CL_V_ELLIPTIC(in, w);
        case 60:    return CL_V_NOISE(in, w, state);
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
        case 62:    return CL_V_FOCI(in, w);
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
        case 64:    return CL_V_LOONIE(in, w);
        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
        case 68:    return CL_V_POLAR2(in, w);
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
        case 70:    return CL_V_SCRY(in, w);
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
        case 80:    return CL_V_EXP(in, w);
        case 81:    return CL_V_LOG(in, w);
        case 82:    return CL_V_SIN(in, w, F3C);
        case 83:    return CL_V_COS(in, w, F3C);
        case 84:    return CL_V_TAN(in, w, F3C);
        case 85:    return CL_V_SEC(in, w, F3C);
        case 86:    return CL_V_CSC(in, w, F3C);
        case 87:    return CL_V_COT(in, w, F3C);
        case 88:    return CL_V_SINH(in, w, F3C);
        case 89:    return CL_V_COSH(in, w, F3C);
        case 90:    return CL_V_TANH(in, w, F3C);
        case 91:    return CL_V_SECH(in, w, F3C);
        case 92:    return CL_V_CSCH(in, w, F3C);
        case 93:    return CL_V_COTH(in, w, F3C);
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
        case 100:   return CL_V_HEMISPHERE(in, w);
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
        case 103:   return CL_V_UNPOLAR(in, w);
        case 104:   return CL_V_GLYNNIA(in, w, state);
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);

        default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE PRE1
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_PRE1(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_PRE1_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_PRE1_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_PRE1_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_PRE1_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_PRE1_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_PRE1_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_PRE1_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_PRE1_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_PRE1_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_PRE1_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_PRE1_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_PRE1_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_PRE1_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_PRE1_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_PRE1_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_PRE1_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_PRE1_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_PRE1_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_PRE1_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_PRE1_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_PRE1_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_PRE1_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_PRE1_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_PRE1_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_PRE1_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_PRE1_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_PRE1_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_PRE1_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_PRE1_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_PRE1_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_PRE1_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_PRE1_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_PRE1_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_PRE1_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_PRE1_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_PRE1_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_PRE1_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_PRE1_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_PRE1_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_PRE1_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_PRE1_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_PRE1_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_PRE1_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_PRE1_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_PRE1_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_PRE1_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_PRE1_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_PRE1_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_PRE1_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_PRE1_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_PRE1_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_PRE1_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_PRE1_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_PRE1_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_PRE1_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_PRE1_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_PRE1_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_PRE1_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_PRE1_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_PRE1_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_PRE1_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_PRE1_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_PRE1_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_PRE1_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_PRE1_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_PRE1_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_PRE1_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_PRE1_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_PRE1_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_PRE1_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_PRE1_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_PRE1_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_PRE1_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_PRE1_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_PRE1_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_PRE1_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_PRE1_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_PRE1_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_PRE1_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_PRE1_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_PRE1_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_PRE1_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_PRE1_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_PRE1_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_PRE1_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_PRE1_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_PRE1_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_PRE1_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_PRE1_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_PRE1_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_PRE1_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_PRE1_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_PRE1_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_PRE1_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_PRE1_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_PRE1_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_PRE1_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_PRE1_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_PRE1_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_PRE1_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_PRE1_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_PRE1_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_PRE1_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_PRE1_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_PRE1_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE PRE2
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_PRE2(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_PRE2_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_PRE2_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_PRE2_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_PRE2_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_PRE2_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_PRE2_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_PRE2_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_PRE2_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_PRE2_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_PRE2_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_PRE2_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_PRE2_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_PRE2_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_PRE2_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_PRE2_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_PRE2_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_PRE2_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_PRE2_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_PRE2_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_PRE2_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_PRE2_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_PRE2_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_PRE2_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_PRE2_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_PRE2_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_PRE2_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_PRE2_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_PRE2_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_PRE2_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_PRE2_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_PRE2_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_PRE2_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_PRE2_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_PRE2_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_PRE2_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_PRE2_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_PRE2_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_PRE2_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_PRE2_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_PRE2_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_PRE2_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_PRE2_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_PRE2_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_PRE2_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_PRE2_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_PRE2_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_PRE2_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_PRE2_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_PRE2_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_PRE2_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_PRE2_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_PRE2_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_PRE2_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_PRE2_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_PRE2_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_PRE2_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_PRE2_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_PRE2_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_PRE2_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_PRE2_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_PRE2_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_PRE2_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_PRE2_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_PRE2_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_PRE2_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_PRE2_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_PRE2_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_PRE2_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_PRE2_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_PRE2_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_PRE2_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_PRE2_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_PRE2_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_PRE2_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_PRE2_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_PRE2_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_PRE2_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_PRE2_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_PRE2_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_PRE2_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_PRE2_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_PRE2_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_PRE2_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_PRE2_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_PRE2_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_PRE2_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_PRE2_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_PRE2_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_PRE2_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_PRE2_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_PRE2_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_PRE2_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_PRE2_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_PRE2_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_PRE2_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_PRE2_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_PRE2_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_PRE2_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_PRE2_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_PRE2_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_PRE2_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_PRE2_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_PRE2_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_PRE2_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_PRE2_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE VAR1
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_VAR1(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_VAR1_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_VAR1_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_VAR1_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_VAR1_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_VAR1_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_VAR1_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_VAR1_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_VAR1_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_VAR1_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_VAR1_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_VAR1_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_VAR1_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_VAR1_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_VAR1_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_VAR1_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_VAR1_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_VAR1_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_VAR1_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR1_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_VAR1_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_VAR1_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_VAR1_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_VAR1_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR1_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_VAR1_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_VAR1_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_VAR1_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_VAR1_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_VAR1_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_VAR1_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_VAR1_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_VAR1_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_VAR1_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_VAR1_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_VAR1_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_VAR1_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_VAR1_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_VAR1_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_VAR1_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_VAR1_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_VAR1_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_VAR1_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_VAR1_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_VAR1_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_VAR1_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_VAR1_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_VAR1_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_VAR1_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_VAR1_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_VAR1_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_VAR1_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_VAR1_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_VAR1_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_VAR1_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_VAR1_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_VAR1_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_VAR1_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_VAR1_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_VAR1_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_VAR1_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_VAR1_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_VAR1_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_VAR1_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_VAR1_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_VAR1_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_VAR1_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_VAR1_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_VAR1_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_VAR1_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_VAR1_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_VAR1_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_VAR1_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_VAR1_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_VAR1_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_VAR1_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_VAR1_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_VAR1_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_VAR1_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_VAR1_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_VAR1_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_VAR1_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_VAR1_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_VAR1_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_VAR1_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_VAR1_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_VAR1_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_VAR1_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_VAR1_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_VAR1_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_VAR1_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_VAR1_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_VAR1_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_VAR1_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_VAR1_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_VAR1_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_VAR1_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_VAR1_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_VAR1_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_VAR1_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_VAR1_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_VAR1_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_VAR1_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_VAR1_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_VAR1_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_VAR1_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE VAR2
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_VAR2(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_VAR2_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_VAR2_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_VAR2_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_VAR2_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_VAR2_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_VAR2_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_VAR2_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_VAR2_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_VAR2_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_VAR2_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_VAR2_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_VAR2_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_VAR2_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_VAR2_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_VAR2_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_VAR2_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_VAR2_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_VAR2_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR2_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_VAR2_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_VAR2_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_VAR2_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_VAR2_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR2_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_VAR2_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_VAR2_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_VAR2_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_VAR2_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_VAR2_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_VAR2_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_VAR2_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_VAR2_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_VAR2_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_VAR2_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_VAR2_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_VAR2_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_VAR2_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_VAR2_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_VAR2_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_VAR2_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_VAR2_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_VAR2_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_VAR2_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_VAR2_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_VAR2_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_VAR2_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_VAR2_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_VAR2_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_VAR2_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_VAR2_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_VAR2_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_VAR2_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_VAR2_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_VAR2_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_VAR2_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_VAR2_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_VAR2_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_VAR2_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_VAR2_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_VAR2_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_VAR2_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_VAR2_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_VAR2_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_VAR2_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_VAR2_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_VAR2_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_VAR2_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_VAR2_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_VAR2_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_VAR2_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_VAR2_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_VAR2_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_VAR2_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_VAR2_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_VAR2_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_VAR2_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_VAR2_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_VAR2_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_VAR2_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_VAR2_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_VAR2_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_VAR2_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_VAR2_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_VAR2_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_VAR2_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_VAR2_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_VAR2_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_VAR2_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_VAR2_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_VAR2_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_VAR2_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_VAR2_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_VAR2_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_VAR2_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_VAR2_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_VAR2_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_VAR2_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_VAR2_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_VAR2_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_VAR2_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_VAR2_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_VAR2_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_VAR2_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_VAR2_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_VAR2_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE VAR3
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_VAR3(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_VAR3_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_VAR3_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_VAR3_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_VAR3_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_VAR3_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_VAR3_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_VAR3_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_VAR3_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_VAR3_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_VAR3_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_VAR3_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_VAR3_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_VAR3_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_VAR3_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_VAR3_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_VAR3_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_VAR3_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_VAR3_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR3_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_VAR3_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_VAR3_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_VAR3_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_VAR3_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR3_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_VAR3_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_VAR3_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_VAR3_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_VAR3_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_VAR3_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_VAR3_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_VAR3_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_VAR3_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_VAR3_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_VAR3_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_VAR3_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_VAR3_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_VAR3_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_VAR3_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_VAR3_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_VAR3_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_VAR3_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_VAR3_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_VAR3_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_VAR3_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_VAR3_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_VAR3_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_VAR3_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_VAR3_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_VAR3_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_VAR3_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_VAR3_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_VAR3_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_VAR3_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_VAR3_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_VAR3_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_VAR3_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_VAR3_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_VAR3_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_VAR3_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_VAR3_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_VAR3_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_VAR3_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_VAR3_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_VAR3_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_VAR3_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_VAR3_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_VAR3_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_VAR3_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_VAR3_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_VAR3_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_VAR3_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_VAR3_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_VAR3_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_VAR3_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_VAR3_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_VAR3_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_VAR3_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_VAR3_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_VAR3_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_VAR3_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_VAR3_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_VAR3_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_VAR3_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_VAR3_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_VAR3_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_VAR3_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_VAR3_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_VAR3_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_VAR3_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_VAR3_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_VAR3_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_VAR3_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_VAR3_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_VAR3_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_VAR3_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_VAR3_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_VAR3_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_VAR3_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_VAR3_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_VAR3_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_VAR3_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_VAR3_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_VAR3_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_VAR3_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_VAR3_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE VAR4
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_VAR4(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_VAR4_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_VAR4_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_VAR4_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_VAR4_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_VAR4_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_VAR4_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_VAR4_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_VAR4_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_VAR4_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_VAR4_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_VAR4_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_VAR4_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_VAR4_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_VAR4_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_VAR4_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_VAR4_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_VAR4_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_VAR4_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR4_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_VAR4_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_VAR4_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_VAR4_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_VAR4_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_VAR4_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_VAR4_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_VAR4_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_VAR4_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_VAR4_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_VAR4_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_VAR4_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_VAR4_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_VAR4_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_VAR4_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_VAR4_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_VAR4_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_VAR4_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_VAR4_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_VAR4_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_VAR4_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_VAR4_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_VAR4_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_VAR4_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_VAR4_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_VAR4_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_VAR4_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_VAR4_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_VAR4_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_VAR4_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_VAR4_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_VAR4_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_VAR4_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_VAR4_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_VAR4_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_VAR4_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_VAR4_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_VAR4_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_VAR4_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_VAR4_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_VAR4_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_VAR4_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_VAR4_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_VAR4_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_VAR4_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_VAR4_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_VAR4_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_VAR4_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_VAR4_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_VAR4_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_VAR4_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_VAR4_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_VAR4_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_VAR4_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_VAR4_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_VAR4_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_VAR4_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_VAR4_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_VAR4_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_VAR4_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_VAR4_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_VAR4_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_VAR4_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_VAR4_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_VAR4_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_VAR4_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_VAR4_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_VAR4_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_VAR4_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_VAR4_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_VAR4_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_VAR4_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_VAR4_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_VAR4_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_VAR4_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_VAR4_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_VAR4_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_VAR4_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_VAR4_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_VAR4_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_VAR4_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_VAR4_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_VAR4_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_VAR4_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_VAR4_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_VAR4_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_VAR4_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE POST1
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_POST1(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_POST1_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_POST1_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_POST1_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_POST1_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_POST1_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_POST1_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_POST1_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_POST1_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_POST1_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_POST1_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_POST1_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_POST1_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_POST1_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_POST1_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_POST1_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_POST1_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_POST1_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_POST1_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_POST1_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_POST1_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_POST1_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_POST1_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_POST1_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_POST1_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_POST1_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_POST1_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_POST1_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_POST1_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_POST1_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_POST1_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_POST1_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_POST1_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_POST1_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_POST1_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_POST1_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_POST1_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_POST1_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_POST1_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_POST1_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_POST1_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_POST1_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_POST1_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_POST1_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_POST1_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_POST1_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_POST1_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_POST1_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_POST1_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_POST1_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_POST1_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_POST1_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_POST1_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_POST1_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_POST1_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_POST1_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_POST1_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_POST1_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_POST1_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_POST1_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_POST1_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_POST1_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_POST1_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_POST1_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_POST1_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_POST1_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_POST1_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_POST1_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_POST1_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_POST1_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_POST1_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_POST1_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_POST1_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_POST1_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_POST1_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_POST1_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_POST1_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_POST1_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_POST1_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_POST1_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_POST1_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_POST1_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_POST1_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_POST1_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_POST1_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_POST1_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_POST1_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_POST1_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_POST1_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_POST1_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_POST1_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_POST1_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_POST1_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_POST1_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_POST1_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_POST1_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_POST1_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_POST1_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_POST1_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_POST1_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_POST1_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_POST1_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_POST1_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_POST1_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_POST1_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_POST1_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}

// ----------------------------
// CL FLAM3 variations dispatch
//
// SPECIALIZE POST2 (only FF for now)
//
// Each iterations of the chaos game will select one iterator (aka: xforms or tranforms) and exectute all its variations to be applied to the incoming point/sample.
// The dispatch will take care of finding the iterator's variations and execute them.
//
// ----------------------------

__attribute__((always_inline)) inline 
static float2 CL_V_DISPATCH_POST2(
    const int     type, 
    const float2  in, 
    const float   w, 
    const float2  y,
    const float2  o, 
    const int     F3C, 
    rng_state_t* restrict state, 
    __local const float*    PRM_F, 
    __local const float2*   PRM_F2, 
    __local const float4*   PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    __local const float4*   PRM_F4 
    )
{
    switch(type)
    {
#ifdef USE_SPECIALIZE
    #ifdef USE_POST2_0
        case 0:     return CL_V_LINEAR(in, w);
    #endif
    #ifdef USE_POST2_1
        case 1:     return CL_V_SINUSOIDAL(in, w);
    #endif
    #ifdef USE_POST2_2
        case 2:     return CL_V_SPHERICAL(in, w);
    #endif
    #ifdef USE_POST2_3
        case 3:     return CL_V_SWIRL(in, w);
    #endif
    #ifdef USE_POST2_4
        case 4:     return CL_V_HORSESHOE(in, w);
    #endif
    #ifdef USE_POST2_5
        case 5:     return CL_V_POLAR(in, w);
    #endif
    #ifdef USE_POST2_6
        case 6:     return CL_V_HANDKERCHIEF(in, w);
    #endif
    #ifdef USE_POST2_7
        case 7:     return CL_V_HEART(in, w);
    #endif
    #ifdef USE_POST2_8
        case 8:     return CL_V_DISC(in, w);
    #endif
    #ifdef USE_POST2_9
        case 9:     return CL_V_SPIRAL(in, w);
    #endif
    #ifdef USE_POST2_10
        case 10:    return CL_V_HIPERBOLIC(in, w);
    #endif
    #ifdef USE_POST2_11
        case 11:    return CL_V_DIAMOND(in, w);
    #endif
    #ifdef USE_POST2_12
        case 12:    return CL_V_EX(in, w);
    #endif
    #ifdef USE_POST2_13
        case 13:    return CL_V_JULIA(in, w, state);
    #endif
    #ifdef USE_POST2_14
        case 14:    return CL_V_BENT(in, w);
    #endif
    #ifdef USE_POST2_15
        case 15:    return CL_V_WAVES(in, w, y.x, o.x, y.y, o.y);
    #endif
    #ifdef USE_POST2_16
        case 16:    return CL_V_FISHEYE(in, w);
    #endif
    #ifdef USE_POST2_17
        case 17:    return CL_V_POPCORN(in, w, o.x, o.y);
    #endif
    #ifdef USE_POST2_18
        case 18:    return CL_V_EXPONENTIAL(in, w);
    #endif
    #ifdef USE_POST2_19
        case 19:    return CL_V_POWER(in, w);
    #endif
    #ifdef USE_POST2_20
        case 20:    return CL_V_COSINE(in, w);
    #endif
    #ifdef USE_POST2_21
        case 21:    return CL_V_RINGS(in, w, o.x);
    #endif
    #ifdef USE_POST2_22
        case 22:    return CL_V_FAN(in, w, o.x, o.y);
    #endif
    #ifdef USE_POST2_23
        case 23:    return CL_V_BUBBLE(in, w);
    #endif
    #ifdef USE_POST2_24
        case 24:    return CL_V_CYLINDER(in, w);
    #endif
    #ifdef USE_POST2_25
        case 25:    return CL_V_EYEFISH(in, w);
    #endif
    #ifdef USE_POST2_26
        case 26:    return CL_V_BLUR(w, state);
    #endif
    #ifdef USE_POST2_27
        case 27:    return CL_V_CURL(in, w, PRM_F2[PRM_F2_IDX_CURL]);
    #endif
    #ifdef USE_POST2_28
        case 28:    return CL_V_NGON(in, w, PRM_F4[PRM_F4_IDX_NGON], PRM_F4[PRM_F4_IDX_NGON_PRECALC]);
    #endif
    #ifdef USE_POST2_29
        case 29:    return CL_V_PDJ(in, w, PRM_F4[PRM_F4_IDX_PDJW]);
    #endif
    #ifdef USE_POST2_30
        case 30:    return CL_V_BLOB(in, w, PRM_F3[PRM_F3_IDX_BLOB]);
    #endif
    #ifdef USE_POST2_31
        case 31:    return CL_V_JULIAN(in, w, state, PRM_F2[PRM_F2_IDX_JULIAN]);
    #endif
    #ifdef USE_POST2_32
        case 32:    return CL_V_JULIASCOPE(in, w, state, PRM_F2[PRM_F2_IDX_JULIASCOPE]);
    #endif
    #ifdef USE_POST2_33
        case 33:    return CL_V_GAUSSIAN_BLUR(w, state);
    #endif
    #ifdef USE_POST2_34
        case 34:    return CL_V_FAN2(in, w, F3C, PRM_F2[PRM_F2_IDX_FAN2]);
    #endif
    #ifdef USE_POST2_35
        case 35:    return CL_V_RINGS2(in, w, PRM_F[PRM_F_IDX_RINGS2VAL]);
    #endif
    #ifdef USE_POST2_36
        case 36:    return CL_V_RECTANGLES(in, w, PRM_F2[PRM_F2_IDX_RECTANGLES]);
    #endif
    #ifdef USE_POST2_37
        case 37:    return CL_V_RADIALBLUR(in, w, state, PRM_F[PRM_F_IDX_RADIALBLUR]);
    #endif
    #ifdef USE_POST2_38
        case 38:    return CL_V_PIE(w, state, PRM_F3[PRM_F3_IDX_PIE]);
    #endif
    #ifdef USE_POST2_39
        case 39:    return CL_V_ARCH(in, w, state);
    #endif
    #ifdef USE_POST2_40
        case 40:    return CL_V_TANGENT(in, w);
    #endif
    #ifdef USE_POST2_41
        case 41:    return CL_V_SQUARE(w, state);
    #endif
    #ifdef USE_POST2_42
        case 42:    return CL_V_RAYS(in, w, state);
    #endif
    #ifdef USE_POST2_43
        case 43:    return CL_V_BLADE(in, w, state);
    #endif
    #ifdef USE_POST2_44
        case 44:    return CL_V_SECANT2(in, w);
    #endif
    #ifdef USE_POST2_45
        case 45:    return CL_V_TWINTRIAN(in, w, state);
    #endif
    #ifdef USE_POST2_46
        case 46:    return CL_V_CROSS(in, w, F3C);
    #endif
    #ifdef USE_POST2_47
        case 47:    return CL_V_DISC2(in, w, PRM_F2[PRM_F2_IDX_DISC2], PRM_F3[PRM_F3_IDX_DISC2_PRECALC]);
    #endif
    #ifdef USE_POST2_48
        case 48:    return CL_V_SUPERSHAPE(in, w, state, PRM_F3[PRM_F3_IDX_SUPERSHAPE], PRM_F3[PRM_F3_IDX_SUPERSHAPEN]);
    #endif
    #ifdef USE_POST2_49
        case 49:    return CL_V_FLOWER(in, w, state, PRM_F2[PRM_F2_IDX_FLOWER]);
    #endif
    #ifdef USE_POST2_50
        case 50:    return CL_V_CONIC(in, w, state, PRM_F2[PRM_F2_IDX_CONIC]);
    #endif
    #ifdef USE_POST2_51
        case 51:    return CL_V_PARABOLA(in, w, state, PRM_F2[PRM_F2_IDX_PARABOLA]);
    #endif
    #ifdef USE_POST2_52
        case 52:    return CL_V_BENT2(in, w, PRM_F2[PRM_F2_IDX_BENT2]);
    #endif
    #ifdef USE_POST2_53
        case 53:    return CL_V_BIPOLAR(in, w, PRM_F[PRM_F_IDX_BIPOLARSHIFT]);
    #endif
    #ifdef USE_POST2_54
        case 54:    return CL_V_BOARDERS(in, w, state);
    #endif
    #ifdef USE_POST2_55
        case 55:    return CL_V_BUTTERFLY(in, w);
    #endif
    #ifdef USE_POST2_56
        case 56:    return CL_V_CELL(in, w, PRM_F[PRM_F_IDX_CELLSIZE]);
    #endif
    #ifdef USE_POST2_57
        case 57:    return CL_V_CPOW(in, w, state, PRM_F3[PRM_F3_IDX_CPOW]);
    #endif
    #ifdef USE_POST2_58
        case 58:    return CL_V_EDISC(in, w, F3C);
    #endif
    #ifdef USE_POST2_59
        case 59:    return CL_V_ELLIPTIC(in, w);
    #endif
    #ifdef USE_POST2_60
        case 60:    return CL_V_NOISE(in, w, state);
    #endif
    #ifdef USE_POST2_61
        case 61:    return CL_V_ESCHER(in, w, F3C, PRM_F[PRM_F_IDX_ESCHERBETA]);
    #endif
    #ifdef USE_POST2_62
        case 62:    return CL_V_FOCI(in, w);
    #endif
    #ifdef USE_POST2_63
        case 63:    return CL_V_LAZYSUSAN(in, w, PRM_F3[PRM_F3_IDX_LAZYSUSANSTS], PRM_F2[PRM_F2_IDX_LAZYSUSAN]);
    #endif
    #ifdef USE_POST2_64
        case 64:    return CL_V_LOONIE(in, w);
    #endif

        //   65:    return CL_V_PREBLUR(w, state) -> Not dispached but hard coded inside the Chaos Game instead

    #ifdef USE_POST2_66
        case 66:    return CL_V_MODULUS(in, w, PRM_F2[PRM_F2_IDX_MODULUS]);
    #endif
    #ifdef USE_POST2_67
        case 67:    return CL_V_OSCOPE(in, w, PRM_F4[PRM_F4_IDX_OSCOPE]);
    #endif
    #ifdef USE_POST2_68
        case 68:    return CL_V_POLAR2(in, w);
    #endif
    #ifdef USE_POST2_69
        case 69:    return CL_V_POPCORN2(in, w, PRM_F[PRM_F_IDX_POPCORN2C], PRM_F2[PRM_F2_IDX_POPCORN2]);
    #endif
    #ifdef USE_POST2_70
        case 70:    return CL_V_SCRY(in, w);
    #endif
    #ifdef USE_POST2_71
        case 71:    return CL_V_SEPARATION(in, w, PRM_F2[PRM_F2_IDX_SEPARATION], PRM_F2[PRM_F2_IDX_SEPARATIONIN]);
    #endif
    #ifdef USE_POST2_72
        case 72:    return CL_V_SPLIT(in, w, PRM_F2[PRM_F2_IDX_SPLIT]);
    #endif
    #ifdef USE_POST2_73
        case 73:    return CL_V_SPLITS(in, w, PRM_F2[PRM_F2_IDX_SPLITS]);
    #endif
    #ifdef USE_POST2_74
        case 74:    return CL_V_STRIPES(in, w, PRM_F2[PRM_F2_IDX_STRIPES]);
    #endif
    #ifdef USE_POST2_75
        case 75:    return CL_V_WEDGE(in, w, PRM_F4[PRM_F4_IDX_WEDGE]);
    #endif
    #ifdef USE_POST2_76
        case 76:    return CL_V_WEDGEJULIA(in, w, state, PRM_F4[PRM_F4_IDX_WEDGEJULIA]);
    #endif
    #ifdef USE_POST2_77
        case 77:    return CL_V_WEDGESPH(in, w, PRM_F4[PRM_F4_IDX_WEDGESPH]);
    #endif
    #ifdef USE_POST2_78
        case 78:    return CL_V_WHORL(in, w, PRM_F2[PRM_F2_IDX_WHORL]);
    #endif
    #ifdef USE_POST2_79
        case 79:    return CL_V_WAVES2(in, w, PRM_F2[PRM_F2_IDX_WAVES2SCALE], PRM_F2[PRM_F2_IDX_WAVES2FREQ]);
    #endif
    #ifdef USE_POST2_80
        case 80:    return CL_V_EXP(in, w);
    #endif
    #ifdef USE_POST2_81
        case 81:    return CL_V_LOG(in, w);
    #endif
    #ifdef USE_POST2_82
        case 82:    return CL_V_SIN(in, w, F3C);
    #endif
    #ifdef USE_POST2_83
        case 83:    return CL_V_COS(in, w, F3C);
    #endif
    #ifdef USE_POST2_84
        case 84:    return CL_V_TAN(in, w, F3C);
    #endif
    #ifdef USE_POST2_85
        case 85:    return CL_V_SEC(in, w, F3C);
    #endif
    #ifdef USE_POST2_86
        case 86:    return CL_V_CSC(in, w, F3C);
    #endif
    #ifdef USE_POST2_87
        case 87:    return CL_V_COT(in, w, F3C);
    #endif
    #ifdef USE_POST2_88
        case 88:    return CL_V_SINH(in, w, F3C);
    #endif
    #ifdef USE_POST2_89
        case 89:    return CL_V_COSH(in, w, F3C);
    #endif
    #ifdef USE_POST2_90
        case 90:    return CL_V_TANH(in, w, F3C);
    #endif
    #ifdef USE_POST2_91
        case 91:    return CL_V_SECH(in, w, F3C);
    #endif
    #ifdef USE_POST2_92
        case 92:    return CL_V_CSCH(in, w, F3C);
    #endif
    #ifdef USE_POST2_93
        case 93:    return CL_V_COTH(in, w, F3C);
    #endif
    #ifdef USE_POST2_94
        case 94:    return CL_V_AUGER(in, w, PRM_F4[PRM_F4_IDX_AUGER]);
    #endif
    #ifdef USE_POST2_95
        case 95:    return CL_V_FLUX(in, w, PRM_F[PRM_F_IDX_FLUXSPREAD]);
    #endif
    #ifdef USE_POST2_96
        case 96:    return CL_V_MOBIUS(in, w, PRM_F4[PRM_F4_IDX_MOBIUSRE], PRM_F4[PRM_F4_IDX_MOBIUSIM]);
    #endif
    #ifdef USE_POST2_97
        case 97:    return CL_V_CURVE(in, w, F3C, state, PRM_F2[PRM_F2_IDX_CURVELENGTH], PRM_F2[PRM_F2_IDX_CURVEAMP]);
    #endif
    #ifdef USE_POST2_98
        case 98:    return CL_V_PERSPECTIVE(in, w, PRM_F2[PRM_F2_IDX_PERSP]);
    #endif
    #ifdef USE_POST2_99
        case 99:    return CL_V_BWRAPS(in, w, PRM_F3[PRM_F3_IDX_BWRAPS], PRM_F2[PRM_F2_IDX_BWRAPTWIST]);
    #endif
    #ifdef USE_POST2_100
        case 100:   return CL_V_HEMISPHERE(in, w);
    #endif
    #ifdef USE_POST2_101
        case 101:   return CL_V_POLYNOMIAL(in, w, PRM_F2[PRM_F2_IDX_POLYNOMIALPOW], PRM_F2[PRM_F2_IDX_POLYNOMIALLC], PRM_F2[PRM_F2_IDX_POLYNOMIALSC]);
    #endif
    #ifdef USE_POST2_102
        case 102:   return CL_V_CROP(in, w, state, PRM_F4[PRM_F4_IDX_CROPLTRB], PRM_F2[PRM_F2_IDX_CROP]);
    #endif
    #ifdef USE_POST2_103
        case 103:   return CL_V_UNPOLAR(in, w);
    #endif
    #ifdef USE_POST2_104
        case 104:   return CL_V_GLYNNIA(in, w, state);
    #endif
    #ifdef USE_POST2_105
        case 105:   return CL_V_POINT_SYMMETRY(in, w, state, PRM_F3[PRM_F3_IDX_PTSYM]);
    #endif
#endif

    default:    return w * in;
    }
}


// ----------------------------
// CL FLAM3 kernel (xforms/iterators)
//
// The main FLAM3 Kernel function.
// This will be called from the Houdini OpenCL node.
// ----------------------------

__kernel void cl_flam3( 
    const int F3C,
    const int OPID,
    const int ITER,
    int P_length,
    __global float * restrict P,
    int COLOR_length,
    __global float * restrict COLOR,
    int ALPHA_length,
    __global float * restrict ALPHA,
    int PSCALE_length,
    __global float * restrict PSCALE,
    const int    RES,
    int IW_length,
    int IW_tuplesize,
    __global int * restrict IW_index,
    __global float * restrict IW,
    const int    XS,
    int XST_length,
    int XST_tuplesize,
    __global int * restrict XST_index,
    __global float * restrict XST,
    int SHD_length,
    int SHD_tuplesize,
    __global int * restrict SHD_index,
    __global float * restrict SHD,
    int X_length,
    int X_tuplesize,
    __global int * restrict X_index,
    __global float2 * restrict X,
    int Y_length,
    int Y_tuplesize,
    __global int * restrict Y_index,
    __global float2 * restrict Y,
    int O_length,
    int O_tuplesize,
    __global int * restrict O_index,
    __global float2 * restrict O,
    int POST_length,
    int POST_tuplesize,
    __global int * restrict POST_index,
    __global int * restrict POST,
    int PX_length,
    int PX_tuplesize,
    __global int * restrict PX_index,
    __global float2 * restrict PX,
    int PY_length,
    int PY_tuplesize,
    __global int * restrict PY_index,
    __global float2 * restrict PY,
    int PO_length,
    int PO_tuplesize,
    __global int * restrict PO_index,
    __global float2 * restrict PO,
    int PPVT_length,
    int PPVT_tuplesize,
    __global int * restrict PPVT_index,
    __global float4 * restrict PPVT,
    int PPVW_length,
    int PPVW_tuplesize,
    __global int * restrict PPVW_index,
    __global float4 * restrict PPVW,
    int VT_length,
    int VT_tuplesize,
    __global int * restrict VT_index,
    __global float4 * restrict VT,
    int VW_length,
    int VW_tuplesize,
    __global int * restrict VW_index,
    __global float4 * restrict VW,
    int PRM_F_length,
    int PRM_F_tuplesize,
    __global int * restrict PRM_F_index,
    __global float * restrict PRM_F,
    int PRM_F2_length,
    int PRM_F2_tuplesize,
    __global int * restrict PRM_F2_index,
    __global float2 * restrict PRM_F2,
    int PRM_F3_length,
    int PRM_F3_tuplesize,
    __global int * restrict PRM_F3_index,
    __global float4 * restrict PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    int PRM_F4_length,
    int PRM_F4_tuplesize,
    __global int * restrict PRM_F4_index,
    __global float4 * restrict PRM_F4
)
{   
    // copy data to local memory
    
    // CDF
    __local float local_IW[MAX_XFORMS];

    // PRE/POST affine structs
    __local affine_t local_PRE_AFFINE[MAX_XFORMS];
#ifdef USE_SPECIALIZE
    #ifdef USE_POST_AFFINE
        __local affine_t local_POST_AFFINE[MAX_XFORMS];
        // POST affine toggles
        __local int local_POST[MAX_XFORMS];
    #endif
#else
    __local affine_t local_POST_AFFINE[MAX_XFORMS];
    // POST affine toggles
    __local int local_POST[MAX_XFORMS];
#endif

    // VAR variations and PRE/POST variations data
#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        __local int4 local_VT[MAX_XFORMS];
        __local float4 local_VW[MAX_XFORMS];
        #if (defined(USE_PB) || defined(USE_PRE1) || defined(USE_PRE2) || defined(USE_POST1))
            __local int4 local_PPVT[MAX_XFORMS];
            __local float4 local_PPVW[MAX_XFORMS];
        #endif
    #endif
#else
    // VAR variations
    __local int4 local_VT[MAX_XFORMS];
    __local float4 local_VW[MAX_XFORMS];
    // PRE/POST variations
    __local int4 local_PPVT[MAX_XFORMS];
    __local float4 local_PPVW[MAX_XFORMS];
#endif

    // copy cooperatively
    int lid = get_local_id(0);
    int lsize = get_local_size(0);

    for(int i = lid; i < RES; i += lsize){

        // CDF
        local_IW[i] = IW[i];
        
        // pre affine
        local_PRE_AFFINE[i].xy = (float4)(X[i], Y[i]);
        local_PRE_AFFINE[i].o = (float4)(O[i], 0.0f, 0.0f);
#ifdef USE_SPECIALIZE
    #ifdef USE_POST_AFFINE
        // post affine
        local_POST_AFFINE[i].xy = (float4)(PX[i], PY[i]);
        local_POST_AFFINE[i].o = (float4)(PO[i], 0.0f, 0.0f);
        // post affine toggles
        local_POST[i] = POST[i];
    #endif
#else
        // post affine
        local_POST_AFFINE[i].xy = (float4)(PX[i], PY[i]);
        local_POST_AFFINE[i].o = (float4)(PO[i], 0.0f, 0.0f);
        // post affine toggles
        local_POST[i] = POST[i];
#endif

    // VAR variations and PRE/POST variations data copy
#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        local_VT[i] = convert_int4(VT[i]);
        local_VW[i] = VW[i];
        #if (defined(USE_PB) || defined(USE_PRE1) || defined(USE_PRE2) || defined(USE_POST1))
            local_PPVT[i] = convert_int4(PPVT[i]);
            local_PPVW[i] = PPVW[i];
        #endif
    #endif
#else
        // VAR variations
        local_VT[i] = convert_int4(VT[i]);
        local_VW[i] = VW[i];
        // PRE/POST variations
        local_PPVT[i] = convert_int4(PPVT[i]);
        local_PPVW[i] = PPVW[i];
#endif
    }

    // Copy cooperatively arrays of floats in chunks of float4s
#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        // SHD
        __attribute__((aligned(16)))
        __local float local_SHD[MAX_XFORMS_SHD_SIZE];
        #ifdef USE_RES
        for(int i = lid; i < (MAX_XFORMS_SHD_SIZE >> 2); i += lsize)
        #else
        for(int i = lid; i < ((RES * SHD_NUM_SIZE + 3) >> 2); i += lsize)
        #endif
            ((__local float4*)local_SHD)[i] = ((__global float4*)SHD)[i];
        #if (defined(USE_35) || defined(USE_37) || defined(USE_53) || defined(USE_56) || defined(USE_61) || defined(USE_69) || defined(USE_95))
            // PRM_F
            __attribute__((aligned(16)))
            __local float local_PRM_F[PRM_NUM_F_SIZE];
            #ifdef USE_RES
            for(int i = lid; i < ((PRM_NUM_F_SIZE) >> 2); i += lsize)
            #else
            for(int i = lid; i < ((RES * PRM_NUM_F) >> 2); i += lsize)
            #endif
                ((__local float4*)local_PRM_F)[i] = ((__global float4*)PRM_F)[i];
        #endif
        #if (defined(USE_27) || defined(USE_31) || defined(USE_32) || defined(USE_34) || defined(USE_36) || defined(USE_47) || defined(USE_49) || defined(USE_50) || defined(USE_51) || defined(USE_52) || defined(USE_63) || defined(USE_66) || defined(USE_69) || defined(USE_71) || defined(USE_72) || defined(USE_73) || defined(USE_74) || defined(USE_78) || defined(USE_79) || defined(USE_97) || defined(USE_98) || defined(USE_99) || defined(USE_101) || defined(USE_102))
            // PRM_F2
            __attribute__((aligned(16)))
            __local float2 local_PRM_F2[PRM_NUM_F2_SIZE];
            #ifdef USE_RES
            for(int i = lid; i < ((PRM_NUM_F2_SIZE) >> 1); i += lsize)
            #else
            for(int i = lid; i < ((RES * PRM_NUM_F2) >> 1); i += lsize)
            #endif
                ((__local float4*)local_PRM_F2)[i] = ((__global float4*)PRM_F2)[i];
        #endif
        #if (defined(USE_30) || defined(USE_38) || defined(USE_47) || defined(USE_48) || defined(USE_57) || defined(USE_63) || defined(USE_99) || defined(USE_105))
            // PRM_F3
            __local float4 local_PRM_F3[PRM_NUM_F3_SIZE]; // Marked as F3 becasue it was meant to be a vector array from vex
            #ifdef USE_RES
            for(int i = lid; i < PRM_NUM_F3_SIZE; i += lsize)
            #else
            for(int i = lid; i < (RES * PRM_NUM_F3); i += lsize)
            #endif
                local_PRM_F3[i] = PRM_F3[i];
        #endif
        #if (defined(USE_28) || defined(USE_29) || defined(USE_67) || defined(USE_75) || defined(USE_76) || defined(USE_77) || defined(USE_94) || defined(USE_96) || defined(USE_102))
            // PRM_F4
            __local float4 local_PRM_F4[PRM_NUM_F4_SIZE];
            #ifdef USE_RES
            for(int i = lid; i < PRM_NUM_F4_SIZE; i += lsize)
            #else
            for(int i = lid; i < (RES * PRM_NUM_F4); i += lsize)
            #endif
                local_PRM_F4[i] = PRM_F4[i];
        #endif
        #ifdef USE_XAOS
            // XST
            __attribute__((aligned(16)))
            __local float local_XST[MAX_XFORMS_XAOS_SIZE];
            #ifdef USE_RES
            for(int i = lid; i < ((MAX_XFORMS_XAOS_SIZE) >> 2); i += lsize)
            #else
            for(int i = lid; i < ((RES * RES + 3) >> 2); i += lsize)
            #endif
                ((__local float4*)local_XST)[i] = ((__global float4*)XST)[i];
        #endif
    #endif
#else
    // SHD
    __attribute__((aligned(16)))
    __local float local_SHD[MAX_XFORMS_SHD_SIZE];
    for(int i = lid; i < ((RES * SHD_NUM_SIZE + 3) >> 2); i += lsize)
        ((__local float4*)local_SHD)[i] = ((__global float4*)SHD)[i];
    // PRM_F
    __attribute__((aligned(16)))
    __local float local_PRM_F[PRM_NUM_F_SIZE];
    for(int i = lid; i < ((RES * PRM_NUM_F) >> 2); i += lsize)
        ((__local float4*)local_PRM_F)[i] = ((__global float4*)PRM_F)[i];
    // PRM_F2
    __attribute__((aligned(16)))
    __local float2 local_PRM_F2[PRM_NUM_F2_SIZE];
    for(int i = lid; i < ((RES * PRM_NUM_F2) >> 1); i += lsize)
        ((__local float4*)local_PRM_F2)[i] = ((__global float4*)PRM_F2)[i];
    // PRM_F3
    __local float4 local_PRM_F3[PRM_NUM_F3_SIZE]; // Marked as F3 becasue it was meant to be a vector array from vex
    for(int i = lid; i < (RES * PRM_NUM_F3); i += lsize)
        local_PRM_F3[i] = PRM_F3[i];
    // PRM_F4
    __local float4 local_PRM_F4[PRM_NUM_F4_SIZE];
    for(int i = lid; i < (RES * PRM_NUM_F4); i += lsize)
        local_PRM_F4[i] = PRM_F4[i];
    // XST
    __attribute__((aligned(16)))
    __local float local_XST[MAX_XFORMS_XAOS_SIZE];
    if(XS){
        for(int i = lid; i < ((RES * RES + 3) >> 2); i += lsize)
            ((__local float4*)local_XST)[i] = ((__global float4*)XST)[i];
    }
#endif

    barrier(CLK_LOCAL_MEM_FENCE);   // Wait for the copy to complete

    int gid = get_global_id(0);
    if (gid >= P_length)
        return;
    
    // init
    int idx;
    int high = RES - 1;
    float clr = 0.0f;
    
    // init RNG
    rng_state_t rng;
    x_rng_init(&rng, gid + OPID);  // unique per thread, per node
    
    // build starting sample (Biunit)
    float2 mem = (float2)(x_rng_next_neg1pos1(&rng), x_rng_next_neg1pos1(&rng));
    
    // if XAOS, pick a starting iterator/xform from distribution
#ifdef USE_SPECIALIZE
    #ifdef USE_XAOS
        idx = sample_cdf_binary(local_IW, high, x_rng_next_float(&rng));
    #endif
#else
    if(XS) idx = sample_cdf_binary(local_IW, high, x_rng_next_float(&rng));
#endif

    for (int i = 0; i < ITER; ++i){
        
        // Check sample
        if(any(!isfinite(mem))) mem = (float2)(x_rng_next_neg1pos1(&rng), x_rng_next_neg1pos1(&rng));
        
        // xform selection
#ifdef USE_SPECIALIZE
    #ifdef USE_XAOS
        idx = sample_cdf_binary(&local_XST[idx * RES], high, x_rng_next_float(&rng));
    #else
        idx = sample_cdf_binary(local_IW, high, x_rng_next_float(&rng));
    #endif
#else
        idx = sample_cdf_binary(XS ? &local_XST[idx * RES] : local_IW, high, x_rng_next_float(&rng));
#endif
    
        // parameterics data
#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        #if (defined(USE_35) || defined(USE_37) || defined(USE_53) || defined(USE_56) || defined(USE_61) || defined(USE_69) || defined(USE_95))
            __local float*  xf_prm_f  = &local_PRM_F[idx * PRM_NUM_F];
        #else
            __local float* xf_prm_f = 0;
        #endif
        #if (defined(USE_27) || defined(USE_31) || defined(USE_32) || defined(USE_34) || defined(USE_36) || defined(USE_47) || defined(USE_49) || defined(USE_50) || defined(USE_51) || defined(USE_52) || defined(USE_63) || defined(USE_66) || defined(USE_69) || defined(USE_71) || defined(USE_72) || defined(USE_73) || defined(USE_74) || defined(USE_78) || defined(USE_79) || defined(USE_97) || defined(USE_98) || defined(USE_99) || defined(USE_101) || defined(USE_102))
            __local float2* xf_prm_f2 = &local_PRM_F2[idx * PRM_NUM_F2];
        #else
            __local float2* xf_prm_f2 = 0;
        #endif
        #if (defined(USE_30) || defined(USE_38) || defined(USE_47) || defined(USE_48) || defined(USE_57) || defined(USE_63) || defined(USE_99) || defined(USE_105))
            __local float4* xf_prm_f3 = &local_PRM_F3[idx * PRM_NUM_F3];
        #else
            __local float4* xf_prm_f3 = 0;
        #endif
        #if (defined(USE_28) || defined(USE_29) || defined(USE_67) || defined(USE_75) || defined(USE_76) || defined(USE_77) || defined(USE_94) || defined(USE_96) || defined(USE_102))
            __local float4* xf_prm_f4 = &local_PRM_F4[idx * PRM_NUM_F4];
        #else
            __local float4* xf_prm_f4 = 0;
        #endif
    #else
        __local float*  xf_prm_f  = 0;
        __local float2* xf_prm_f2 = 0;
        __local float4* xf_prm_f3 = 0;
        __local float4* xf_prm_f4 = 0;
    #endif
#else
        __local float*  xf_prm_f  = &local_PRM_F[idx * PRM_NUM_F];
        __local float2* xf_prm_f2 = &local_PRM_F2[idx * PRM_NUM_F2];
        __local float4* xf_prm_f3 = &local_PRM_F3[idx * PRM_NUM_F3];
        __local float4* xf_prm_f4 = &local_PRM_F4[idx * PRM_NUM_F4];
#endif
        
        // pre affine 
        affine_t pa = local_PRE_AFFINE[idx];
        mem = affine(mem, pa);

#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        #if (defined(USE_PB) || defined(USE_PRE1) || defined(USE_PRE2) || defined(USE_POST1))
            // PRE/POST data
            int4 vt = local_PPVT[idx];
            float4 vw = local_PPVW[idx];
        #endif
        #ifdef USE_POST1
            // POST1 data
            int pvt = vt.w;
            float pvw = vw.w;
        #endif
        #ifdef USE_PB
            #ifdef USE_PB_ALL
                mem += CL_V_PREBLUR(vw.x, &rng);
            #else
                if (vw.x > 0.0f) mem += CL_V_PREBLUR(vw.x, &rng);
            #endif
        #endif
        #ifdef USE_PRE1
            #ifdef USE_PRE1_ALL
                mem = CL_V_DISPATCH_PRE1(vt.y, mem, vw.y, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
            #else
                if (vw.y > 0.0f) mem = CL_V_DISPATCH_PRE1(vt.y, mem, vw.y, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
            #endif
        #endif
        #ifdef USE_PRE2
            #ifdef USE_PRE2_ALL
                mem = CL_V_DISPATCH_PRE2(vt.z, mem, vw.z, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
            #else
                if (vw.z > 0.0f) mem = CL_V_DISPATCH_PRE2(vt.z, mem, vw.z, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
            #endif
        #endif
        // VAR data
        #if (defined(USE_PB) || defined(USE_PRE1) || defined(USE_PRE2) || defined(USE_POST1))
            vt = local_VT[idx];
            vw = local_VW[idx];
        #else
            int4 vt = local_VT[idx];
            float4 vw = local_VW[idx];
        #endif
    #endif
        // VAR
        float2 _tmp = (float2)(0.0f);
    #ifdef USE_VAR1
        #ifdef USE_VAR1_ALL
            _tmp += CL_V_DISPATCH_VAR1(vt.x, mem, vw.x, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #else
            if (vw.x != 0.0f) _tmp += CL_V_DISPATCH_VAR1(vt.x, mem, vw.x, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #endif
    #endif
    #ifdef USE_VAR2
        #ifdef USE_VAR2_ALL
            _tmp += CL_V_DISPATCH_VAR2(vt.y, mem, vw.y, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #else
            if (vw.y != 0.0f) _tmp += CL_V_DISPATCH_VAR2(vt.y, mem, vw.y, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #endif
    #endif
    #ifdef USE_VAR3
        #ifdef USE_VAR3_ALL
            _tmp += CL_V_DISPATCH_VAR3(vt.z, mem, vw.z, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #else
            if (vw.z != 0.0f) _tmp += CL_V_DISPATCH_VAR3(vt.z, mem, vw.z, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #endif
    #endif
    #ifdef USE_VAR4
        #ifdef USE_VAR4_ALL
            _tmp += CL_V_DISPATCH_VAR4(vt.w, mem, vw.w, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #else
            if (vw.w != 0.0f) _tmp += CL_V_DISPATCH_VAR4(vt.w, mem, vw.w, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        #endif
    #endif

        // POST
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        #ifdef USE_POST1
            #ifdef USE_POST1_ALL
                _tmp = CL_V_DISPATCH_POST1(pvt, _tmp, pvw, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
            #else
                if (pvw > 0.0f) _tmp = CL_V_DISPATCH_POST1(pvt, _tmp, pvw, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
            #endif
        #endif
    #endif

        // post affine
    #ifdef USE_POST_AFFINE
        #ifdef USE_POST_AFFINE_ALL
            _tmp = affine(_tmp, local_POST_AFFINE[idx]);
        #else
            if(local_POST[idx]) _tmp = affine(_tmp, local_POST_AFFINE[idx]);
        #endif
    #endif
#else
        // PRE/POST data
        int4 vt = local_PPVT[idx]; int pvt = vt.w;
        float4 vw = local_PPVW[idx]; float pvw = vw.w;

        // PRE
        if (vw.x > 0.0f) mem += CL_V_PREBLUR(vw.x, &rng);
        if (vw.y > 0.0f) mem  = CL_V_DISPATCH(vt.y, mem, vw.y, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        if (vw.z > 0.0f) mem  = CL_V_DISPATCH(vt.z, mem, vw.z, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        
        // VAR data
        vt = local_VT[idx];
        vw = local_VW[idx];
        // VAR
        float2 _tmp = (float2)(0.0f);
        if (vw.x != 0.0f) _tmp += CL_V_DISPATCH(vt.x, mem, vw.x, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        if (vw.y != 0.0f) _tmp += CL_V_DISPATCH(vt.y, mem, vw.y, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        if (vw.z != 0.0f) _tmp += CL_V_DISPATCH(vt.z, mem, vw.z, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);
        if (vw.w != 0.0f) _tmp += CL_V_DISPATCH(vt.w, mem, vw.w, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);

        // POST
        if (pvw > 0.0f) _tmp = CL_V_DISPATCH(pvt, _tmp, pvw, pa.xy.zw, pa.o.xy, F3C, &rng, xf_prm_f, xf_prm_f2, xf_prm_f3, xf_prm_f4);

        // post affine
        if(local_POST[idx]) _tmp = affine(_tmp, local_POST_AFFINE[idx]);
#endif
#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        // color
        clr = local_SHD[idx] + local_SHD[idx + RES] * clr;
    #else
        clr = 0.0f;
    #endif
#else
        // color
        clr = local_SHD[idx] + local_SHD[idx + RES] * clr;
#endif
        // update
        mem = _tmp;
    }
    
#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2) || defined(USE_VAR3) || defined(USE_VAR4))
        // Alpha value
        float a = local_SHD[(RES << 1) + idx];
    #else
        float a = 0.0f;
    #endif
#else
    // Alpha value
    float a = local_SHD[(RES << 1) + idx];
#endif

    // OUT
    vstore3((float3)(mem, 0.0f), gid, P);
    ALPHA[gid]   = a;
    COLOR[gid]   = clr;
    PSCALE[gid]  = PSCL * a;
}





// ----------------------------
// CL FLAM3 FF kernel (finalXform)
//
// The FF(finalXform) Kernel function.
// This will be called from the Houdini OpenCL node.
// ----------------------------

__kernel void cl_flam3_ff( 
    const int F3C,
    const int OPID,
    int P_length,
    __global float * restrict P,
    int FF_X_length,
    int FF_X_tuplesize,
    global int * restrict FF_X_index,
    global float2 * restrict FF_X,
    int FF_Y_length,
    int FF_Y_tuplesize,
    global int * restrict FF_Y_index,
    global float2 * restrict FF_Y,
    int FF_O_length,
    int FF_O_tuplesize,
    global int * restrict FF_O_index,
    global float2 * restrict FF_O,
    const int    FF_POST,     // ON(1) or OFF(0)
    const float4 FF_PRE_VT,   // PREV1T, unused(0), unused(0), unused(0) -> Just in case I need more in the future
    const float4 FF_PRE_VW,   // PREV1W, unused(0), unused(0), unused(0) -> Just in case I need more in the future
    const float4 FF_VPP_VT,   // V1T, V2T, POSTV1T, POSTV2T
    const float4 FF_VPP_VW,   // V1W, V2W, POSTV1W, POSTV2W
    int FF_PRM_F_length,
    int FF_PRM_F_tuplesize,
    __global int * restrict FF_PRM_F_index,
    __global float * restrict FF_PRM_F,
    int FF_PRM_F2_length,
    int FF_PRM_F2_tuplesize,
    __global int * restrict FF_PRM_F2_index,
    __global float2 * restrict FF_PRM_F2,
    int FF_PRM_F3_length,
    int FF_PRM_F3_tuplesize,
    __global int * restrict FF_PRM_F3_index,
    __global float4 * restrict FF_PRM_F3,   // Casted as float4 instead of float3 array so it map correctly
    int FF_PRM_F4_length,
    int FF_PRM_F4_tuplesize,
    __global int * restrict FF_PRM_F4_index,
    __global float4 * restrict FF_PRM_F4

)
{
    // copy data to local memory
    int lid = get_local_id(0);
    int lsize = get_local_size(0);

    // pre and post affine
    __local affine_t local_FF_AFFINE[FF_RES_PRM];

    // copy cooperatively
    for(int i = lid; i < FF_RES_PRM; i += lsize){
        
        // pre and post affine
        local_FF_AFFINE[i].xy = (float4)(FF_X[i], FF_Y[i]);
        local_FF_AFFINE[i].o = (float4)(FF_O[i], 0.0f, 0.0f);
    }

    // Copy arrays of floats in chunks of float4s

#ifdef USE_SPECIALIZE
    #if (defined(USE_VAR1) || defined(USE_VAR2))
        #if (defined(USE_35) || defined(USE_37) || defined(USE_53) || defined(USE_56) || defined(USE_61) || defined(USE_69) || defined(USE_95))
            // FF PRM_F
            __attribute__((aligned(16)))
            __local float local_FF_PRM_F[FF_PRM_NUM_F_SIZE];
            for(int i = lid; i < (FF_PRM_NUM_F_SIZE >> 2); i += lsize)
                ((__local float4*)local_FF_PRM_F)[i] = ((__global float4*)FF_PRM_F)[i];
        #else
            __local float* local_FF_PRM_F = 0;
        #endif
        #if (defined(USE_27) || defined(USE_31) || defined(USE_32) || defined(USE_34) || defined(USE_36) || defined(USE_47) || defined(USE_49) || defined(USE_50) || defined(USE_51) || defined(USE_52) || defined(USE_63) || defined(USE_66) || defined(USE_69) || defined(USE_71) || defined(USE_72) || defined(USE_73) || defined(USE_74) || defined(USE_78) || defined(USE_79) || defined(USE_97) || defined(USE_98) || defined(USE_99) || defined(USE_101) || defined(USE_102))
            // FF PRM_F2
            __attribute__((aligned(16)))
            __local float2 local_FF_PRM_F2[FF_PRM_NUM_F2_SIZE];
            for(int i = lid; i < (FF_PRM_NUM_F2_SIZE >> 1); i += lsize)
                ((__local float4*)local_FF_PRM_F2)[i] = ((__global float4*)FF_PRM_F2)[i];
        #else
            __local float2* local_FF_PRM_F2 = 0;
        #endif
        #if (defined(USE_30) || defined(USE_38) || defined(USE_47) || defined(USE_48) || defined(USE_57) || defined(USE_63) || defined(USE_99) || defined(USE_105))
            // FF PRM_F3
            __local float4 local_FF_PRM_F3[FF_PRM_NUM_F3_SIZE]; // Marked as F3 becasue it was meant to be a vector array from vex
            for(int i = lid; i < FF_PRM_NUM_F3_SIZE; i += lsize)
                local_FF_PRM_F3[i] = FF_PRM_F3[i];
        #else
            __local float4* local_FF_PRM_F3 = 0;
        #endif
        #if (defined(USE_28) || defined(USE_29) || defined(USE_67) || defined(USE_75) || defined(USE_76) || defined(USE_77) || defined(USE_94) || defined(USE_96) || defined(USE_102))
            // FF PRM_F4
            __local float4 local_FF_PRM_F4[FF_PRM_NUM_F4_SIZE];
            for(int i = lid; i < FF_PRM_NUM_F4_SIZE; i += lsize)
                local_FF_PRM_F4[i] = FF_PRM_F4[i];
        #else
            __local float4* local_FF_PRM_F4 = 0;
        #endif
    #endif
#else
    // FF PRM_F
    __attribute__((aligned(16)))
    __local float local_FF_PRM_F[FF_PRM_NUM_F_SIZE];
    for(int i = lid; i < (FF_PRM_NUM_F_SIZE >> 2); i += lsize)
        ((__local float4*)local_FF_PRM_F)[i] = ((__global float4*)FF_PRM_F)[i];
    // FF PRM_F2
    __attribute__((aligned(16)))
    __local float2 local_FF_PRM_F2[FF_PRM_NUM_F2_SIZE];
    for(int i = lid; i < (FF_PRM_NUM_F2_SIZE >> 1); i += lsize)
        ((__local float4*)local_FF_PRM_F2)[i] = ((__global float4*)FF_PRM_F2)[i];
    // FF PRM_F3
    __local float4 local_FF_PRM_F3[FF_PRM_NUM_F3_SIZE]; // Marked as F3 becasue it was meant to be a vector array from vex
    for(int i = lid; i < FF_PRM_NUM_F3_SIZE; i += lsize)
        local_FF_PRM_F3[i] = FF_PRM_F3[i];
    // FF PRM_F4
    __local float4 local_FF_PRM_F4[FF_PRM_NUM_F4_SIZE];
    for(int i = lid; i < FF_PRM_NUM_F4_SIZE; i += lsize)
        local_FF_PRM_F4[i] = FF_PRM_F4[i];
#endif

    barrier(CLK_LOCAL_MEM_FENCE);   // Wait for the copy to complete

    int gid = get_global_id(0);
    if (gid >= P_length)
        return;

    // get sample
    float2 mem = vload3(gid, P).xy;

    // RNG init
    rng_state_t rng;
    x_rng_init(&rng, gid + OPID);  // unique per thread, per node
    
    // pp parameterics data
#ifdef USE_SPECIALIZE
    #if (((defined(USE_VAR1) || defined(USE_VAR2))) && (defined(USE_PRE1) || defined(USE_POST1) || defined(USE_POST2)))
        #if (defined(USE_35) || defined(USE_37) || defined(USE_53) || defined(USE_56) || defined(USE_61) || defined(USE_69) || defined(USE_95))
            __local float*  ff_pp_prm_f  = &local_FF_PRM_F[PRM_NUM_F];
        #else
            __local float* ff_pp_prm_f = 0;
        #endif
        #if (defined(USE_27) || defined(USE_31) || defined(USE_32) || defined(USE_34) || defined(USE_36) || defined(USE_47) || defined(USE_49) || defined(USE_50) || defined(USE_51) || defined(USE_52) || defined(USE_63) || defined(USE_66) || defined(USE_69) || defined(USE_71) || defined(USE_72) || defined(USE_73) || defined(USE_74) || defined(USE_78) || defined(USE_79) || defined(USE_97) || defined(USE_98) || defined(USE_99) || defined(USE_101) || defined(USE_102))
            __local float2* ff_pp_prm_f2 = &local_FF_PRM_F2[PRM_NUM_F2];
        #else
            __local float2* ff_pp_prm_f2 = 0;
        #endif
        #if (defined(USE_30) || defined(USE_38) || defined(USE_47) || defined(USE_48) || defined(USE_57) || defined(USE_63) || defined(USE_99) || defined(USE_105))
            __local float4* ff_pp_prm_f3 = &local_FF_PRM_F3[PRM_NUM_F3];
        #else
            __local float4* ff_pp_prm_f3 = 0;
        #endif
        #if (defined(USE_28) || defined(USE_29) || defined(USE_67) || defined(USE_75) || defined(USE_76) || defined(USE_77) || defined(USE_94) || defined(USE_96) || defined(USE_102))
            __local float4* ff_pp_prm_f4 = &local_FF_PRM_F4[PRM_NUM_F4];
        #else
            __local float4* ff_pp_prm_f4 = 0;
        #endif
    #else
        __local float* ff_pp_prm_f = 0;
        __local float2* ff_pp_prm_f2 = 0;
        __local float4* ff_pp_prm_f3 = 0;
        __local float4* ff_pp_prm_f4 = 0;
    #endif
#else
    __local float*  ff_pp_prm_f  = &local_FF_PRM_F[PRM_NUM_F];
    __local float2* ff_pp_prm_f2 = &local_FF_PRM_F2[PRM_NUM_F2];
    __local float4* ff_pp_prm_f3 = &local_FF_PRM_F3[PRM_NUM_F3];
    __local float4* ff_pp_prm_f4 = &local_FF_PRM_F4[PRM_NUM_F4];
#endif
    
    // pre affine 
    affine_t pa = local_FF_AFFINE[0];
    mem = affine(mem, pa);
#ifdef USE_SPECIALIZE
        // PRE
    #if (defined(USE_VAR1) || defined(USE_VAR2))
        #ifdef USE_PRE1
            mem  = CL_V_DISPATCH_PRE1(FF_PRE_VT.x, mem, FF_PRE_VW.x, pa.xy.zw, pa.o.xy, F3C, &rng, ff_pp_prm_f, ff_pp_prm_f2, ff_pp_prm_f3, ff_pp_prm_f4);
        #endif
    #endif
        
        // VAR
        float2 _tmp = (float2)(0.0f);
    #ifdef USE_VAR1
        _tmp += CL_V_DISPATCH_VAR1(FF_VPP_VT.x, mem, FF_VPP_VW.x, pa.xy.zw, pa.o.xy, F3C, &rng, local_FF_PRM_F, local_FF_PRM_F2, local_FF_PRM_F3, local_FF_PRM_F4);
    #endif
    #ifdef USE_VAR2
        _tmp += CL_V_DISPATCH_VAR2(FF_VPP_VT.y, mem, FF_VPP_VW.y, pa.xy.zw, pa.o.xy, F3C, &rng, local_FF_PRM_F, local_FF_PRM_F2, local_FF_PRM_F3, local_FF_PRM_F4);
    #endif
        
        // POST
    #if (defined(USE_VAR1) || defined(USE_VAR2))
        #ifdef USE_POST1
            _tmp = CL_V_DISPATCH_POST1(FF_VPP_VT.z, _tmp, FF_VPP_VW.z, pa.xy.zw, pa.o.xy, F3C, &rng, ff_pp_prm_f, ff_pp_prm_f2, ff_pp_prm_f3, ff_pp_prm_f4);
        #endif
        #ifdef USE_POST2
            _tmp = CL_V_DISPATCH_POST2(FF_VPP_VT.w, _tmp, FF_VPP_VW.w, pa.xy.zw, pa.o.xy, F3C, &rng, ff_pp_prm_f, ff_pp_prm_f2, ff_pp_prm_f3, ff_pp_prm_f4);
        #endif
    #endif

        // post affine
    #ifdef USE_POST_AFFINE
        _tmp = affine(_tmp, local_FF_AFFINE[1]);
    #endif
#else
    // PRE
    if (FF_PRE_VW.x > 0.0f) mem  = CL_V_DISPATCH(FF_PRE_VT.x, mem, FF_PRE_VW.x, pa.xy.zw, pa.o.xy, F3C, &rng, ff_pp_prm_f, ff_pp_prm_f2, ff_pp_prm_f3, ff_pp_prm_f4);
    
    // VAR
    float2 _tmp = (float2)(0.0f);
    if (FF_VPP_VW.x != 0.0f) _tmp += CL_V_DISPATCH(FF_VPP_VT.x, mem, FF_VPP_VW.x, pa.xy.zw, pa.o.xy, F3C, &rng, local_FF_PRM_F, local_FF_PRM_F2, local_FF_PRM_F3, local_FF_PRM_F4);
    if (FF_VPP_VW.y != 0.0f) _tmp += CL_V_DISPATCH(FF_VPP_VT.y, mem, FF_VPP_VW.y, pa.xy.zw, pa.o.xy, F3C, &rng, local_FF_PRM_F, local_FF_PRM_F2, local_FF_PRM_F3, local_FF_PRM_F4);
    
    // POST
    if (FF_VPP_VW.z > 0.0f) _tmp = CL_V_DISPATCH(FF_VPP_VT.z, _tmp, FF_VPP_VW.z, pa.xy.zw, pa.o.xy, F3C, &rng, ff_pp_prm_f, ff_pp_prm_f2, ff_pp_prm_f3, ff_pp_prm_f4);
    if (FF_VPP_VW.w > 0.0f) _tmp = CL_V_DISPATCH(FF_VPP_VT.w, _tmp, FF_VPP_VW.w, pa.xy.zw, pa.o.xy, F3C, &rng, ff_pp_prm_f, ff_pp_prm_f2, ff_pp_prm_f3, ff_pp_prm_f4);

    // post affine    
    if(FF_POST) _tmp = affine(_tmp, local_FF_AFFINE[1]);
#endif
    
    // update
    mem = _tmp;
    
    // OUT
    vstore3((float3)(mem, 0.0f), gid, P);
}

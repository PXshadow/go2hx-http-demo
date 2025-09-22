package go.math.big;
/**
    * Exponent and precision limits.
    
    * largest supported exponent
**/
var maxExp : go.GoUInt64 = 2147483647i64;
/**
    * Exponent and precision limits.
    
    * smallest supported exponent
**/
var minExp : go.GoUInt64 = -2147483648i64;
/**
    * Exponent and precision limits.
    
    * largest (theoretically) supported precision; likely memory-limited
**/
var maxPrec : go.GoUInt64 = 4294967295i64;
/**
    * These constants define supported rounding modes.
    
    * == IEEE 754-2008 roundTiesToEven
**/
var toNearestEven : RoundingMode = 0i64;
/**
    * These constants define supported rounding modes.
    
    * == IEEE 754-2008 roundTiesToAway
**/
var toNearestAway : RoundingMode = 1i64;
/**
    * These constants define supported rounding modes.
    
    * == IEEE 754-2008 roundTowardZero
**/
var toZero : RoundingMode = 2i64;
/**
    * These constants define supported rounding modes.
    
    * no IEEE 754-2008 equivalent
**/
var awayFromZero : RoundingMode = 3i64;
/**
    * These constants define supported rounding modes.
    
    * == IEEE 754-2008 roundTowardNegative
**/
var toNegativeInf : RoundingMode = 4i64;
/**
    * These constants define supported rounding modes.
    
    * == IEEE 754-2008 roundTowardPositive
**/
var toPositiveInf : RoundingMode = 5i64;
/**
    * Constants describing the Accuracy of a Float.
    
    
**/
var below : Accuracy = -1i64;
/**
    * Constants describing the Accuracy of a Float.
    
    
**/
var exact : Accuracy = 0i64;
/**
    * Constants describing the Accuracy of a Float.
    
    
**/
var above : Accuracy = 1i64;
/**
    * MaxBase is the largest number base accepted for string conversions.
    
    
**/
var maxBase : go.GoInt32 = 62i64;
/**
    * A nonzero finite Float represents a multi-precision floating point number
    * 
    * 	sign × mantissa × 2**exponent
    * 
    * with 0.5 <= mantissa < 1.0, and MinExp <= exponent <= MaxExp.
    * A Float may also be zero (+0, -0) or infinite (+Inf, -Inf).
    * All Floats are ordered, and the ordering of two Floats x and y
    * is defined by x.Cmp(y).
    * 
    * Each Float value also has a precision, rounding mode, and accuracy.
    * The precision is the maximum number of mantissa bits available to
    * represent the value. The rounding mode specifies how a result should
    * be rounded to fit into the mantissa bits, and accuracy describes the
    * rounding error with respect to the exact result.
    * 
    * Unless specified otherwise, all operations (including setters) that
    * specify a *Float variable for the result (usually via the receiver
    * with the exception of MantExp), round the numeric result according
    * to the precision and rounding mode of the result variable.
    * 
    * If the provided result precision is 0 (see below), it is set to the
    * precision of the argument with the largest precision value before any
    * rounding takes place, and the rounding mode remains unchanged. Thus,
    * uninitialized Floats provided as result arguments will have their
    * precision set to a reasonable value determined by the operands, and
    * their mode is the zero value for RoundingMode (ToNearestEven).
    * 
    * By setting the desired precision to 24 or 53 and using matching rounding
    * mode (typically ToNearestEven), Float operations produce the same results
    * as the corresponding float32 or float64 IEEE-754 arithmetic for operands
    * that correspond to normal (i.e., not denormal) float32 or float64 numbers.
    * Exponent underflow and overflow lead to a 0 or an Infinity for different
    * values than IEEE-754 because Float exponents have a much larger range.
    * 
    * The zero (uninitialized) value for a Float is ready to use and represents
    * the number +0.0 exactly, with precision 0 and rounding mode ToNearestEven.
    * 
    * Operations always take pointer arguments (*Float) rather
    * than Float values, and each unique Float value requires
    * its own unique *Float pointer. To "copy" a Float value,
    * an existing (or newly allocated) Float must be set to
    * a new value using the Float.Set method; shallow copies
    * of Floats are not supported and may lead to errors.
    
    
    * @see https://pkg.go.dev/math/big/#Float_
**/
@:eager typedef Float_ = go._internal.math.big.Big_float_.Float_;
/**
    * An ErrNaN panic is raised by a Float operation that would lead to
    * a NaN under IEEE-754 rules. An ErrNaN implements the error interface.
    
    
    * @see https://pkg.go.dev/math/big/#ErrNaN
**/
@:eager typedef ErrNaN = go._internal.math.big.Big_errnan.ErrNaN;
/**
    * An Int represents a signed multi-precision integer.
    * The zero value for an Int represents the value 0.
    * 
    * Operations always take pointer arguments (*Int) rather
    * than Int values, and each unique Int value requires
    * its own unique *Int pointer. To "copy" an Int value,
    * an existing (or newly allocated) Int must be set to
    * a new value using the Int.Set method; shallow copies
    * of Ints are not supported and may lead to errors.
    * 
    * Note that methods may leak the Int's value through timing side-channels.
    * Because of this and because of the scope and complexity of the
    * implementation, Int is not well-suited to implement cryptographic operations.
    * The standard library avoids exposing non-trivial Int methods to
    * attacker-controlled inputs and the determination of whether a bug in math/big
    * is considered a security vulnerability might depend on the impact on the
    * standard library.
    
    
    * @see https://pkg.go.dev/math/big/#Int_
**/
@:eager typedef Int_ = go._internal.math.big.Big_int_.Int_;
/**
    * A Rat represents a quotient a/b of arbitrary precision.
    * The zero value for a Rat represents the value 0.
    * 
    * Operations always take pointer arguments (*Rat) rather
    * than Rat values, and each unique Rat value requires
    * its own unique *Rat pointer. To "copy" a Rat value,
    * an existing (or newly allocated) Rat must be set to
    * a new value using the Rat.Set method; shallow copies
    * of Rats are not supported and may lead to errors.
    
    
    * @see https://pkg.go.dev/math/big/#Rat
**/
@:eager typedef Rat = go._internal.math.big.Big_rat.Rat;
/**
    * A Word represents a single digit of a multi-precision unsigned integer.
    * @see https://pkg.go.dev/math/big/#Word
**/
@:eager typedef Word = go._internal.math.big.Big_word.Word;
/**
    * RoundingMode determines how a Float value is rounded to the
    * desired precision. Rounding may change the Float value; the
    * rounding error is described by the Float's Accuracy.
    * @see https://pkg.go.dev/math/big/#RoundingMode
**/
@:eager typedef RoundingMode = go._internal.math.big.Big_roundingmode.RoundingMode;
/**
    * Accuracy describes the rounding error produced by the most recent
    * operation that generated a Float value, relative to the exact value.
    * @see https://pkg.go.dev/math/big/#Accuracy
**/
@:eager typedef Accuracy = go._internal.math.big.Big_accuracy.Accuracy;
@:eager typedef Float__asInterface = go._internal.math.big.Big_float__asinterface.Float__asInterface;
@:eager typedef Float_Pointer = go._internal.math.big.Big_float_pointer.Float_Pointer;
@:eager typedef ErrNaN_asInterface = go._internal.math.big.Big_errnan_asinterface.ErrNaN_asInterface;
@:eager typedef ErrNaNPointer = go._internal.math.big.Big_errnanpointer.ErrNaNPointer;
@:eager typedef Int__asInterface = go._internal.math.big.Big_int__asinterface.Int__asInterface;
@:eager typedef Int_Pointer = go._internal.math.big.Big_int_pointer.Int_Pointer;
@:eager typedef Rat_asInterface = go._internal.math.big.Big_rat_asinterface.Rat_asInterface;
@:eager typedef RatPointer = go._internal.math.big.Big_ratpointer.RatPointer;
@:eager typedef Word_asInterface = go._internal.math.big.Big_word_asinterface.Word_asInterface;
@:eager typedef WordPointer = go._internal.math.big.Big_wordpointer.WordPointer;
@:eager typedef RoundingMode_asInterface = go._internal.math.big.Big_roundingmode_asinterface.RoundingMode_asInterface;
@:eager typedef RoundingModePointer = go._internal.math.big.Big_roundingmodepointer.RoundingModePointer;
@:eager typedef Accuracy_asInterface = go._internal.math.big.Big_accuracy_asinterface.Accuracy_asInterface;
@:eager typedef AccuracyPointer = go._internal.math.big.Big_accuracypointer.AccuracyPointer;
@:eager typedef Float_Pointer_asInterface = go._internal.math.big.Big_float_pointer_asinterface.Float_Pointer_asInterface;
@:eager typedef Float_PointerPointer = go._internal.math.big.Big_float_pointerpointer.Float_PointerPointer;
@:eager typedef ErrNaNPointer_asInterface = go._internal.math.big.Big_errnanpointer_asinterface.ErrNaNPointer_asInterface;
@:eager typedef ErrNaNPointerPointer = go._internal.math.big.Big_errnanpointerpointer.ErrNaNPointerPointer;
@:eager typedef Int_Pointer_asInterface = go._internal.math.big.Big_int_pointer_asinterface.Int_Pointer_asInterface;
@:eager typedef Int_PointerPointer = go._internal.math.big.Big_int_pointerpointer.Int_PointerPointer;
@:eager typedef RatPointer_asInterface = go._internal.math.big.Big_ratpointer_asinterface.RatPointer_asInterface;
@:eager typedef RatPointerPointer = go._internal.math.big.Big_ratpointerpointer.RatPointerPointer;
@:eager typedef WordPointer_asInterface = go._internal.math.big.Big_wordpointer_asinterface.WordPointer_asInterface;
@:eager typedef WordPointerPointer = go._internal.math.big.Big_wordpointerpointer.WordPointerPointer;
@:eager typedef RoundingModePointer_asInterface = go._internal.math.big.Big_roundingmodepointer_asinterface.RoundingModePointer_asInterface;
@:eager typedef RoundingModePointerPointer = go._internal.math.big.Big_roundingmodepointerpointer.RoundingModePointerPointer;
@:eager typedef AccuracyPointer_asInterface = go._internal.math.big.Big_accuracypointer_asinterface.AccuracyPointer_asInterface;
@:eager typedef AccuracyPointerPointer = go._internal.math.big.Big_accuracypointerpointer.AccuracyPointerPointer;
/**
    * 
    * Package big implements arbitrary-precision arithmetic (big numbers).
    * The following numeric types are supported:
    * 
    * 	Int    signed integers
    * 	Rat    rational numbers
    * 	Float  floating-point numbers
    * 
    * The zero value for an Int, Rat, or Float correspond to 0. Thus, new
    * values can be declared in the usual ways and denote 0 without further
    * initialization:
    * 
    * 	var x Int        // &x is an *Int of value 0
    * 	var r = &Rat{}   // r is a *Rat of value 0
    * 	y := new(Float)  // y is a *Float of value 0
    * 
    * Alternatively, new values can be allocated and initialized with factory
    * functions of the form:
    * 
    * 	func NewT(v V) *T
    * 
    * For instance, NewInt(x) returns an *Int set to the value of the int64
    * argument x, NewRat(a, b) returns a *Rat set to the fraction a/b where
    * a and b are int64 values, and NewFloat(f) returns a *Float initialized
    * to the float64 argument f. More flexibility is provided with explicit
    * setters, for instance:
    * 
    * 	var z1 Int
    * 	z1.SetUint64(123)                 // z1 := 123
    * 	z2 := new(Rat).SetFloat64(1.25)   // z2 := 5/4
    * 	z3 := new(Float).SetInt(z1)       // z3 := 123.0
    * 
    * Setters, numeric operations and predicates are represented as methods of
    * the form:
    * 
    * 	func (z *T) SetV(v V) *T          // z = v
    * 	func (z *T) Unary(x *T) *T        // z = unary x
    * 	func (z *T) Binary(x, y *T) *T    // z = x binary y
    * 	func (x *T) Pred() P              // p = pred(x)
    * 
    * with T one of Int, Rat, or Float. For unary and binary operations, the
    * result is the receiver (usually named z in that case; see below); if it
    * is one of the operands x or y it may be safely overwritten (and its memory
    * reused).
    * 
    * Arithmetic expressions are typically written as a sequence of individual
    * method calls, with each call corresponding to an operation. The receiver
    * denotes the result and the method arguments are the operation's operands.
    * For instance, given three *Int values a, b and c, the invocation
    * 
    * 	c.Add(a, b)
    * 
    * computes the sum a + b and stores the result in c, overwriting whatever
    * value was held in c before. Unless specified otherwise, operations permit
    * aliasing of parameters, so it is perfectly ok to write
    * 
    * 	sum.Add(sum, x)
    * 
    * to accumulate values x in a sum.
    * 
    * (By always passing in a result value via the receiver, memory use can be
    * much better controlled. Instead of having to allocate new memory for each
    * result, an operation can reuse the space allocated for the result value,
    * and overwrite that value with the new result in the process.)
    * 
    * Notational convention: Incoming method parameters (including the receiver)
    * are named consistently in the API to clarify their use. Incoming operands
    * are usually named x, y, a, b, and so on, but never z. A parameter specifying
    * the result is named z (typically the receiver).
    * 
    * For instance, the arguments for (*Int).Add are named x and y, and because
    * the receiver specifies the result destination, it is called z:
    * 
    * 	func (z *Int) Add(x, y *Int) *Int
    * 
    * Methods of this form typically return the incoming receiver as well, to
    * enable simple call chaining.
    * 
    * Methods which don't require a result value to be passed in (for instance,
    * Int.Sign), simply return the result. In this case, the receiver is typically
    * the first operand, named x:
    * 
    * 	func (x *Int) Sign() int
    * 
    * Various methods support conversions between strings and corresponding
    * numeric values, and vice versa: *Int, *Rat, and *Float values implement
    * the Stringer interface for a (default) string representation of the value,
    * but also provide SetString methods to initialize a value from a string in
    * a variety of supported formats (see the respective SetString documentation).
    * 
    * Finally, *Int, *Rat, and *Float satisfy [fmt.Scanner] for scanning
    * and (except for *Rat) the Formatter interface for formatted printing.
    * 
**/
class Big {
    /**
        * NewFloat allocates and returns a new Float set to x,
        * with precision 53 and rounding mode ToNearestEven.
        * NewFloat panics with ErrNaN if x is a NaN.
        * @see https://pkg.go.dev/math/big/#NewFloat
    **/
    static public inline function newFloat(_x:go.GoFloat64):go.Ref<go._internal.math.big.Big_float_.Float_> return go._internal.math.big.Big_newfloat.newFloat(_x);
    /**
        * ParseFloat is like f.Parse(s, base) with f set to the given precision
        * and rounding mode.
        * @see https://pkg.go.dev/math/big/#ParseFloat
    **/
    static public inline function parseFloat(_s:go.GoString, _base:go.GoInt, _prec:go.GoUInt, _mode:RoundingMode):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : go.GoInt; var _2 : go.Error; } return go._internal.math.big.Big_parsefloat.parseFloat(_s, _base, _prec, _mode);
    /**
        * NewInt allocates and returns a new Int set to x.
        * @see https://pkg.go.dev/math/big/#NewInt
    **/
    static public inline function newInt(_x:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> return go._internal.math.big.Big_newint.newInt(_x);
    /**
        * Jacobi returns the Jacobi symbol (x/y), either +1, -1, or 0.
        * The y argument must be an odd integer.
        * @see https://pkg.go.dev/math/big/#Jacobi
    **/
    static public inline function jacobi(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt return go._internal.math.big.Big_jacobi.jacobi(_x, _y);
    /**
        * NewRat creates a new Rat with numerator a and denominator b.
        * @see https://pkg.go.dev/math/big/#NewRat
    **/
    static public inline function newRat(_a:go.GoInt64, _b:go.GoInt64):go.Ref<go._internal.math.big.Big_rat.Rat> return go._internal.math.big.Big_newrat.newRat(_a, _b);
}

package go.crypto.internal.edwards25519;
/**
    * Point represents a point on the edwards25519 curve.
    * 
    * This type works similarly to math/big.Int, and all arguments and receivers
    * are allowed to alias.
    * 
    * The zero value is NOT valid, and it may be used only as a receiver.
    
    
    * @see https://pkg.go.dev/crypto/internal/edwards25519/#Point
**/
@:eager typedef Point = go._internal.crypto.internal.edwards25519.Edwards25519_point.Point;
/**
    * A Scalar is an integer modulo
    * 
    * 	l = 2^252 + 27742317777372353535851937790883648493
    * 
    * which is the prime order of the edwards25519 group.
    * 
    * This type works similarly to math/big.Int, and all arguments and
    * receivers are allowed to alias.
    * 
    * The zero value is a valid zero element.
    
    
    * @see https://pkg.go.dev/crypto/internal/edwards25519/#Scalar
**/
@:eager typedef Scalar = go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar;
@:eager typedef Point_asInterface = go._internal.crypto.internal.edwards25519.Edwards25519_point_asinterface.Point_asInterface;
@:eager typedef PointPointer = go._internal.crypto.internal.edwards25519.Edwards25519_pointpointer.PointPointer;
@:eager typedef Scalar_asInterface = go._internal.crypto.internal.edwards25519.Edwards25519_scalar_asinterface.Scalar_asInterface;
@:eager typedef ScalarPointer = go._internal.crypto.internal.edwards25519.Edwards25519_scalarpointer.ScalarPointer;
@:eager typedef PointPointer_asInterface = go._internal.crypto.internal.edwards25519.Edwards25519_pointpointer_asinterface.PointPointer_asInterface;
@:eager typedef PointPointerPointer = go._internal.crypto.internal.edwards25519.Edwards25519_pointpointerpointer.PointPointerPointer;
@:eager typedef ScalarPointer_asInterface = go._internal.crypto.internal.edwards25519.Edwards25519_scalarpointer_asinterface.ScalarPointer_asInterface;
@:eager typedef ScalarPointerPointer = go._internal.crypto.internal.edwards25519.Edwards25519_scalarpointerpointer.ScalarPointerPointer;
/**
    * Package edwards25519 implements group logic for the twisted Edwards curve
    * 
    * 	-x^2 + y^2 = 1 + -(121665/121666)*x^2*y^2
    * 
    * This is better known as the Edwards curve equivalent to Curve25519, and is
    * the curve used by the Ed25519 signature scheme.
    * 
    * Most users don't need this package, and should instead use crypto/ed25519 for
    * signatures, golang.org/x/crypto/curve25519 for Diffie-Hellman, or
    * github.com/gtank/ristretto255 for prime order group logic.
    * 
    * However, developers who do need to interact with low-level edwards25519
    * operations can use filippo.io/edwards25519, an extended version of this
    * package repackaged as an importable module.
    * 
    * (Note that filippo.io/edwards25519 and github.com/gtank/ristretto255 are not
    * maintained by the Go team and are not covered by the Go 1 Compatibility Promise.)
**/
class Edwards25519 {
    /**
        * NewIdentityPoint returns a new Point set to the identity.
        * @see https://pkg.go.dev/crypto/internal/edwards25519/#NewIdentityPoint
    **/
    static public inline function newIdentityPoint():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return go._internal.crypto.internal.edwards25519.Edwards25519_newidentitypoint.newIdentityPoint();
    /**
        * NewGeneratorPoint returns a new Point set to the canonical generator.
        * @see https://pkg.go.dev/crypto/internal/edwards25519/#NewGeneratorPoint
    **/
    static public inline function newGeneratorPoint():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return go._internal.crypto.internal.edwards25519.Edwards25519_newgeneratorpoint.newGeneratorPoint();
    /**
        * NewScalar returns a new zero Scalar.
        * @see https://pkg.go.dev/crypto/internal/edwards25519/#NewScalar
    **/
    static public inline function newScalar():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return go._internal.crypto.internal.edwards25519.Edwards25519_newscalar.newScalar();
}

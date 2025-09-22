package go.crypto.elliptic;
/**
    * A Curve represents a short-form Weierstrass curve with a=-3.
    * 
    * The behavior of Add, Double, and ScalarMult when the input is not a point on
    * the curve is undefined.
    * 
    * Note that the conventional point at infinity (0, 0) is not considered on the
    * curve, although it can be returned by Add, Double, ScalarMult, or
    * ScalarBaseMult (but not the Unmarshal or UnmarshalCompressed functions).
    * 
    * Using Curve implementations besides those returned by P224(), P256(), P384(),
    * and P521() is deprecated.
    
    
    * @see https://pkg.go.dev/crypto/elliptic/#Curve
**/
@:eager typedef Curve = go._internal.crypto.elliptic.Elliptic_curve.Curve;
/**
    * CurveParams contains the parameters of an elliptic curve and also provides
    * a generic, non-constant time implementation of Curve.
    * 
    * The generic Curve implementation is deprecated, and using custom curves
    * (those not returned by P224(), P256(), P384(), and P521()) is not guaranteed
    * to provide any security property.
    
    
    * @see https://pkg.go.dev/crypto/elliptic/#CurveParams
**/
@:eager typedef CurveParams = go._internal.crypto.elliptic.Elliptic_curveparams.CurveParams;
@:eager typedef CurveParams_asInterface = go._internal.crypto.elliptic.Elliptic_curveparams_asinterface.CurveParams_asInterface;
@:eager typedef CurveParamsPointer = go._internal.crypto.elliptic.Elliptic_curveparamspointer.CurveParamsPointer;
@:eager typedef CurveParamsPointer_asInterface = go._internal.crypto.elliptic.Elliptic_curveparamspointer_asinterface.CurveParamsPointer_asInterface;
@:eager typedef CurveParamsPointerPointer = go._internal.crypto.elliptic.Elliptic_curveparamspointerpointer.CurveParamsPointerPointer;
/**
    * Package elliptic implements the standard NIST P-224, P-256, P-384, and P-521
    * elliptic curves over prime fields.
    * 
    * Direct use of this package is deprecated, beyond the [P224], [P256], [P384],
    * and [P521] values necessary to use [crypto/ecdsa]. Most other uses
    * should migrate to the more efficient and safer [crypto/ecdh], or to
    * third-party modules for lower-level functionality.
**/
class Elliptic {
    /**
        * GenerateKey returns a public/private key pair. The private key is
        * generated using the given reader, which must return random data.
        * 
        * Deprecated: for ECDH, use the GenerateKey methods of the crypto/ecdh package;
        * for ECDSA, use the GenerateKey function of the crypto/ecdsa package.
        * @see https://pkg.go.dev/crypto/elliptic/#GenerateKey
    **/
    static public inline function generateKey(_curve:Curve, _rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _2 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _3 : go.Error; } return go._internal.crypto.elliptic.Elliptic_generatekey.generateKey(_curve, _rand);
    /**
        * Marshal converts a point on the curve into the uncompressed form specified in
        * SEC 1, Version 2.0, Section 2.3.3. If the point is not on the curve (or is
        * the conventional point at infinity), the behavior is undefined.
        * 
        * Deprecated: for ECDH, use the crypto/ecdh package. This function returns an
        * encoding equivalent to that of PublicKey.Bytes in crypto/ecdh.
        * @see https://pkg.go.dev/crypto/elliptic/#Marshal
    **/
    static public inline function marshal(_curve:Curve, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Slice<go.GoUInt8> return go._internal.crypto.elliptic.Elliptic_marshal.marshal(_curve, _x, _y);
    /**
        * MarshalCompressed converts a point on the curve into the compressed form
        * specified in SEC 1, Version 2.0, Section 2.3.3. If the point is not on the
        * curve (or is the conventional point at infinity), the behavior is undefined.
        * @see https://pkg.go.dev/crypto/elliptic/#MarshalCompressed
    **/
    static public inline function marshalCompressed(_curve:Curve, _x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Slice<go.GoUInt8> return go._internal.crypto.elliptic.Elliptic_marshalcompressed.marshalCompressed(_curve, _x, _y);
    /**
        * Unmarshal converts a point, serialized by Marshal, into an x, y pair. It is
        * an error if the point is not in uncompressed form, is not on the curve, or is
        * the point at infinity. On error, x = nil.
        * 
        * Deprecated: for ECDH, use the crypto/ecdh package. This function accepts an
        * encoding equivalent to that of the NewPublicKey methods in crypto/ecdh.
        * @see https://pkg.go.dev/crypto/elliptic/#Unmarshal
    **/
    static public inline function unmarshal(_curve:Curve, _data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return go._internal.crypto.elliptic.Elliptic_unmarshal.unmarshal(_curve, _data);
    /**
        * UnmarshalCompressed converts a point, serialized by MarshalCompressed, into
        * an x, y pair. It is an error if the point is not in compressed form, is not
        * on the curve, or is the point at infinity. On error, x = nil.
        * @see https://pkg.go.dev/crypto/elliptic/#UnmarshalCompressed
    **/
    static public inline function unmarshalCompressed(_curve:Curve, _data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return go._internal.crypto.elliptic.Elliptic_unmarshalcompressed.unmarshalCompressed(_curve, _data);
    /**
        * P224 returns a Curve which implements NIST P-224 (FIPS 186-3, section D.2.2),
        * also known as secp224r1. The CurveParams.Name of this Curve is "P-224".
        * 
        * Multiple invocations of this function will return the same value, so it can
        * be used for equality checks and switch statements.
        * 
        * The cryptographic operations are implemented using constant-time algorithms.
        * @see https://pkg.go.dev/crypto/elliptic/#P224
    **/
    static public inline function p224():go._internal.crypto.elliptic.Elliptic_curve.Curve return go._internal.crypto.elliptic.Elliptic_p224.p224();
    /**
        * P256 returns a Curve which implements NIST P-256 (FIPS 186-3, section D.2.3),
        * also known as secp256r1 or prime256v1. The CurveParams.Name of this Curve is
        * "P-256".
        * 
        * Multiple invocations of this function will return the same value, so it can
        * be used for equality checks and switch statements.
        * 
        * The cryptographic operations are implemented using constant-time algorithms.
        * @see https://pkg.go.dev/crypto/elliptic/#P256
    **/
    static public inline function p256():go._internal.crypto.elliptic.Elliptic_curve.Curve return go._internal.crypto.elliptic.Elliptic_p256.p256();
    /**
        * P384 returns a Curve which implements NIST P-384 (FIPS 186-3, section D.2.4),
        * also known as secp384r1. The CurveParams.Name of this Curve is "P-384".
        * 
        * Multiple invocations of this function will return the same value, so it can
        * be used for equality checks and switch statements.
        * 
        * The cryptographic operations are implemented using constant-time algorithms.
        * @see https://pkg.go.dev/crypto/elliptic/#P384
    **/
    static public inline function p384():go._internal.crypto.elliptic.Elliptic_curve.Curve return go._internal.crypto.elliptic.Elliptic_p384.p384();
    /**
        * P521 returns a Curve which implements NIST P-521 (FIPS 186-3, section D.2.5),
        * also known as secp521r1. The CurveParams.Name of this Curve is "P-521".
        * 
        * Multiple invocations of this function will return the same value, so it can
        * be used for equality checks and switch statements.
        * 
        * The cryptographic operations are implemented using constant-time algorithms.
        * @see https://pkg.go.dev/crypto/elliptic/#P521
    **/
    static public inline function p521():go._internal.crypto.elliptic.Elliptic_curve.Curve return go._internal.crypto.elliptic.Elliptic_p521.p521();
}

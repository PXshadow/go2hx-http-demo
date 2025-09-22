package go.crypto.ecdh;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/ecdh/#Curve
**/
@:eager typedef Curve = go._internal.crypto.ecdh.Ecdh_curve.Curve;
/**
    * PublicKey is an ECDH public key, usually a peer's ECDH share sent over the wire.
    * 
    * These keys can be parsed with [crypto/x509.ParsePKIXPublicKey] and encoded
    * with [crypto/x509.MarshalPKIXPublicKey]. For NIST curves, they then need to
    * be converted with [crypto/ecdsa.PublicKey.ECDH] after parsing.
    
    
    * @see https://pkg.go.dev/crypto/ecdh/#PublicKey
**/
@:eager typedef PublicKey = go._internal.crypto.ecdh.Ecdh_publickey.PublicKey;
/**
    * PrivateKey is an ECDH private key, usually kept secret.
    * 
    * These keys can be parsed with [crypto/x509.ParsePKCS8PrivateKey] and encoded
    * with [crypto/x509.MarshalPKCS8PrivateKey]. For NIST curves, they then need to
    * be converted with [crypto/ecdsa.PrivateKey.ECDH] after parsing.
    
    
    * @see https://pkg.go.dev/crypto/ecdh/#PrivateKey
**/
@:eager typedef PrivateKey = go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey;
@:eager typedef PublicKey_asInterface = go._internal.crypto.ecdh.Ecdh_publickey_asinterface.PublicKey_asInterface;
@:eager typedef PublicKeyPointer = go._internal.crypto.ecdh.Ecdh_publickeypointer.PublicKeyPointer;
@:eager typedef PrivateKey_asInterface = go._internal.crypto.ecdh.Ecdh_privatekey_asinterface.PrivateKey_asInterface;
@:eager typedef PrivateKeyPointer = go._internal.crypto.ecdh.Ecdh_privatekeypointer.PrivateKeyPointer;
@:eager typedef PublicKeyPointer_asInterface = go._internal.crypto.ecdh.Ecdh_publickeypointer_asinterface.PublicKeyPointer_asInterface;
@:eager typedef PublicKeyPointerPointer = go._internal.crypto.ecdh.Ecdh_publickeypointerpointer.PublicKeyPointerPointer;
@:eager typedef PrivateKeyPointer_asInterface = go._internal.crypto.ecdh.Ecdh_privatekeypointer_asinterface.PrivateKeyPointer_asInterface;
@:eager typedef PrivateKeyPointerPointer = go._internal.crypto.ecdh.Ecdh_privatekeypointerpointer.PrivateKeyPointerPointer;
/**
    * Package ecdh implements Elliptic Curve Diffie-Hellman over
    * NIST curves and Curve25519.
**/
class Ecdh {
    /**
        * P256 returns a Curve which implements NIST P-256 (FIPS 186-3, section D.2.3),
        * also known as secp256r1 or prime256v1.
        * 
        * Multiple invocations of this function will return the same value, which can
        * be used for equality checks and switch statements.
        * @see https://pkg.go.dev/crypto/ecdh/#P256
    **/
    static public inline function p256():go._internal.crypto.ecdh.Ecdh_curve.Curve return go._internal.crypto.ecdh.Ecdh_p256.p256();
    /**
        * P384 returns a Curve which implements NIST P-384 (FIPS 186-3, section D.2.4),
        * also known as secp384r1.
        * 
        * Multiple invocations of this function will return the same value, which can
        * be used for equality checks and switch statements.
        * @see https://pkg.go.dev/crypto/ecdh/#P384
    **/
    static public inline function p384():go._internal.crypto.ecdh.Ecdh_curve.Curve return go._internal.crypto.ecdh.Ecdh_p384.p384();
    /**
        * P521 returns a Curve which implements NIST P-521 (FIPS 186-3, section D.2.5),
        * also known as secp521r1.
        * 
        * Multiple invocations of this function will return the same value, which can
        * be used for equality checks and switch statements.
        * @see https://pkg.go.dev/crypto/ecdh/#P521
    **/
    static public inline function p521():go._internal.crypto.ecdh.Ecdh_curve.Curve return go._internal.crypto.ecdh.Ecdh_p521.p521();
    /**
        * X25519 returns a Curve which implements the X25519 function over Curve25519
        * (RFC 7748, Section 5).
        * 
        * Multiple invocations of this function will return the same value, so it can
        * be used for equality checks and switch statements.
        * @see https://pkg.go.dev/crypto/ecdh/#X25519
    **/
    static public inline function x25519():go._internal.crypto.ecdh.Ecdh_curve.Curve return go._internal.crypto.ecdh.Ecdh_x25519.x25519();
}

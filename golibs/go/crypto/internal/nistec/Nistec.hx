package go.crypto.internal.nistec;
/**
    * P224Point is a P224 point. The zero value is NOT valid.
    
    
    * @see https://pkg.go.dev/crypto/internal/nistec/#P224Point
**/
@:eager typedef P224Point = go._internal.crypto.internal.nistec.Nistec_p224point.P224Point;
/**
    * P256Point is a P256 point. The zero value is NOT valid.
    
    
    * @see https://pkg.go.dev/crypto/internal/nistec/#P256Point
**/
@:eager typedef P256Point = go._internal.crypto.internal.nistec.Nistec_p256point.P256Point;
/**
    * P384Point is a P384 point. The zero value is NOT valid.
    
    
    * @see https://pkg.go.dev/crypto/internal/nistec/#P384Point
**/
@:eager typedef P384Point = go._internal.crypto.internal.nistec.Nistec_p384point.P384Point;
/**
    * P521Point is a P521 point. The zero value is NOT valid.
    
    
    * @see https://pkg.go.dev/crypto/internal/nistec/#P521Point
**/
@:eager typedef P521Point = go._internal.crypto.internal.nistec.Nistec_p521point.P521Point;
@:eager typedef P224Point_asInterface = go._internal.crypto.internal.nistec.Nistec_p224point_asinterface.P224Point_asInterface;
@:eager typedef P224PointPointer = go._internal.crypto.internal.nistec.Nistec_p224pointpointer.P224PointPointer;
@:eager typedef P256Point_asInterface = go._internal.crypto.internal.nistec.Nistec_p256point_asinterface.P256Point_asInterface;
@:eager typedef P256PointPointer = go._internal.crypto.internal.nistec.Nistec_p256pointpointer.P256PointPointer;
@:eager typedef P384Point_asInterface = go._internal.crypto.internal.nistec.Nistec_p384point_asinterface.P384Point_asInterface;
@:eager typedef P384PointPointer = go._internal.crypto.internal.nistec.Nistec_p384pointpointer.P384PointPointer;
@:eager typedef P521Point_asInterface = go._internal.crypto.internal.nistec.Nistec_p521point_asinterface.P521Point_asInterface;
@:eager typedef P521PointPointer = go._internal.crypto.internal.nistec.Nistec_p521pointpointer.P521PointPointer;
@:eager typedef P224PointPointer_asInterface = go._internal.crypto.internal.nistec.Nistec_p224pointpointer_asinterface.P224PointPointer_asInterface;
@:eager typedef P224PointPointerPointer = go._internal.crypto.internal.nistec.Nistec_p224pointpointerpointer.P224PointPointerPointer;
@:eager typedef P256PointPointer_asInterface = go._internal.crypto.internal.nistec.Nistec_p256pointpointer_asinterface.P256PointPointer_asInterface;
@:eager typedef P256PointPointerPointer = go._internal.crypto.internal.nistec.Nistec_p256pointpointerpointer.P256PointPointerPointer;
@:eager typedef P384PointPointer_asInterface = go._internal.crypto.internal.nistec.Nistec_p384pointpointer_asinterface.P384PointPointer_asInterface;
@:eager typedef P384PointPointerPointer = go._internal.crypto.internal.nistec.Nistec_p384pointpointerpointer.P384PointPointerPointer;
@:eager typedef P521PointPointer_asInterface = go._internal.crypto.internal.nistec.Nistec_p521pointpointer_asinterface.P521PointPointer_asInterface;
@:eager typedef P521PointPointerPointer = go._internal.crypto.internal.nistec.Nistec_p521pointpointerpointer.P521PointPointerPointer;
/**
    * Package nistec implements the NIST P elliptic curves from FIPS 186-4.
    * 
    * This package uses fiat-crypto or specialized assembly and Go code for its
    * backend field arithmetic (not math/big) and exposes constant-time, heap
    * allocation-free, byte slice-based safe APIs. Group operations use modern and
    * safe complete addition formulas where possible. The point at infinity is
    * handled and encoded according to SEC 1, Version 2.0, and invalid curve points
    * can't be represented.
**/
class Nistec {
    /**
        * NewP224Point returns a new P224Point representing the point at infinity point.
        * @see https://pkg.go.dev/crypto/internal/nistec/#NewP224Point
    **/
    static public inline function newP224Point():go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point> return go._internal.crypto.internal.nistec.Nistec_newp224point.newP224Point();
    /**
        * NewP256Point returns a new P256Point representing the point at infinity point.
        * @see https://pkg.go.dev/crypto/internal/nistec/#NewP256Point
    **/
    static public inline function newP256Point():go.Ref<go._internal.crypto.internal.nistec.Nistec_p256point.P256Point> return go._internal.crypto.internal.nistec.Nistec_newp256point.newP256Point();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/nistec/#P256OrdInverse
    **/
    static public inline function p256OrdInverse(_k:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.nistec.Nistec_p256ordinverse.p256OrdInverse(_k);
    /**
        * NewP384Point returns a new P384Point representing the point at infinity point.
        * @see https://pkg.go.dev/crypto/internal/nistec/#NewP384Point
    **/
    static public inline function newP384Point():go.Ref<go._internal.crypto.internal.nistec.Nistec_p384point.P384Point> return go._internal.crypto.internal.nistec.Nistec_newp384point.newP384Point();
    /**
        * NewP521Point returns a new P521Point representing the point at infinity point.
        * @see https://pkg.go.dev/crypto/internal/nistec/#NewP521Point
    **/
    static public inline function newP521Point():go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point> return go._internal.crypto.internal.nistec.Nistec_newp521point.newP521Point();
}

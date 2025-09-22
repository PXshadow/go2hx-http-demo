package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
class Scalar_asInterface {
    @:keep
    public dynamic function _signedRadix16():go.GoArray<go.GoInt8> return @:_0 __self__.value._signedRadix16();
    @:keep
    public dynamic function _nonAdjacentForm(_w:go.GoUInt):go.GoArray<go.GoInt8> return @:_0 __self__.value._nonAdjacentForm(_w);
    @:keep
    public dynamic function equal(_t:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.GoInt return @:_0 __self__.value.equal(_t);
    @:keep
    public dynamic function _bytes(_out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytes(_out);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function setBytesWithClamping(_x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>; var _1 : go.Error; } return @:_0 __self__.value.setBytesWithClamping(_x);
    @:keep
    public dynamic function setCanonicalBytes(_x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>; var _1 : go.Error; } return @:_0 __self__.value.setCanonicalBytes(_x);
    @:keep
    public dynamic function _setShortBytes(_x:go.Slice<go.GoUInt8>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value._setShortBytes(_x);
    @:keep
    public dynamic function setUniformBytes(_x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>; var _1 : go.Error; } return @:_0 __self__.value.setUniformBytes(_x);
    @:keep
    public dynamic function set(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value.set(_x);
    @:keep
    public dynamic function multiply(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value.multiply(_x, _y);
    @:keep
    public dynamic function negate(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value.negate(_x);
    @:keep
    public dynamic function subtract(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value.subtract(_x, _y);
    @:keep
    public dynamic function add(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value.add(_x, _y);
    @:keep
    public dynamic function multiplyAdd(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _y:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _z:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar> return @:_0 __self__.value.multiplyAdd(_x, _y, _z);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.edwards25519.Edwards25519_scalarpointer.ScalarPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

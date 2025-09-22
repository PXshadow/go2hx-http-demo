package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
class Point_asInterface {
    @:keep
    public dynamic function varTimeDoubleScalarBaseMult(_a:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, a:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _b:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.varTimeDoubleScalarBaseMult(_a, a, _b);
    @:keep
    public dynamic function scalarMult(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.scalarMult(_x, _q);
    @:keep
    public dynamic function scalarBaseMult(_x:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_scalar.Scalar>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.scalarBaseMult(_x);
    @:keep
    public dynamic function equal(_u:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.GoInt return @:_0 __self__.value.equal(_u);
    @:keep
    public dynamic function negate(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.negate(_p);
    @:keep
    public dynamic function subtract(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.subtract(_p, _q);
    @:keep
    public dynamic function add(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.add(_p, _q);
    @:keep
    public dynamic function _fromP2(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value._fromP2(_p);
    @:keep
    public dynamic function _fromP1xP1(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value._fromP1xP1(_p);
    @:keep
    public dynamic function setBytes(_x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>; var _1 : go.Error; } return @:_0 __self__.value.setBytes(_x);
    @:keep
    public dynamic function _bytes(_buf:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytes(_buf);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function set(_u:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point> return @:_0 __self__.value.set(_u);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.edwards25519.Edwards25519_pointpointer.PointPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

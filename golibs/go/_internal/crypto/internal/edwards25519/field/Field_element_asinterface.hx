package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
class Element_asInterface {
    @:keep
    public dynamic function _carryPropagateGeneric():go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value._carryPropagateGeneric();
    @:keep
    public dynamic function _carryPropagate():go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value._carryPropagate();
    @:keep
    public dynamic function sqrtRatio(_u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>; var _1 : go.GoInt; } return @:_0 __self__.value.sqrtRatio(_u, _v);
    @:keep
    public dynamic function pow22523(_x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.pow22523(_x);
    @:keep
    public dynamic function mult32(_x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _y:go.GoUInt32):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.mult32(_x, _y);
    @:keep
    public dynamic function square(_x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.square(_x);
    @:keep
    public dynamic function multiply(_x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _y:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.multiply(_x, _y);
    @:keep
    public dynamic function absolute(_u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.absolute(_u);
    @:keep
    public dynamic function isNegative():go.GoInt return @:_0 __self__.value.isNegative();
    @:keep
    public dynamic function swap(_u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _cond:go.GoInt):Void @:_0 __self__.value.swap(_u, _cond);
    @:keep
    public dynamic function select(_a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _b:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.select(_a, _b, _cond);
    @:keep
    public dynamic function equal(_u:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.GoInt return @:_0 __self__.value.equal(_u);
    @:keep
    public dynamic function _bytes(_out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytes(_out);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function setBytes(_x:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>; var _1 : go.Error; } return @:_0 __self__.value.setBytes(_x);
    @:keep
    public dynamic function set(_a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.set(_a);
    @:keep
    public dynamic function invert(_z:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.invert(_z);
    @:keep
    public dynamic function negate(_a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.negate(_a);
    @:keep
    public dynamic function subtract(_a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _b:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.subtract(_a, _b);
    @:keep
    public dynamic function add(_a:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _b:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.add(_a, _b);
    @:keep
    public dynamic function _reduce():go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value._reduce();
    @:keep
    public dynamic function one():go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.one();
    @:keep
    public dynamic function zero():go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element> return @:_0 __self__.value.zero();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.edwards25519.field.Field_elementpointer.ElementPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

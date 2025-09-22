package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
class P224Element_asInterface {
    @:keep
    public dynamic function invert(_x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.invert(_x);
    @:keep
    public dynamic function select(_a:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _b:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.select(_a, _b, _cond);
    @:keep
    public dynamic function square(_t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.square(_t);
    @:keep
    public dynamic function mul(_t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.mul(_t1, _t2);
    @:keep
    public dynamic function sub(_t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.sub(_t1, _t2);
    @:keep
    public dynamic function add(_t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.add(_t1, _t2);
    @:keep
    public dynamic function setBytes(_v:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>; var _1 : go.Error; } return @:_0 __self__.value.setBytes(_v);
    @:keep
    public dynamic function _bytes(_out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytes(_out);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function set(_t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.set(_t);
    @:keep
    public dynamic function isZero():go.GoInt return @:_0 __self__.value.isZero();
    @:keep
    public dynamic function equal(_t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.GoInt return @:_0 __self__.value.equal(_t);
    @:keep
    public dynamic function one():go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> return @:_0 __self__.value.one();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.nistec.fiat.Fiat_p224elementpointer.P224ElementPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

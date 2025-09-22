package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
class P224Point_asInterface {
    @:keep
    public dynamic function scalarBaseMult(_scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>; var _1 : go.Error; } return @:_0 __self__.value.scalarBaseMult(_scalar);
    @:keep
    public dynamic function _generatorTable():go.Ref<go.GoArray<go._internal.crypto.internal.nistec.Nistec_t_p224table.T_p224Table>> return @:_0 __self__.value._generatorTable();
    @:keep
    public dynamic function scalarMult(_q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>, _scalar:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>; var _1 : go.Error; } return @:_0 __self__.value.scalarMult(_q, _scalar);
    @:keep
    public dynamic function select(_p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point> return @:_0 __self__.value.select(_p1, _p2, _cond);
    @:keep
    public dynamic function double(_p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point> return @:_0 __self__.value.double(_p);
    @:keep
    public dynamic function add(_p1:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>, _p2:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point> return @:_0 __self__.value.add(_p1, _p2);
    @:keep
    public dynamic function _bytesCompressed(_out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytesCompressed(_out);
    @:keep
    public dynamic function bytesCompressed():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytesCompressed();
    @:keep
    public dynamic function _bytesX(_out:go.Ref<go.GoArray<go.GoUInt8>>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._bytesX(_out);
    @:keep
    public dynamic function bytesX():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.bytesX();
    @:keep
    public dynamic function _bytes(_out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytes(_out);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function setBytes(_b:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>; var _1 : go.Error; } return @:_0 __self__.value.setBytes(_b);
    @:keep
    public dynamic function set(_q:go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point>):go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point> return @:_0 __self__.value.set(_q);
    @:keep
    public dynamic function setGenerator():go.Ref<go._internal.crypto.internal.nistec.Nistec_p224point.P224Point> return @:_0 __self__.value.setGenerator();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.nistec.Nistec_p224pointpointer.P224PointPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

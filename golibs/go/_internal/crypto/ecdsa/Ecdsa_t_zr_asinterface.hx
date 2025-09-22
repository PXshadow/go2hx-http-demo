package go._internal.crypto.ecdsa;
class T_zr_asInterface {
    @:keep
    public dynamic function read(_dst:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_dst);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ecdsa.Ecdsa_t_zrpointer.T_zrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
class Header_asInterface {
    @:keep
    public dynamic function goString():go.GoString return @:_0 __self__.value.goString();
    @:keep
    public dynamic function _pack():{ var _0 : go.GoUInt16; var _1 : go.GoUInt16; } return @:_0 __self__.value._pack();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_headerpointer.HeaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
class T_indexType_asInterface {
    @:keep
    public dynamic function _sensitive():Bool return @:_0 __self__.value._sensitive();
    @:keep
    public dynamic function _indexed():Bool return @:_0 __self__.value._indexed();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_indextypepointer.T_indexTypePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

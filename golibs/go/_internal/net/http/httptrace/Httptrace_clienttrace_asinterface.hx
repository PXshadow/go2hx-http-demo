package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
class ClientTrace_asInterface {
    @:keep
    public dynamic function _hasNetHooks():Bool return @:_0 __self__.value._hasNetHooks();
    @:keep
    public dynamic function _compose(_old:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):Void @:_0 __self__.value._compose(_old);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.httptrace.Httptrace_clienttracepointer.ClientTracePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

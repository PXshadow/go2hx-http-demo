package go._internal.runtime;
class T_atomicMSpanPointer_asInterface {
    @:keep
    public dynamic function storeNoWB(_s:go.Ref<go._internal.runtime.Runtime_t_mspan.T_mspan>):Void @:_0 __self__.value.storeNoWB(_s);
    @:keep
    public dynamic function load():go.Ref<go._internal.runtime.Runtime_t_mspan.T_mspan> return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.Runtime_t_atomicmspanpointerpointer.T_atomicMSpanPointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

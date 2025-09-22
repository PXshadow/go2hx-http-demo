package go._internal.runtime;
class T_atomicSpanSetSpinePointer_asInterface {
    @:keep
    public dynamic function storeNoWB(_p:go._internal.runtime.Runtime_t_spansetspinepointer.T_spanSetSpinePointer):Void @:_0 __self__.value.storeNoWB(_p);
    @:keep
    public dynamic function load():go._internal.runtime.Runtime_t_spansetspinepointer.T_spanSetSpinePointer return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.Runtime_t_atomicspansetspinepointerpointer.T_atomicSpanSetSpinePointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

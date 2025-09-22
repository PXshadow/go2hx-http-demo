package go._internal.runtime;
class T_goroutineProfileStateHolder_asInterface {
    @:keep
    public dynamic function compareAndSwap(_old:go._internal.runtime.Runtime_t_goroutineprofilestate.T_goroutineProfileState, _new_:go._internal.runtime.Runtime_t_goroutineprofilestate.T_goroutineProfileState):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function store(_value:go._internal.runtime.Runtime_t_goroutineprofilestate.T_goroutineProfileState):Void @:_0 __self__.value.store(_value);
    @:keep
    public dynamic function load():go._internal.runtime.Runtime_t_goroutineprofilestate.T_goroutineProfileState return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.Runtime_t_goroutineprofilestateholderpointer.T_goroutineProfileStateHolderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

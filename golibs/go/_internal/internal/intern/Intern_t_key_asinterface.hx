package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
class T_key_asInterface {
    @:keep
    public dynamic function value():go.Ref<go._internal.internal.intern.Intern_value.Value> return @:_0 __self__.value.value();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.intern.Intern_t_keypointer.T_keyPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

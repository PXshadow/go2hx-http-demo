package go._internal.reflect;
class T_nonEmptyInterfacePointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.reflect.Reflect_t_nonemptyinterfacepointerpointer.T_nonEmptyInterfacePointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

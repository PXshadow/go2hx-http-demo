package go._internal.os;
class T_syscallErrorType_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_t_syscallerrortypepointer.T_syscallErrorTypePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

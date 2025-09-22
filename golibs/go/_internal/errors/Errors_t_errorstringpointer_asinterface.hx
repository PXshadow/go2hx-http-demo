package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
class T_errorStringPointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.errors.Errors_t_errorstringpointerpointer.T_errorStringPointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

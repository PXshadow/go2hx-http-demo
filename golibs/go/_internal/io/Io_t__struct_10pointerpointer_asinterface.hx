package go._internal.io;
import go._internal.errors.Errors;
class T__struct_10PointerPointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.io.Io_t__struct_10pointerpointerpointer.T__struct_10PointerPointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

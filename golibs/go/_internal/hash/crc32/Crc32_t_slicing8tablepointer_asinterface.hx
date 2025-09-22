package go._internal.hash.crc32;
import go._internal.errors.Errors;
class T_slicing8TablePointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.hash.crc32.Crc32_t_slicing8tablepointerpointer.T_slicing8TablePointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

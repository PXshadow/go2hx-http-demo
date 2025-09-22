package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
class NumError_asInterface {
    @:keep
    public dynamic function unwrap():go.Error return @:_0 __self__.value.unwrap();
    @:keep
    public dynamic function error():go.GoString return @:_0 __self__.value.error();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.strconv.Strconv_numerrorpointer.NumErrorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
class Zipf_asInterface {
    @:keep
    public dynamic function uint64():go.GoUInt64 return @:_0 __self__.value.uint64();
    @:keep
    public dynamic function _hinv(_x:go.GoFloat64):go.GoFloat64 return @:_0 __self__.value._hinv(_x);
    @:keep
    public dynamic function _h(_x:go.GoFloat64):go.GoFloat64 return @:_0 __self__.value._h(_x);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.rand.Rand_zipfpointer.ZipfPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

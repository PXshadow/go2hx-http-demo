package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
class T_fastSource_asInterface {
    @:keep
    public dynamic function _read(_p:go.Slice<go.GoUInt8>, _readVal:go.Pointer<go.GoInt64>, _readPos:go.Pointer<go.GoInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._read(_p, _readVal, _readPos);
    @:keep
    public dynamic function uint64():go.GoUInt64 return @:_0 __self__.value.uint64();
    @:keep
    public dynamic function seed(_0:go.GoInt64):Void @:_0 __self__.value.seed(_0);
    @:keep
    public dynamic function int63():go.GoInt64 return @:_0 __self__.value.int63();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.rand.Rand_t_fastsourcepointer.T_fastSourcePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

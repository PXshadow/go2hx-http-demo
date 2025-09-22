package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
class Rand_asInterface {
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function shuffle(_n:go.GoInt, _swap:(go.GoInt, go.GoInt) -> Void):Void @:_0 __self__.value.shuffle(_n, _swap);
    @:keep
    public dynamic function perm(_n:go.GoInt):go.Slice<go.GoInt> return @:_0 __self__.value.perm(_n);
    @:keep
    public dynamic function float32():go.GoFloat32 return @:_0 __self__.value.float32();
    @:keep
    public dynamic function float64():go.GoFloat64 return @:_0 __self__.value.float64();
    @:keep
    public dynamic function intn(_n:go.GoInt):go.GoInt return @:_0 __self__.value.intn(_n);
    @:keep
    public dynamic function _int31n(_n:go.GoInt32):go.GoInt32 return @:_0 __self__.value._int31n(_n);
    @:keep
    public dynamic function int31n(_n:go.GoInt32):go.GoInt32 return @:_0 __self__.value.int31n(_n);
    @:keep
    public dynamic function int63n(_n:go.GoInt64):go.GoInt64 return @:_0 __self__.value.int63n(_n);
    @:keep
    public dynamic function int_():go.GoInt return @:_0 __self__.value.int_();
    @:keep
    public dynamic function int31():go.GoInt32 return @:_0 __self__.value.int31();
    @:keep
    public dynamic function uint64():go.GoUInt64 return @:_0 __self__.value.uint64();
    @:keep
    public dynamic function uint32():go.GoUInt32 return @:_0 __self__.value.uint32();
    @:keep
    public dynamic function int63():go.GoInt64 return @:_0 __self__.value.int63();
    @:keep
    public dynamic function seed(_seed:go.GoInt64):Void @:_0 __self__.value.seed(_seed);
    @:keep
    public dynamic function normFloat64():go.GoFloat64 return @:_0 __self__.value.normFloat64();
    @:keep
    public dynamic function expFloat64():go.GoFloat64 return @:_0 __self__.value.expFloat64();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.rand.Rand_randpointer.RandPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
class T_lockedSourcePointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.rand.Rand_t_lockedsourcepointerpointer.T_lockedSourcePointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

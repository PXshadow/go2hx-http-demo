package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
class SortedMapPointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.fmtsort.Fmtsort_sortedmappointerpointer.SortedMapPointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

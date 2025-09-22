package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
class SortedMap_asInterface {
    @:keep
    public dynamic function swap(_i:go.GoInt, _j:go.GoInt):Void @:_0 __self__.value.swap(_i, _j);
    @:keep
    public dynamic function less(_i:go.GoInt, _j:go.GoInt):Bool return @:_0 __self__.value.less(_i, _j);
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.fmtsort.Fmtsort_sortedmappointer.SortedMapPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

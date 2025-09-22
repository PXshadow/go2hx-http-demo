package go._internal.sort;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.math.bits.Bits;
class T_reverse_asInterface {
    @:keep
    public dynamic function less(_i:go.GoInt, _j:go.GoInt):Bool return @:_0 __self__.value.less(_i, _j);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function swap(_0:go.GoInt, _1:go.GoInt):Void @:_0 __self__.value.swap(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sort.Sort_t_reversepointer.T_reversePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

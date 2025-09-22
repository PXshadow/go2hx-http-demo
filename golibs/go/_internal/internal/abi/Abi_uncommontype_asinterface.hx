package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
class UncommonType_asInterface {
    @:keep
    public dynamic function exportedMethods():go.Slice<go._internal.internal.abi.Abi_method.Method> return @:_0 __self__.value.exportedMethods();
    @:keep
    public dynamic function methods():go.Slice<go._internal.internal.abi.Abi_method.Method> return @:_0 __self__.value.methods();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.abi.Abi_uncommontypepointer.UncommonTypePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
class RegArgs_asInterface {
    @:keep
    public dynamic function intRegArgAddr(_reg:go.GoInt, _argSize:go.GoUIntptr):go._internal.unsafe.Unsafe.UnsafePointer return @:_0 __self__.value.intRegArgAddr(_reg, _argSize);
    @:keep
    public dynamic function dump():Void @:_0 __self__.value.dump();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.abi.Abi_regargspointer.RegArgsPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

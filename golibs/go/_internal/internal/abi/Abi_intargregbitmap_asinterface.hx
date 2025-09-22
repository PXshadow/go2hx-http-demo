package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
class IntArgRegBitmap_asInterface {
    @:keep
    public dynamic function get(_i:go.GoInt):Bool return @:_0 __self__.value.get(_i);
    @:keep
    public dynamic function set(_i:go.GoInt):Void @:_0 __self__.value.set(_i);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.abi.Abi_intargregbitmappointer.IntArgRegBitmapPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

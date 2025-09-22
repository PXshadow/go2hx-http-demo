package go._internal.runtime.internal.atomic_;
class Pointer__asInterface<T_> {
    public var compareAndSwap__tp__0 : (_old:go.Pointer<T_>, _new_:go.Pointer<T_>) -> Bool;
    public var compareAndSwapNoWB__tp__0 : (_old:go.Pointer<T_>, _new_:go.Pointer<T_>) -> Bool;
    public var store__tp__0 : (_value:go.Pointer<T_>) -> Void;
    public var storeNoWB__tp__0 : (_value:go.Pointer<T_>) -> Void;
    public var load__tp__0 : () -> go.Pointer<T_>;
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.internal.atomic_.Atomic__pointer_pointer.Pointer_Pointer<T_>;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

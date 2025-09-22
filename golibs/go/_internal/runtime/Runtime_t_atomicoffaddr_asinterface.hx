package go._internal.runtime;
class T_atomicOffAddr_asInterface {
    @:keep
    public dynamic function load():{ var _0 : go.GoUIntptr; var _1 : Bool; } return @:_0 __self__.value.load();
    @:keep
    public dynamic function storeMarked(_addr:go.GoUIntptr):Void @:_0 __self__.value.storeMarked(_addr);
    @:keep
    public dynamic function storeUnmark(_markedAddr:go.GoUIntptr, _newAddr:go.GoUIntptr):Void @:_0 __self__.value.storeUnmark(_markedAddr, _newAddr);
    @:keep
    public dynamic function storeMin(_addr:go.GoUIntptr):Void @:_0 __self__.value.storeMin(_addr);
    @:keep
    public dynamic function clear():Void @:_0 __self__.value.clear();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.Runtime_t_atomicoffaddrpointer.T_atomicOffAddrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

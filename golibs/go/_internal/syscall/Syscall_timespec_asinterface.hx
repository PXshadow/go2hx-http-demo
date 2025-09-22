package go._internal.syscall;
class Timespec_asInterface {
    @:keep
    public dynamic function nano():go.GoInt64 return @:_0 __self__.value.nano();
    @:keep
    public dynamic function unix():{ var _0 : go.GoInt64; var _1 : go.GoInt64; } return @:_0 __self__.value.unix();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.syscall.Syscall_timespecpointer.TimespecPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

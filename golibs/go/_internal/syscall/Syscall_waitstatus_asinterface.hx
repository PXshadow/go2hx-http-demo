package go._internal.syscall;
class WaitStatus_asInterface {
    @:keep
    public dynamic function trapCause():go.GoInt return @:_0 __self__.value.trapCause();
    @:keep
    public dynamic function stopSignal():go._internal.syscall.Syscall_signal.Signal return @:_0 __self__.value.stopSignal();
    @:keep
    public dynamic function continued():Bool return @:_0 __self__.value.continued();
    @:keep
    public dynamic function stopped():Bool return @:_0 __self__.value.stopped();
    @:keep
    public dynamic function coreDump():Bool return @:_0 __self__.value.coreDump();
    @:keep
    public dynamic function signal():go._internal.syscall.Syscall_signal.Signal return @:_0 __self__.value.signal();
    @:keep
    public dynamic function signaled():Bool return @:_0 __self__.value.signaled();
    @:keep
    public dynamic function exitStatus():go.GoInt return @:_0 __self__.value.exitStatus();
    @:keep
    public dynamic function exited():Bool return @:_0 __self__.value.exited();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.syscall.Syscall_waitstatuspointer.WaitStatusPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

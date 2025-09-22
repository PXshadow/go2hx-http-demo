package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
class Timer_asInterface {
    @:keep
    public dynamic function reset(_d:go._internal.time.Time_duration.Duration):Bool return @:_0 __self__.value.reset(_d);
    @:keep
    public dynamic function stop():Bool return @:_0 __self__.value.stop();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.time.Time_timerpointer.TimerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

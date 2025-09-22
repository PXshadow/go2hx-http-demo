package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
class Duration_asInterface {
    @:keep
    public dynamic function abs():go._internal.time.Time_duration.Duration return @:_0 __self__.value.abs();
    @:keep
    public dynamic function round(_m:go._internal.time.Time_duration.Duration):go._internal.time.Time_duration.Duration return @:_0 __self__.value.round(_m);
    @:keep
    public dynamic function truncate(_m:go._internal.time.Time_duration.Duration):go._internal.time.Time_duration.Duration return @:_0 __self__.value.truncate(_m);
    @:keep
    public dynamic function hours():go.GoFloat64 return @:_0 __self__.value.hours();
    @:keep
    public dynamic function minutes():go.GoFloat64 return @:_0 __self__.value.minutes();
    @:keep
    public dynamic function seconds():go.GoFloat64 return @:_0 __self__.value.seconds();
    @:keep
    public dynamic function milliseconds():go.GoInt64 return @:_0 __self__.value.milliseconds();
    @:keep
    public dynamic function microseconds():go.GoInt64 return @:_0 __self__.value.microseconds();
    @:keep
    public dynamic function nanoseconds():go.GoInt64 return @:_0 __self__.value.nanoseconds();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.time.Time_durationpointer.DurationPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

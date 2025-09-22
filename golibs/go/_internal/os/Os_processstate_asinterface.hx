package go._internal.os;
class ProcessState_asInterface {
    @:keep
    public dynamic function _systemTime():go._internal.time.Time_duration.Duration return @:_0 __self__.value._systemTime();
    @:keep
    public dynamic function _userTime():go._internal.time.Time_duration.Duration return @:_0 __self__.value._userTime();
    @:keep
    public dynamic function exitCode():go.GoInt return @:_0 __self__.value.exitCode();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _sysUsage():go.AnyInterface return @:_0 __self__.value._sysUsage();
    @:keep
    public dynamic function _sys():go.AnyInterface return @:_0 __self__.value._sys();
    @:keep
    public dynamic function _success():Bool return @:_0 __self__.value._success();
    @:keep
    public dynamic function _exited():Bool return @:_0 __self__.value._exited();
    @:keep
    public dynamic function pid():go.GoInt return @:_0 __self__.value.pid();
    @:keep
    public dynamic function sysUsage():go.AnyInterface return @:_0 __self__.value.sysUsage();
    @:keep
    public dynamic function sys():go.AnyInterface return @:_0 __self__.value.sys();
    @:keep
    public dynamic function success():Bool return @:_0 __self__.value.success();
    @:keep
    public dynamic function exited():Bool return @:_0 __self__.value.exited();
    @:keep
    public dynamic function systemTime():go._internal.time.Time_duration.Duration return @:_0 __self__.value.systemTime();
    @:keep
    public dynamic function userTime():go._internal.time.Time_duration.Duration return @:_0 __self__.value.userTime();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_processstatepointer.ProcessStatePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

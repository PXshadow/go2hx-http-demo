package go._internal.os;
@:structInit @:using(go._internal.os.Os_processstate_static_extension.ProcessState_static_extension) @:using(go._internal.os.Os_processstate_static_extension.ProcessState_static_extension) class ProcessState {
    public var _pid : go.GoInt = 0;
    public var _status : go._internal.syscall.Syscall_waitstatus.WaitStatus = ((0 : go.GoUInt32) : go._internal.syscall.Syscall_waitstatus.WaitStatus);
    public var _rusage : go.Ref<go._internal.syscall.Syscall_rusage.Rusage> = (null : go.Ref<go._internal.syscall.Syscall_rusage.Rusage>);
    public function new(?_pid:go.GoInt, ?_status:go._internal.syscall.Syscall_waitstatus.WaitStatus, ?_rusage:go.Ref<go._internal.syscall.Syscall_rusage.Rusage>) {
        if (_pid != null) this._pid = _pid;
        if (_status != null) this._status = _status;
        if (_rusage != null) this._rusage = _rusage;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_pid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_status", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_waitstatusdotwaitstatus.__type__godot_internaldotsyscalldotSyscall_waitstatusdotWaitStatus }, optional : false }, { name : "_rusage", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_rusagedotrusage.__type__godot_internaldotsyscalldotSyscall_rusagedotRusage }) }, optional : false }])));
    public function __copy__() {
        return new ProcessState(_pid, _status, _rusage);
    }
}

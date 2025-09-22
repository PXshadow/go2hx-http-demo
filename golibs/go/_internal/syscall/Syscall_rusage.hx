package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_rusage_static_extension.Rusage_static_extension) @:using(go._internal.syscall.Syscall_rusage_static_extension.Rusage_static_extension) class Rusage {
    public var utime : go._internal.syscall.Syscall_timeval.Timeval = ({} : go._internal.syscall.Syscall_timeval.Timeval);
    public var stime : go._internal.syscall.Syscall_timeval.Timeval = ({} : go._internal.syscall.Syscall_timeval.Timeval);
    public function new(?utime:go._internal.syscall.Syscall_timeval.Timeval, ?stime:go._internal.syscall.Syscall_timeval.Timeval) {
        if (utime != null) this.utime = utime;
        if (stime != null) this.stime = stime;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "utime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_timevaldottimeval.__type__godot_internaldotsyscalldotSyscall_timevaldotTimeval }, optional : false }, { name : "stime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_timevaldottimeval.__type__godot_internaldotsyscalldotSyscall_timevaldotTimeval }, optional : false }])));
    public function __copy__() {
        return new Rusage(utime, stime);
    }
}

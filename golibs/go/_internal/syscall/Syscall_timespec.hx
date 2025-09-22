package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_timespec_static_extension.Timespec_static_extension) @:using(go._internal.syscall.Syscall_timespec_static_extension.Timespec_static_extension) class Timespec {
    public var sec : go.GoInt64 = 0;
    public var nsec : go.GoInt64 = 0;
    public function new(?sec:go.GoInt64, ?nsec:go.GoInt64) {
        if (sec != null) this.sec = sec;
        if (nsec != null) this.nsec = nsec;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "sec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "nsec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new Timespec(sec, nsec);
    }
}

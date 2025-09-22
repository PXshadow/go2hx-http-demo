package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_timeval_static_extension.Timeval_static_extension) @:using(go._internal.syscall.Syscall_timeval_static_extension.Timeval_static_extension) class Timeval {
    public var sec : go.GoInt64 = 0;
    public var usec : go.GoInt64 = 0;
    public function new(?sec:go.GoInt64, ?usec:go.GoInt64) {
        if (sec != null) this.sec = sec;
        if (usec != null) this.usec = usec;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "sec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "usec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new Timeval(sec, usec);
    }
}

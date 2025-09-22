package go._internal.os;
@:structInit @:using(go._internal.os.Os_syscallerror_static_extension.SyscallError_static_extension) @:using(go._internal.os.Os_syscallerror_static_extension.SyscallError_static_extension) class SyscallError {
    public var syscall : go.GoString = "";
    public var err : go.Error = (null : go.Error);
    public function new(?syscall:go.GoString, ?err:go.Error) {
        if (syscall != null) this.syscall = syscall;
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "syscall", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new SyscallError(syscall, err);
    }
}

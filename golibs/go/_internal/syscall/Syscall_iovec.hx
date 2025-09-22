package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_iovec_static_extension.Iovec_static_extension) @:using(go._internal.syscall.Syscall_iovec_static_extension.Iovec_static_extension) class Iovec {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new Iovec();
    }
}

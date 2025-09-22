package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_sockaddrunix_static_extension.SockaddrUnix_static_extension) @:using(go._internal.syscall.Syscall_sockaddrunix_static_extension.SockaddrUnix_static_extension) class SockaddrUnix {
    public var name : go.GoString = "";
    public function new(?name:go.GoString) {
        if (name != null) this.name = name;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new SockaddrUnix(name);
    }
}

package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_sockaddrinet4_static_extension.SockaddrInet4_static_extension) @:using(go._internal.syscall.Syscall_sockaddrinet4_static_extension.SockaddrInet4_static_extension) class SockaddrInet4 {
    public var port : go.GoInt = 0;
    public var addr : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
    public function new(?port:go.GoInt, ?addr:go.GoArray<go.GoUInt8>) {
        if (port != null) this.port = port;
        if (addr != null) this.addr = addr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "port", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "addr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 4) }, optional : false }])));
    public function __copy__() {
        return new SockaddrInet4(port, addr);
    }
}

package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_sockaddrinet6_static_extension.SockaddrInet6_static_extension) @:using(go._internal.syscall.Syscall_sockaddrinet6_static_extension.SockaddrInet6_static_extension) class SockaddrInet6 {
    public var port : go.GoInt = 0;
    public var zoneId : go.GoUInt32 = 0;
    public var addr : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
    public function new(?port:go.GoInt, ?zoneId:go.GoUInt32, ?addr:go.GoArray<go.GoUInt8>) {
        if (port != null) this.port = port;
        if (zoneId != null) this.zoneId = zoneId;
        if (addr != null) this.addr = addr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "port", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "zoneId", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "addr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) }, optional : false }])));
    public function __copy__() {
        return new SockaddrInet6(port, zoneId, addr);
    }
}

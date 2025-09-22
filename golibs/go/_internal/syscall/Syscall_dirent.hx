package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_dirent_static_extension.Dirent_static_extension) @:using(go._internal.syscall.Syscall_dirent_static_extension.Dirent_static_extension) class Dirent {
    public var reclen : go.GoUInt16 = 0;
    public var name : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(256, 256).__setNumber32__();
    public function new(?reclen:go.GoUInt16, ?name:go.GoArray<go.GoUInt8>) {
        if (reclen != null) this.reclen = reclen;
        if (name != null) this.name = name;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "reclen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 256) }, optional : false }])));
    public function __copy__() {
        return new Dirent(reclen, name);
    }
}

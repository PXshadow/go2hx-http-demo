package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_name_static_extension.Name_static_extension) @:using(go._internal.internal.abi.Abi_name_static_extension.Name_static_extension) class Name {
    public var bytes : go.Pointer<go.GoUInt8> = (null : go.Pointer<go.GoUInt8>);
    public function new(?bytes:go.Pointer<go.GoUInt8>) {
        if (bytes != null) this.bytes = bytes;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Name(bytes);
    }
}

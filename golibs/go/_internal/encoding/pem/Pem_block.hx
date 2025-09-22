package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.encoding.pem.Pem_block_static_extension.Block_static_extension) @:using(go._internal.encoding.pem.Pem_block_static_extension.Block_static_extension) class Block {
    public var type : go.GoString = "";
    public var headers : go.GoMap<go.GoString, go.GoString> = (null : go.GoMap<go.GoString, go.GoString>);
    public var bytes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?type:go.GoString, ?headers:go.GoMap<go.GoString, go.GoString>, ?bytes:go.Slice<go.GoUInt8>) {
        if (type != null) this.type = type;
        if (headers != null) this.headers = headers;
        if (bytes != null) this.bytes = bytes;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "type", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "headers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Block(type, headers, bytes);
    }
}

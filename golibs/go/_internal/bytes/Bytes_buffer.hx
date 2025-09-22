package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
@:structInit @:using(go._internal.bytes.Bytes_buffer_static_extension.Buffer_static_extension) @:using(go._internal.bytes.Bytes_buffer_static_extension.Buffer_static_extension) class Buffer {
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _off : go.GoInt = 0;
    public var _lastRead : go._internal.bytes.Bytes_t_readop.T_readOp = ((0 : go.GoInt8) : go._internal.bytes.Bytes_t_readop.T_readOp);
    public function new(?_buf:go.Slice<go.GoUInt8>, ?_off:go.GoInt, ?_lastRead:go._internal.bytes.Bytes_t_readop.T_readOp) {
        if (_buf != null) this._buf = _buf;
        if (_off != null) this._off = _off;
        if (_lastRead != null) this._lastRead = _lastRead;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_off", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_lastRead", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_t_readopdott_readop.__type__godot_internaldotbytesdotBytes_t_readopdotT_readOp }, optional : false }])));
    public function __copy__() {
        return new Buffer(_buf, _off, _lastRead);
    }
}

package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.net.http.internal.Internal_t_chunkedreader_static_extension.T_chunkedReader_static_extension) @:using(go._internal.net.http.internal.Internal_t_chunkedreader_static_extension.T_chunkedReader_static_extension) class T_chunkedReader {
    public var _r : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _n : go.GoUInt64 = 0;
    public var _err : go.Error = (null : go.Error);
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(2, 2).__setNumber32__();
    public var _checkEnd : Bool = false;
    public function new(?_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_n:go.GoUInt64, ?_err:go.Error, ?_buf:go.GoArray<go.GoUInt8>, ?_checkEnd:Bool) {
        if (_r != null) this._r = _r;
        if (_n != null) this._n = _n;
        if (_err != null) this._err = _err;
        if (_buf != null) this._buf = _buf;
        if (_checkEnd != null) this._checkEnd = _checkEnd;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "_n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 2) }, optional : false }, { name : "_checkEnd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_chunkedReader(_r, _n, _err, _buf, _checkEnd);
    }
}

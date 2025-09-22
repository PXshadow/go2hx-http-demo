package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.encoding.base64.Base64_t_decoder_static_extension.T_decoder_static_extension) @:using(go._internal.encoding.base64.Base64_t_decoder_static_extension.T_decoder_static_extension) class T_decoder {
    public var _err : go.Error = (null : go.Error);
    public var _readErr : go.Error = (null : go.Error);
    public var _enc : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> = (null : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>);
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1024, 1024).__setNumber32__();
    public var _nbuf : go.GoInt = 0;
    public var _out : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _outbuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(768, 768).__setNumber32__();
    public function new(?_err:go.Error, ?_readErr:go.Error, ?_enc:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>, ?_r:go._internal.io.Io_reader.Reader, ?_buf:go.GoArray<go.GoUInt8>, ?_nbuf:go.GoInt, ?_out:go.Slice<go.GoUInt8>, ?_outbuf:go.GoArray<go.GoUInt8>) {
        if (_err != null) this._err = _err;
        if (_readErr != null) this._readErr = _readErr;
        if (_enc != null) this._enc = _enc;
        if (_r != null) this._r = _r;
        if (_buf != null) this._buf = _buf;
        if (_nbuf != null) this._nbuf = _nbuf;
        if (_out != null) this._out = _out;
        if (_outbuf != null) this._outbuf = _outbuf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_readErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_enc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbase64dotbase64_encodingdotencoding.__type__godot_internaldotencodingdotbase64dotBase64_encodingdotEncoding }) }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 1024) }, optional : false }, { name : "_nbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_out", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_outbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 768) }, optional : false }])));
    public function __copy__() {
        return new T_decoder(_err, _readErr, _enc, _r, _buf, _nbuf, _out, _outbuf);
    }
}

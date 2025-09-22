package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.encoding.base64.Base64_t_encoder_static_extension.T_encoder_static_extension) @:using(go._internal.encoding.base64.Base64_t_encoder_static_extension.T_encoder_static_extension) class T_encoder {
    public var _err : go.Error = (null : go.Error);
    public var _enc : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> = (null : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>);
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(3, 3).__setNumber32__();
    public var _nbuf : go.GoInt = 0;
    public var _out : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1024, 1024).__setNumber32__();
    public function new(?_err:go.Error, ?_enc:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>, ?_w:go._internal.io.Io_writer.Writer, ?_buf:go.GoArray<go.GoUInt8>, ?_nbuf:go.GoInt, ?_out:go.GoArray<go.GoUInt8>) {
        if (_err != null) this._err = _err;
        if (_enc != null) this._enc = _enc;
        if (_w != null) this._w = _w;
        if (_buf != null) this._buf = _buf;
        if (_nbuf != null) this._nbuf = _nbuf;
        if (_out != null) this._out = _out;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_enc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbase64dotbase64_encodingdotencoding.__type__godot_internaldotencodingdotbase64dotBase64_encodingdotEncoding }) }, optional : false }, { name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 3) }, optional : false }, { name : "_nbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_out", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 1024) }, optional : false }])));
    public function __copy__() {
        return new T_encoder(_err, _enc, _w, _buf, _nbuf, _out);
    }
}

package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.encoding.hex.Hex_t_decoder_static_extension.T_decoder_static_extension) @:using(go._internal.encoding.hex.Hex_t_decoder_static_extension.T_decoder_static_extension) class T_decoder {
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _err : go.Error = (null : go.Error);
    public var _in : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _arr : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1024, 1024).__setNumber32__();
    public function new(?_r:go._internal.io.Io_reader.Reader, ?_err:go.Error, ?_in:go.Slice<go.GoUInt8>, ?_arr:go.GoArray<go.GoUInt8>) {
        if (_r != null) this._r = _r;
        if (_err != null) this._err = _err;
        if (_in != null) this._in = _in;
        if (_arr != null) this._arr = _arr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_in", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_arr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 1024) }, optional : false }])));
    public function __copy__() {
        return new T_decoder(_r, _err, _in, _arr);
    }
}

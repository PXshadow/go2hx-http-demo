package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.encoding.hex.Hex_t_encoder_static_extension.T_encoder_static_extension) @:using(go._internal.encoding.hex.Hex_t_encoder_static_extension.T_encoder_static_extension) class T_encoder {
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _err : go.Error = (null : go.Error);
    public var _out : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1024, 1024).__setNumber32__();
    public function new(?_w:go._internal.io.Io_writer.Writer, ?_err:go.Error, ?_out:go.GoArray<go.GoUInt8>) {
        if (_w != null) this._w = _w;
        if (_err != null) this._err = _err;
        if (_out != null) this._out = _out;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_out", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 1024) }, optional : false }])));
    public function __copy__() {
        return new T_encoder(_w, _err, _out);
    }
}

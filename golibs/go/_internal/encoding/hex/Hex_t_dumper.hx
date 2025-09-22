package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.encoding.hex.Hex_t_dumper_static_extension.T_dumper_static_extension) @:using(go._internal.encoding.hex.Hex_t_dumper_static_extension.T_dumper_static_extension) class T_dumper {
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _rightChars : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(18, 18).__setNumber32__();
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(14, 14).__setNumber32__();
    public var _used : go.GoInt = 0;
    public var _n : go.GoUInt = 0;
    public var _closed : Bool = false;
    public function new(?_w:go._internal.io.Io_writer.Writer, ?_rightChars:go.GoArray<go.GoUInt8>, ?_buf:go.GoArray<go.GoUInt8>, ?_used:go.GoInt, ?_n:go.GoUInt, ?_closed:Bool) {
        if (_w != null) this._w = _w;
        if (_rightChars != null) this._rightChars = _rightChars;
        if (_buf != null) this._buf = _buf;
        if (_used != null) this._used = _used;
        if (_n != null) this._n = _n;
        if (_closed != null) this._closed = _closed;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "_rightChars", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 18) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 14) }, optional : false }, { name : "_used", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_dumper(_w, _rightChars, _buf, _used, _n, _closed);
    }
}

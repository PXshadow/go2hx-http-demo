package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.encoding.pem.Pem_t_linebreaker_static_extension.T_lineBreaker_static_extension) @:using(go._internal.encoding.pem.Pem_t_linebreaker_static_extension.T_lineBreaker_static_extension) class T_lineBreaker {
    public var _line : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
    public var _used : go.GoInt = 0;
    public var _out : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public function new(?_line:go.GoArray<go.GoUInt8>, ?_used:go.GoInt, ?_out:go._internal.io.Io_writer.Writer) {
        if (_line != null) this._line = _line;
        if (_used != null) this._used = _used;
        if (_out != null) this._out = _out;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_line", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 64) }, optional : false }, { name : "_used", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_out", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }])));
    public function __copy__() {
        return new T_lineBreaker(_line, _used, _out);
    }
}

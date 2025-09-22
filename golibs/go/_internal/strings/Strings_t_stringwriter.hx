package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_stringwriter_static_extension.T_stringWriter_static_extension) @:using(go._internal.strings.Strings_t_stringwriter_static_extension.T_stringWriter_static_extension) class T_stringWriter {
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public function new(?_w:go._internal.io.Io_writer.Writer) {
        if (_w != null) this._w = _w;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }])));
    public function __copy__() {
        return new T_stringWriter(_w);
    }
}

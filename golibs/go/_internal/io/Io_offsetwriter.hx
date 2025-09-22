package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_offsetwriter_static_extension.OffsetWriter_static_extension) @:using(go._internal.io.Io_offsetwriter_static_extension.OffsetWriter_static_extension) class OffsetWriter {
    public var _w : go._internal.io.Io_writerat.WriterAt = (null : go._internal.io.Io_writerat.WriterAt);
    public var _base : go.GoInt64 = 0;
    public var _off : go.GoInt64 = 0;
    public function new(?_w:go._internal.io.Io_writerat.WriterAt, ?_base:go.GoInt64, ?_off:go.GoInt64) {
        if (_w != null) this._w = _w;
        if (_base != null) this._base = _base;
        if (_off != null) this._off = _off;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writeratdotwriterat.__type__godot_internaldotiodotIo_writeratdotWriterAt }, optional : false }, { name : "_base", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_off", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new OffsetWriter(_w, _base, _off);
    }
}

package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_sectionreader_static_extension.SectionReader_static_extension) @:using(go._internal.io.Io_sectionreader_static_extension.SectionReader_static_extension) class SectionReader {
    public var _r : go._internal.io.Io_readerat.ReaderAt = (null : go._internal.io.Io_readerat.ReaderAt);
    public var _base : go.GoInt64 = 0;
    public var _off : go.GoInt64 = 0;
    public var _limit : go.GoInt64 = 0;
    public function new(?_r:go._internal.io.Io_readerat.ReaderAt, ?_base:go.GoInt64, ?_off:go.GoInt64, ?_limit:go.GoInt64) {
        if (_r != null) this._r = _r;
        if (_base != null) this._base = _base;
        if (_off != null) this._off = _off;
        if (_limit != null) this._limit = _limit;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readeratdotreaderat.__type__godot_internaldotiodotIo_readeratdotReaderAt }, optional : false }, { name : "_base", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_off", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_limit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new SectionReader(_r, _base, _off, _limit);
    }
}

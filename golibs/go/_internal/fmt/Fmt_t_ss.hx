package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:structInit @:using(go._internal.fmt.Fmt_t_ss_static_extension.T_ss_static_extension) @:using(go._internal.fmt.Fmt_t_ss_static_extension.T_ss_static_extension) class T_ss {
    public var _rs : go._internal.io.Io_runescanner.RuneScanner = (null : go._internal.io.Io_runescanner.RuneScanner);
    public var _buf : go._internal.fmt.Fmt_t_buffer.T_buffer = (new go._internal.fmt.Fmt_t_buffer.T_buffer(0, 0) : go._internal.fmt.Fmt_t_buffer.T_buffer);
    public var _count : go.GoInt = 0;
    public var _atEOF : Bool = false;
    @:embedded
    public var _ssave : go._internal.fmt.Fmt_t_ssave.T_ssave = ({} : go._internal.fmt.Fmt_t_ssave.T_ssave);
    public function new(?_rs:go._internal.io.Io_runescanner.RuneScanner, ?_buf:go._internal.fmt.Fmt_t_buffer.T_buffer, ?_count:go.GoInt, ?_atEOF:Bool, ?_ssave:go._internal.fmt.Fmt_t_ssave.T_ssave) {
        if (_rs != null) this._rs = _rs;
        if (_buf != null) this._buf = _buf;
        if (_count != null) this._count = _count;
        if (_atEOF != null) this._atEOF = _atEOF;
        if (_ssave != null) this._ssave = _ssave;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_rs", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_runescannerdotrunescanner.__type__godot_internaldotiodotIo_runescannerdotRuneScanner }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_bufferdott_buffer.__type__godot_internaldotfmtdotFmt_t_bufferdotT_buffer }, optional : false }, { name : "_count", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_atEOF", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_ssave", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ssavedott_ssave.__type__godot_internaldotfmtdotFmt_t_ssavedotT_ssave }, optional : false }])));
    public function __copy__() {
        return new T_ss(_rs, _buf, _count, _atEOF, _ssave);
    }
}

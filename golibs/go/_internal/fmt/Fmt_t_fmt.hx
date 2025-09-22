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
@:structInit @:using(go._internal.fmt.Fmt_t_fmt_static_extension.T_fmt_static_extension) @:using(go._internal.fmt.Fmt_t_fmt_static_extension.T_fmt_static_extension) class T_fmt {
    public var _buf : go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer> = (null : go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>);
    @:embedded
    public var _fmtFlags : go._internal.fmt.Fmt_t_fmtflags.T_fmtFlags = ({} : go._internal.fmt.Fmt_t_fmtflags.T_fmtFlags);
    public var _wid : go.GoInt = 0;
    public var _prec : go.GoInt = 0;
    public var _intbuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(68, 68).__setNumber32__();
    public function new(?_buf:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>, ?_fmtFlags:go._internal.fmt.Fmt_t_fmtflags.T_fmtFlags, ?_wid:go.GoInt, ?_prec:go.GoInt, ?_intbuf:go.GoArray<go.GoUInt8>) {
        if (_buf != null) this._buf = _buf;
        if (_fmtFlags != null) this._fmtFlags = _fmtFlags;
        if (_wid != null) this._wid = _wid;
        if (_prec != null) this._prec = _prec;
        if (_intbuf != null) this._intbuf = _intbuf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_bufferdott_buffer.__type__godot_internaldotfmtdotFmt_t_bufferdotT_buffer }) }, optional : false }, { name : "_fmtFlags", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_fmtflagsdott_fmtflags.__type__godot_internaldotfmtdotFmt_t_fmtflagsdotT_fmtFlags }, optional : false }, { name : "_wid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_prec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_intbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 68) }, optional : false }])));
    public function __copy__() {
        return new T_fmt(_buf, _fmtFlags, _wid, _prec, _intbuf);
    }
}

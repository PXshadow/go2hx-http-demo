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
@:structInit @:using(go._internal.fmt.Fmt_t_pp_static_extension.T_pp_static_extension) @:using(go._internal.fmt.Fmt_t_pp_static_extension.T_pp_static_extension) class T_pp {
    public var _buf : go._internal.fmt.Fmt_t_buffer.T_buffer = (new go._internal.fmt.Fmt_t_buffer.T_buffer(0, 0) : go._internal.fmt.Fmt_t_buffer.T_buffer);
    public var _arg : go.AnyInterface = (null : go.AnyInterface);
    public var _value : go._internal.reflect.Reflect_value.Value = ({} : go._internal.reflect.Reflect_value.Value);
    public var _fmt : go._internal.fmt.Fmt_t_fmt.T_fmt = ({} : go._internal.fmt.Fmt_t_fmt.T_fmt);
    public var _reordered : Bool = false;
    public var _goodArgNum : Bool = false;
    public var _panicking : Bool = false;
    public var _erroring : Bool = false;
    public var _wrapErrs : Bool = false;
    public var _wrappedErrs : go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
    public function new(?_buf:go._internal.fmt.Fmt_t_buffer.T_buffer, ?_arg:go.AnyInterface, ?_value:go._internal.reflect.Reflect_value.Value, ?_fmt:go._internal.fmt.Fmt_t_fmt.T_fmt, ?_reordered:Bool, ?_goodArgNum:Bool, ?_panicking:Bool, ?_erroring:Bool, ?_wrapErrs:Bool, ?_wrappedErrs:go.Slice<go.GoInt>) {
        if (_buf != null) this._buf = _buf;
        if (_arg != null) this._arg = _arg;
        if (_value != null) this._value = _value;
        if (_fmt != null) this._fmt = _fmt;
        if (_reordered != null) this._reordered = _reordered;
        if (_goodArgNum != null) this._goodArgNum = _goodArgNum;
        if (_panicking != null) this._panicking = _panicking;
        if (_erroring != null) this._erroring = _erroring;
        if (_wrapErrs != null) this._wrapErrs = _wrapErrs;
        if (_wrappedErrs != null) this._wrappedErrs = _wrappedErrs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_buf", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_bufferdott_buffer.__type__godot_internaldotfmtdotFmt_t_bufferdotT_buffer }, optional : false }, { name : "_arg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_value", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue }, optional : false }, { name : "_fmt", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_fmtdott_fmt.__type__godot_internaldotfmtdotFmt_t_fmtdotT_fmt }, optional : false }, { name : "_reordered", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_goodArgNum", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_panicking", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_erroring", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_wrapErrs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_wrappedErrs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_pp(_buf, _arg, _value, _fmt, _reordered, _goodArgNum, _panicking, _erroring, _wrapErrs, _wrappedErrs);
    }
}

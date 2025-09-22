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
@:structInit @:using(go._internal.fmt.Fmt_t_wraperror_static_extension.T_wrapError_static_extension) @:using(go._internal.fmt.Fmt_t_wraperror_static_extension.T_wrapError_static_extension) class T_wrapError {
    public var _msg : go.GoString = "";
    public var _err : go.Error = (null : go.Error);
    public function new(?_msg:go.GoString, ?_err:go.Error) {
        if (_msg != null) this._msg = _msg;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_msg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_wrapError(_msg, _err);
    }
}

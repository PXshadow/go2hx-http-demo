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
@:structInit @:using(go._internal.fmt.Fmt_t_wraperrors_static_extension.T_wrapErrors_static_extension) @:using(go._internal.fmt.Fmt_t_wraperrors_static_extension.T_wrapErrors_static_extension) class T_wrapErrors {
    public var _msg : go.GoString = "";
    public var _errs : go.Slice<go.Error> = (null : go.Slice<go.Error>);
    public function new(?_msg:go.GoString, ?_errs:go.Slice<go.Error>) {
        if (_msg != null) this._msg = _msg;
        if (_errs != null) this._errs = _errs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_msg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_errs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }) }, optional : false }])));
    public function __copy__() {
        return new T_wrapErrors(_msg, _errs);
    }
}

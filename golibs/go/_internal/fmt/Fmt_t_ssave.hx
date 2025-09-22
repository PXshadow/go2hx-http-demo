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
@:structInit @:using(go._internal.fmt.Fmt_t_ssave_static_extension.T_ssave_static_extension) @:using(go._internal.fmt.Fmt_t_ssave_static_extension.T_ssave_static_extension) class T_ssave {
    public var _validSave : Bool = false;
    public var _nlIsEnd : Bool = false;
    public var _nlIsSpace : Bool = false;
    public var _argLimit : go.GoInt = 0;
    public var _limit : go.GoInt = 0;
    public var _maxWid : go.GoInt = 0;
    public function new(?_validSave:Bool, ?_nlIsEnd:Bool, ?_nlIsSpace:Bool, ?_argLimit:go.GoInt, ?_limit:go.GoInt, ?_maxWid:go.GoInt) {
        if (_validSave != null) this._validSave = _validSave;
        if (_nlIsEnd != null) this._nlIsEnd = _nlIsEnd;
        if (_nlIsSpace != null) this._nlIsSpace = _nlIsSpace;
        if (_argLimit != null) this._argLimit = _argLimit;
        if (_limit != null) this._limit = _limit;
        if (_maxWid != null) this._maxWid = _maxWid;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_validSave", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_nlIsEnd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_nlIsSpace", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_argLimit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_limit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_maxWid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_ssave(_validSave, _nlIsEnd, _nlIsSpace, _argLimit, _limit, _maxWid);
    }
}

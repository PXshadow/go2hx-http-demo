package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror_static_extension.T_nestedError_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror_static_extension.T_nestedError_static_extension) class T_nestedError {
    public var _s : go.GoString = "";
    public var _err : go.Error = (null : go.Error);
    public function new(?_s:go.GoString, ?_err:go.Error) {
        if (_s != null) this._s = _s;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_nestedError(_s, _err);
    }
}

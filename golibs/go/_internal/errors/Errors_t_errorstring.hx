package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
@:structInit @:using(go._internal.errors.Errors_t_errorstring_static_extension.T_errorString_static_extension) @:using(go._internal.errors.Errors_t_errorstring_static_extension.T_errorString_static_extension) class T_errorString {
    public var _s : go.GoString = "";
    public function new(?_s:go.GoString) {
        if (_s != null) this._s = _s;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_errorString(_s);
    }
}

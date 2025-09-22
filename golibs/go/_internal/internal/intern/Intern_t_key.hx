package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.internal.intern.Intern_t_key_static_extension.T_key_static_extension) @:using(go._internal.internal.intern.Intern_t_key_static_extension.T_key_static_extension) class T_key {
    public var _s : go.GoString = "";
    public var _cmpVal : go.AnyInterface = (null : go.AnyInterface);
    public var _isString : Bool = false;
    public function new(?_s:go.GoString, ?_cmpVal:go.AnyInterface, ?_isString:Bool) {
        if (_s != null) this._s = _s;
        if (_cmpVal != null) this._cmpVal = _cmpVal;
        if (_isString != null) this._isString = _isString;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_cmpVal", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_isString", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_key(_s, _cmpVal, _isString);
    }
}

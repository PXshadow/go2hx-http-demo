package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_t_zone_static_extension.T_zone_static_extension) @:using(go._internal.time.Time_t_zone_static_extension.T_zone_static_extension) class T_zone {
    public var _name : go.GoString = "";
    public var _offset : go.GoInt = 0;
    public var _isDST : Bool = false;
    public function new(?_name:go.GoString, ?_offset:go.GoInt, ?_isDST:Bool) {
        if (_name != null) this._name = _name;
        if (_offset != null) this._offset = _offset;
        if (_isDST != null) this._isDST = _isDST;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_isDST", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_zone(_name, _offset, _isDST);
    }
}

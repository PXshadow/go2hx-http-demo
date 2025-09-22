package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.internal.intern.Intern_value_static_extension.Value_static_extension) @:using(go._internal.internal.intern.Intern_value_static_extension.Value_static_extension) class Value {
    @:optional
    public var __0 : go.GoArray<() -> Void> = new go.GoArray<() -> Void>(0, 0);
    public var _cmpVal : go.AnyInterface = (null : go.AnyInterface);
    public var _resurrected : Bool = false;
    public function new(?__0:go.GoArray<() -> Void>, ?_cmpVal:go.AnyInterface, ?_resurrected:Bool) {
        if (__0 != null) this.__0 = __0;
        if (_cmpVal != null) this._cmpVal = _cmpVal;
        if (_resurrected != null) this._resurrected = _resurrected;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, 0) }, optional : false }, { name : "_cmpVal", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_resurrected", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Value(__0, _cmpVal, _resurrected);
    }
}

package go._internal.syscall.js;
class Value_asInterface {
    @:keep
    public dynamic function instanceOf(_t:go._internal.syscall.js.Js_value.Value):Bool return @:_0 __self__.value.instanceOf(_t);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function truthy():Bool return @:_0 __self__.value.truthy();
    @:keep
    public dynamic function bool_():Bool return @:_0 __self__.value.bool_();
    @:keep
    public dynamic function int_():go.GoInt return @:_0 __self__.value.int_();
    @:keep
    public dynamic function float_():go.GoFloat64 return @:_0 __self__.value.float_();
    @:keep
    public dynamic function _float(_method:go.GoString):go.GoFloat64 return @:_0 __self__.value._float(_method);
    @:keep
    public dynamic function _isNumber():Bool return @:_0 __self__.value._isNumber();
    @:keep
    public dynamic function new_(_args:haxe.Rest<go.AnyInterface>):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.new_(..._args);
    @:keep
    public dynamic function invoke(_args:haxe.Rest<go.AnyInterface>):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.invoke(..._args);
    @:keep
    public dynamic function call(_m:go.GoString, _args:haxe.Rest<go.AnyInterface>):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.call(_m, ..._args);
    @:keep
    public dynamic function length_():go.GoInt return @:_0 __self__.value.length_();
    @:keep
    public dynamic function setIndex(_i:go.GoInt, _x:go.AnyInterface):Void @:_0 __self__.value.setIndex(_i, _x);
    @:keep
    public dynamic function index(_i:go.GoInt):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.index(_i);
    @:keep
    public dynamic function delete(_p:go.GoString):Void @:_0 __self__.value.delete(_p);
    @:keep
    public dynamic function set(_p:go.GoString, _x:go.AnyInterface):Void @:_0 __self__.value.set(_p, _x);
    @:keep
    public dynamic function get(_p:go.GoString):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.get(_p);
    @:keep
    public dynamic function type():go._internal.syscall.js.Js_type_.Type_ return @:_0 __self__.value.type();
    @:keep
    public dynamic function isNaN():Bool return @:_0 __self__.value.isNaN();
    @:keep
    public dynamic function isNull():Bool return @:_0 __self__.value.isNull();
    @:keep
    public dynamic function isUndefined():Bool return @:_0 __self__.value.isUndefined();
    @:keep
    public dynamic function equal(_w:go._internal.syscall.js.Js_value.Value):Bool return @:_0 __self__.value.equal(_w);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.syscall.js.Js_valuepointer.ValuePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

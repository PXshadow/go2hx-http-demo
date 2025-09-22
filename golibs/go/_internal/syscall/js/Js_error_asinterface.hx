package go._internal.syscall.js;
class Error_asInterface {
    @:keep
    public dynamic function error():go.GoString return @:_0 __self__.value.error();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _isNumber():Bool return @:_0 __self__.value._isNumber();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _float(_0:go.GoString):go.GoFloat64 return @:_0 __self__.value._float(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function type():go._internal.syscall.js.Js_type_.Type_ return @:_0 __self__.value.type();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function truthy():Bool return @:_0 __self__.value.truthy();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setIndex(_0:go.GoInt, _1:go.AnyInterface):Void @:_0 __self__.value.setIndex(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function set(_0:go.GoString, _1:go.AnyInterface):Void @:_0 __self__.value.set(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function new_(_0:haxe.Rest<go.AnyInterface>):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.new_(..._0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function length_():go.GoInt return @:_0 __self__.value.length_();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function isUndefined():Bool return @:_0 __self__.value.isUndefined();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function isNull():Bool return @:_0 __self__.value.isNull();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function isNaN():Bool return @:_0 __self__.value.isNaN();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function invoke(_0:haxe.Rest<go.AnyInterface>):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.invoke(..._0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function int_():go.GoInt return @:_0 __self__.value.int_();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function instanceOf(_0:go._internal.syscall.js.Js_value.Value):Bool return @:_0 __self__.value.instanceOf(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function index(_0:go.GoInt):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.index(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function get(_0:go.GoString):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.get(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function float_():go.GoFloat64 return @:_0 __self__.value.float_();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function equal(_0:go._internal.syscall.js.Js_value.Value):Bool return @:_0 __self__.value.equal(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function delete(_0:go.GoString):Void @:_0 __self__.value.delete(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function call(_0:go.GoString, _1:haxe.Rest<go.AnyInterface>):go._internal.syscall.js.Js_value.Value return @:_0 __self__.value.call(_0, ..._1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function bool_():Bool return @:_0 __self__.value.bool_();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.syscall.js.Js_errorpointer.ErrorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

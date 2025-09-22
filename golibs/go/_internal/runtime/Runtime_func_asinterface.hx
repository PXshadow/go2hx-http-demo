package go._internal.runtime;
class Func_asInterface {
    @:keep
    public dynamic function fileLine(_pc:go.GoUIntptr):{ var _0 : go.GoString; var _1 : go.GoInt; } return @:_0 __self__.value.fileLine(_pc);
    @:keep
    public dynamic function entry():go.GoUIntptr return @:_0 __self__.value.entry();
    @:keep
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.Runtime_funcpointer.FuncPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

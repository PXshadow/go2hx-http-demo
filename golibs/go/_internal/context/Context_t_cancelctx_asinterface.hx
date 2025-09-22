package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
class T_cancelCtx_asInterface {
    @:keep
    public dynamic function _cancel(_removeFromParent:Bool, _err:go.Error, _cause:go.Error):Void @:_0 __self__.value._cancel(_removeFromParent, _err, _cause);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _propagateCancel(_parent:go._internal.context.Context_context.Context, _child:go._internal.context.Context_t_canceler.T_canceler):Void @:_0 __self__.value._propagateCancel(_parent, _child);
    @:keep
    public dynamic function err():go.Error return @:_0 __self__.value.err();
    @:keep
    public dynamic function done():go.Chan<go._internal.context.Context_t__struct_23.T__struct_23> return @:_0 __self__.value.done();
    @:keep
    public dynamic function value(_key:go.AnyInterface):go.AnyInterface return @:_0 __self__.value.value(_key);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function deadline():{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_0 __self__.value.deadline();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.context.Context_t_cancelctxpointer.T_cancelCtxPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

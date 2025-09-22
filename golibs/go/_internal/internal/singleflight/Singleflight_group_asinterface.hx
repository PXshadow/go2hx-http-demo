package go._internal.internal.singleflight;
class Group_asInterface {
    @:keep
    public dynamic function forgetUnshared(_key:go.GoString):Bool return @:_0 __self__.value.forgetUnshared(_key);
    @:keep
    public dynamic function _doCall(_c:go.Ref<go._internal.internal.singleflight.Singleflight_t_call.T_call>, _key:go.GoString, _fn:() -> { var _0 : go.AnyInterface; var _1 : go.Error; }):Void @:_0 __self__.value._doCall(_c, _key, _fn);
    @:keep
    public dynamic function doChan(_key:go.GoString, _fn:() -> { var _0 : go.AnyInterface; var _1 : go.Error; }):go.Chan<go._internal.internal.singleflight.Singleflight_result.Result> return @:_0 __self__.value.doChan(_key, _fn);
    @:keep
    public dynamic function do_(_key:go.GoString, _fn:() -> { var _0 : go.AnyInterface; var _1 : go.Error; }):{ var _0 : go.AnyInterface; var _1 : go.Error; var _2 : Bool; } return @:_0 __self__.value.do_(_key, _fn);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.singleflight.Singleflight_grouppointer.GroupPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

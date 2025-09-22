package go._internal.os;
class Process_asInterface {
    @:keep
    public dynamic function _blockUntilWaitable():{ var _0 : Bool; var _1 : go.Error; } return @:_0 __self__.value._blockUntilWaitable();
    @:keep
    public dynamic function _release():go.Error return @:_0 __self__.value._release();
    @:keep
    public dynamic function _signal(_sig:go._internal.os.Os_signal.Signal):go.Error return @:_0 __self__.value._signal(_sig);
    @:keep
    public dynamic function _wait():{ var _0 : go.Ref<go._internal.os.Os_processstate.ProcessState>; var _1 : go.Error; } return @:_0 __self__.value._wait();
    @:keep
    public dynamic function _kill():go.Error return @:_0 __self__.value._kill();
    @:keep
    public dynamic function signal(_sig:go._internal.os.Os_signal.Signal):go.Error return @:_0 __self__.value.signal(_sig);
    @:keep
    public dynamic function wait_():{ var _0 : go.Ref<go._internal.os.Os_processstate.ProcessState>; var _1 : go.Error; } return @:_0 __self__.value.wait_();
    @:keep
    public dynamic function kill():go.Error return @:_0 __self__.value.kill();
    @:keep
    public dynamic function release():go.Error return @:_0 __self__.value.release();
    @:keep
    public dynamic function _done():Bool return @:_0 __self__.value._done();
    @:keep
    public dynamic function _setDone():Void @:_0 __self__.value._setDone();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_processpointer.ProcessPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

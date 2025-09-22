package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
class T_pollDesc_asInterface {
    @:keep
    public dynamic function _pollable():Bool return @:_0 __self__.value._pollable();
    @:keep
    public dynamic function _waitCanceled(_mode:go.GoInt):Void @:_0 __self__.value._waitCanceled(_mode);
    @:keep
    public dynamic function _waitWrite(_isFile:Bool):go.Error return @:_0 __self__.value._waitWrite(_isFile);
    @:keep
    public dynamic function _waitRead(_isFile:Bool):go.Error return @:_0 __self__.value._waitRead(_isFile);
    @:keep
    public dynamic function _wait(_mode:go.GoInt, _isFile:Bool):go.Error return @:_0 __self__.value._wait(_mode, _isFile);
    @:keep
    public dynamic function _prepareWrite(_isFile:Bool):go.Error return @:_0 __self__.value._prepareWrite(_isFile);
    @:keep
    public dynamic function _prepareRead(_isFile:Bool):go.Error return @:_0 __self__.value._prepareRead(_isFile);
    @:keep
    public dynamic function _prepare(_mode:go.GoInt, _isFile:Bool):go.Error return @:_0 __self__.value._prepare(_mode, _isFile);
    @:keep
    public dynamic function _evict():Void @:_0 __self__.value._evict();
    @:keep
    public dynamic function _close():Void @:_0 __self__.value._close();
    @:keep
    public dynamic function _init(_fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error return @:_0 __self__.value._init(_fd);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.poll.Poll_t_polldescpointer.T_pollDescPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

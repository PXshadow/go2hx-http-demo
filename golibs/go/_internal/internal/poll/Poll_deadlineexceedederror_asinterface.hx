package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
class DeadlineExceededError_asInterface {
    @:keep
    public dynamic function temporary():Bool return @:_0 __self__.value.temporary();
    @:keep
    public dynamic function timeout():Bool return @:_0 __self__.value.timeout();
    @:keep
    public dynamic function error():go.GoString return @:_0 __self__.value.error();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.poll.Poll_deadlineexceedederrorpointer.DeadlineExceededErrorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

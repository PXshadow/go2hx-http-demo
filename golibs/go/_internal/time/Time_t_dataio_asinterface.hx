package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
class T_dataIO_asInterface {
    @:keep
    public dynamic function _rest():go.Slice<go.GoUInt8> return @:_0 __self__.value._rest();
    @:keep
    public dynamic function _byte():{ var _0 : go.GoUInt8; var _1 : Bool; } return @:_0 __self__.value._byte();
    @:keep
    public dynamic function _big8():{ var _0 : go.GoUInt64; var _1 : Bool; } return @:_0 __self__.value._big8();
    @:keep
    public dynamic function _big4():{ var _0 : go.GoUInt32; var _1 : Bool; } return @:_0 __self__.value._big4();
    @:keep
    public dynamic function _read(_n:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._read(_n);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.time.Time_t_dataiopointer.T_dataIOPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

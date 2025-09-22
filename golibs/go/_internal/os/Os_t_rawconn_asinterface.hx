package go._internal.os;
class T_rawConn_asInterface {
    @:keep
    public dynamic function write(_f:go.GoUIntptr -> Bool):go.Error return @:_0 __self__.value.write(_f);
    @:keep
    public dynamic function read(_f:go.GoUIntptr -> Bool):go.Error return @:_0 __self__.value.read(_f);
    @:keep
    public dynamic function control(_f:go.GoUIntptr -> Void):go.Error return @:_0 __self__.value.control(_f);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_t_rawconnpointer.T_rawConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

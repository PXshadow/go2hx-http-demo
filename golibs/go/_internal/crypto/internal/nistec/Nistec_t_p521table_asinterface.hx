package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
class T_p521Table_asInterface {
    @:keep
    public dynamic function select(_p:go.Ref<go._internal.crypto.internal.nistec.Nistec_p521point.P521Point>, _n:go.GoUInt8):Void @:_0 __self__.value.select(_p, _n);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.nistec.Nistec_t_p521tablepointer.T_p521TablePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

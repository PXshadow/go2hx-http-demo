package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
class T_hmac_asInterface {
    @:keep
    public dynamic function reset():Void @:_0 __self__.value.reset();
    @:keep
    public dynamic function blockSize():go.GoInt return @:_0 __self__.value.blockSize();
    @:keep
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function sum(_in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.sum(_in);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.hmac.Hmac_t_hmacpointer.T_hmacPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

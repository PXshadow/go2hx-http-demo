package go._internal.crypto.sha1;
import go._internal.crypto.Crypto;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
class T_digest_asInterface {
    @:keep
    public dynamic function _constSum():go.GoArray<go.GoUInt8> return @:_0 __self__.value._constSum();
    @:keep
    public dynamic function constantTimeSum(_in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.constantTimeSum(_in);
    @:keep
    public dynamic function _checkSum():go.GoArray<go.GoUInt8> return @:_0 __self__.value._checkSum();
    @:keep
    public dynamic function sum(_in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.sum(_in);
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function blockSize():go.GoInt return @:_0 __self__.value.blockSize();
    @:keep
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    @:keep
    public dynamic function reset():Void @:_0 __self__.value.reset();
    @:keep
    public dynamic function unmarshalBinary(_b:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalBinary(_b);
    @:keep
    public dynamic function marshalBinary():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalBinary();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.sha1.Sha1_t_digestpointer.T_digestPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

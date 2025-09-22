package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
class T_littleEndian_asInterface {
    @:keep
    public dynamic function goString():go.GoString return @:_0 __self__.value.goString();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function appendUint64(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt64):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendUint64(_b, _v);
    @:keep
    public dynamic function putUint64(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt64):Void @:_0 __self__.value.putUint64(_b, _v);
    @:keep
    public dynamic function uint64(_b:go.Slice<go.GoUInt8>):go.GoUInt64 return @:_0 __self__.value.uint64(_b);
    @:keep
    public dynamic function appendUint32(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt32):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendUint32(_b, _v);
    @:keep
    public dynamic function putUint32(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt32):Void @:_0 __self__.value.putUint32(_b, _v);
    @:keep
    public dynamic function uint32(_b:go.Slice<go.GoUInt8>):go.GoUInt32 return @:_0 __self__.value.uint32(_b);
    @:keep
    public dynamic function appendUint16(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt16):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendUint16(_b, _v);
    @:keep
    public dynamic function putUint16(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt16):Void @:_0 __self__.value.putUint16(_b, _v);
    @:keep
    public dynamic function uint16(_b:go.Slice<go.GoUInt8>):go.GoUInt16 return @:_0 __self__.value.uint16(_b);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.encoding.binary.Binary_t_littleendianpointer.T_littleEndianPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

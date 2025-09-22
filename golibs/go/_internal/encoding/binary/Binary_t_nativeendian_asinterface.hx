package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
class T_nativeEndian_asInterface {
    @:keep
    public dynamic function goString():go.GoString return @:_0 __self__.value.goString();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function uint64(_0:go.Slice<go.GoUInt8>):go.GoUInt64 return @:_0 __self__.value.uint64(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function uint32(_0:go.Slice<go.GoUInt8>):go.GoUInt32 return @:_0 __self__.value.uint32(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function uint16(_0:go.Slice<go.GoUInt8>):go.GoUInt16 return @:_0 __self__.value.uint16(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function putUint64(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):Void @:_0 __self__.value.putUint64(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function putUint32(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):Void @:_0 __self__.value.putUint32(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function putUint16(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):Void @:_0 __self__.value.putUint16(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function appendUint64(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendUint64(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function appendUint32(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendUint32(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function appendUint16(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendUint16(_0, _1);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.encoding.binary.Binary_t_nativeendianpointer.T_nativeEndianPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

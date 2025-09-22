package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
class T_decoder_asInterface {
    @:keep
    public dynamic function _skip(_v:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value._skip(_v);
    @:keep
    public dynamic function _value(_v:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value._value(_v);
    @:keep
    public dynamic function _int64():go.GoInt64 return @:_0 __self__.value._int64();
    @:keep
    public dynamic function _int32():go.GoInt32 return @:_0 __self__.value._int32();
    @:keep
    public dynamic function _int16():go.GoInt16 return @:_0 __self__.value._int16();
    @:keep
    public dynamic function _int8():go.GoInt8 return @:_0 __self__.value._int8();
    @:keep
    public dynamic function _uint64():go.GoUInt64 return @:_0 __self__.value._uint64();
    @:keep
    public dynamic function _uint32():go.GoUInt32 return @:_0 __self__.value._uint32();
    @:keep
    public dynamic function _uint16():go.GoUInt16 return @:_0 __self__.value._uint16();
    @:keep
    public dynamic function _uint8():go.GoUInt8 return @:_0 __self__.value._uint8();
    @:keep
    public dynamic function _bool():Bool return @:_0 __self__.value._bool();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.encoding.binary.Binary_t_decoderpointer.T_decoderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

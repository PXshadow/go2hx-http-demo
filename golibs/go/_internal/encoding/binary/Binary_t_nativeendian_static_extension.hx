package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:keep @:allow(go._internal.encoding.binary.Binary.T_nativeEndian_asInterface) class T_nativeEndian_static_extension {
    @:keep
    @:tdfield
    static public function goString( _:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian):go.GoString {
        @:recv var _:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L215"
        return ("binary.NativeEndian" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function string( _:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian):go.GoString {
        @:recv var _:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L213"
        return ("NativeEndian" : go.GoString);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function uint64( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>):go.GoUInt64 return @:_5 __self__.uint64(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function uint32( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>):go.GoUInt32 return @:_5 __self__.uint32(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function uint16( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>):go.GoUInt16 return @:_5 __self__.uint16(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function putUint64( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):Void return @:_5 __self__.putUint64(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function putUint32( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):Void return @:_5 __self__.putUint32(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function putUint16( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):Void return @:_5 __self__.putUint16(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function appendUint64( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):go.Slice<go.GoUInt8> return @:_5 __self__.appendUint64(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function appendUint32( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):go.Slice<go.GoUInt8> return @:_5 __self__.appendUint32(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function appendUint16( __self__:go._internal.encoding.binary.Binary_t_nativeendian.T_nativeEndian, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):go.Slice<go.GoUInt8> return @:_5 __self__.appendUint16(_0, _1);
}

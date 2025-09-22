package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:keep @:allow(go._internal.encoding.binary.Binary.T_littleEndian_asInterface) class T_littleEndian_static_extension {
    @:keep
    @:tdfield
    static public function goString( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian):go.GoString {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L134"
        return ("binary.LittleEndian" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function string( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian):go.GoString {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L132"
        return ("LittleEndian" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function appendUint64( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>, _v:go.GoUInt64):go.Slice<go.GoUInt8> {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L120"
        return (_b.__append__((_v : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function putUint64( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>, _v:go.GoUInt64):Void {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        _b[(7 : go.GoInt)];
        _b[(0 : go.GoInt)] = (_v : go.GoUInt8);
        _b[(1 : go.GoInt)] = ((_v >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
        _b[(2 : go.GoInt)] = ((_v >> (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
        _b[(3 : go.GoInt)] = ((_v >> (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
        _b[(4 : go.GoInt)] = ((_v >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
        _b[(5 : go.GoInt)] = ((_v >> (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
        _b[(6 : go.GoInt)] = ((_v >> (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
        _b[(7 : go.GoInt)] = ((_v >> (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function uint64( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>):go.GoUInt64 {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        _b[(7 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L103"
        return ((((((((_b[(0 : go.GoInt)] : go.GoUInt64) | ((_b[(1 : go.GoInt)] : go.GoUInt64) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(2 : go.GoInt)] : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(3 : go.GoInt)] : go.GoUInt64) << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(4 : go.GoInt)] : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(5 : go.GoInt)] : go.GoUInt64) << (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(6 : go.GoInt)] : go.GoUInt64) << (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(7 : go.GoInt)] : go.GoUInt64) << (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
    }
    @:keep
    @:tdfield
    static public function appendUint32( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>, _v:go.GoUInt32):go.Slice<go.GoUInt8> {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L93"
        return (_b.__append__((_v : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function putUint32( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>, _v:go.GoUInt32):Void {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        _b[(3 : go.GoInt)];
        _b[(0 : go.GoInt)] = (_v : go.GoUInt8);
        _b[(1 : go.GoInt)] = ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
        _b[(2 : go.GoInt)] = ((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
        _b[(3 : go.GoInt)] = ((_v >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function uint32( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>):go.GoUInt32 {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        _b[(3 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L81"
        return ((((_b[(0 : go.GoInt)] : go.GoUInt32) | ((_b[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(2 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(3 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function appendUint16( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>, _v:go.GoUInt16):go.Slice<go.GoUInt8> {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L73"
        return (_b.__append__((_v : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function putUint16( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>, _v:go.GoUInt16):Void {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        _b[(1 : go.GoInt)];
        _b[(0 : go.GoInt)] = (_v : go.GoUInt8);
        _b[(1 : go.GoInt)] = ((_v >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function uint16( _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian, _b:go.Slice<go.GoUInt8>):go.GoUInt16 {
        @:recv var _:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = _?.__copy__();
        _b[(1 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L63"
        return ((_b[(0 : go.GoInt)] : go.GoUInt16) | ((_b[(1 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt16);
    }
}

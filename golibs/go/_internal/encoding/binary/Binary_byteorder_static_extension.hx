package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:keep class ByteOrder_static_extension {
    @:interfacetypeffun
    static public function string(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder):go.GoString return t.string();
    @:interfacetypeffun
    static public function putUint64(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):Void t.putUint64(_0, _1);
    @:interfacetypeffun
    static public function putUint32(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):Void t.putUint32(_0, _1);
    @:interfacetypeffun
    static public function putUint16(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):Void t.putUint16(_0, _1);
    @:interfacetypeffun
    static public function uint64(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _0:go.Slice<go.GoUInt8>):go.GoUInt64 return t.uint64(_0);
    @:interfacetypeffun
    static public function uint32(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _0:go.Slice<go.GoUInt8>):go.GoUInt32 return t.uint32(_0);
    @:interfacetypeffun
    static public function uint16(t:go._internal.encoding.binary.Binary_byteorder.ByteOrder, _0:go.Slice<go.GoUInt8>):go.GoUInt16 return t.uint16(_0);
}

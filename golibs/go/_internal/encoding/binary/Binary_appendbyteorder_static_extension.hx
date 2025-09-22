package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:keep class AppendByteOrder_static_extension {
    @:interfacetypeffun
    static public function string(t:go._internal.encoding.binary.Binary_appendbyteorder.AppendByteOrder):go.GoString return t.string();
    @:interfacetypeffun
    static public function appendUint64(t:go._internal.encoding.binary.Binary_appendbyteorder.AppendByteOrder, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):go.Slice<go.GoUInt8> return t.appendUint64(_0, _1);
    @:interfacetypeffun
    static public function appendUint32(t:go._internal.encoding.binary.Binary_appendbyteorder.AppendByteOrder, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):go.Slice<go.GoUInt8> return t.appendUint32(_0, _1);
    @:interfacetypeffun
    static public function appendUint16(t:go._internal.encoding.binary.Binary_appendbyteorder.AppendByteOrder, _0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):go.Slice<go.GoUInt8> return t.appendUint16(_0, _1);
}

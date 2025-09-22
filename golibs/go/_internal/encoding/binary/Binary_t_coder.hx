package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.encoding.binary.Binary_t_coder_static_extension.T_coder_static_extension) @:using(go._internal.encoding.binary.Binary_t_coder_static_extension.T_coder_static_extension) class T_coder {
    public var _order : go._internal.encoding.binary.Binary_byteorder.ByteOrder = (null : go._internal.encoding.binary.Binary_byteorder.ByteOrder);
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _offset : go.GoInt = 0;
    public function new(?_order:go._internal.encoding.binary.Binary_byteorder.ByteOrder, ?_buf:go.Slice<go.GoUInt8>, ?_offset:go.GoInt) {
        if (_order != null) this._order = _order;
        if (_buf != null) this._buf = _buf;
        if (_offset != null) this._offset = _offset;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_order", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbinarydotbinary_byteorderdotbyteorder.__type__godot_internaldotencodingdotbinarydotBinary_byteorderdotByteOrder }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_coder(_order, _buf, _offset);
    }
}

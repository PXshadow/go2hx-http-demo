package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.encoding.binary.Binary_t_nativeendian_static_extension.T_nativeEndian_static_extension) @:using(go._internal.encoding.binary.Binary_t_nativeendian_static_extension.T_nativeEndian_static_extension) class T_nativeEndian {
    @:embedded
    public var _littleEndian : go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian = ({} : go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian);
    public function new(?_littleEndian:go._internal.encoding.binary.Binary_t_littleendian.T_littleEndian) {
        if (_littleEndian != null) this._littleEndian = _littleEndian;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_littleEndian", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotbinarydotbinary_t_littleendiandott_littleendian.__type__godot_internaldotencodingdotbinarydotBinary_t_littleendiandotT_littleEndian }, optional : false }])));
    public var appendUint16(get, never) : (go.Slice<go.GoUInt8>, go.GoUInt16) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_appendUint16():(go.Slice<go.GoUInt8>, go.GoUInt16) -> go.Slice<go.GoUInt8> return @:check31 (this._littleEndian ?? throw "null pointer dereference").appendUint16;
    public var appendUint32(get, never) : (go.Slice<go.GoUInt8>, go.GoUInt32) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_appendUint32():(go.Slice<go.GoUInt8>, go.GoUInt32) -> go.Slice<go.GoUInt8> return @:check31 (this._littleEndian ?? throw "null pointer dereference").appendUint32;
    public var appendUint64(get, never) : (go.Slice<go.GoUInt8>, go.GoUInt64) -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_appendUint64():(go.Slice<go.GoUInt8>, go.GoUInt64) -> go.Slice<go.GoUInt8> return @:check31 (this._littleEndian ?? throw "null pointer dereference").appendUint64;
    public var putUint16(get, never) : (go.Slice<go.GoUInt8>, go.GoUInt16) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_putUint16():(go.Slice<go.GoUInt8>, go.GoUInt16) -> Void return @:check31 (this._littleEndian ?? throw "null pointer dereference").putUint16;
    public var putUint32(get, never) : (go.Slice<go.GoUInt8>, go.GoUInt32) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_putUint32():(go.Slice<go.GoUInt8>, go.GoUInt32) -> Void return @:check31 (this._littleEndian ?? throw "null pointer dereference").putUint32;
    public var putUint64(get, never) : (go.Slice<go.GoUInt8>, go.GoUInt64) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_putUint64():(go.Slice<go.GoUInt8>, go.GoUInt64) -> Void return @:check31 (this._littleEndian ?? throw "null pointer dereference").putUint64;
    public var uint16(get, never) : go.Slice<go.GoUInt8> -> go.GoUInt16;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_uint16():go.Slice<go.GoUInt8> -> go.GoUInt16 return @:check31 (this._littleEndian ?? throw "null pointer dereference").uint16;
    public var uint32(get, never) : go.Slice<go.GoUInt8> -> go.GoUInt32;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_uint32():go.Slice<go.GoUInt8> -> go.GoUInt32 return @:check31 (this._littleEndian ?? throw "null pointer dereference").uint32;
    public var uint64(get, never) : go.Slice<go.GoUInt8> -> go.GoUInt64;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_uint64():go.Slice<go.GoUInt8> -> go.GoUInt64 return @:check31 (this._littleEndian ?? throw "null pointer dereference").uint64;
    public function __copy__() {
        return new T_nativeEndian(_littleEndian);
    }
}

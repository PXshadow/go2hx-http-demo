package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_offset_static_extension.Offset_static_extension) @:using(go._internal.internal.abi.Abi_offset_static_extension.Offset_static_extension) class Offset {
    public var _off : go.GoUInt64 = 0;
    public var _align : go.GoUInt8 = 0;
    public var _ptrSize : go.GoUInt8 = 0;
    public var _sliceAlign : go.GoUInt8 = 0;
    public function new(?_off:go.GoUInt64, ?_align:go.GoUInt8, ?_ptrSize:go.GoUInt8, ?_sliceAlign:go.GoUInt8) {
        if (_off != null) this._off = _off;
        if (_align != null) this._align = _align;
        if (_ptrSize != null) this._ptrSize = _ptrSize;
        if (_sliceAlign != null) this._sliceAlign = _sliceAlign;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_off", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_align", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_ptrSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_sliceAlign", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new Offset(_off, _align, _ptrSize, _sliceAlign);
    }
}

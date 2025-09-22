package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange_static_extension.T_valueRange_static_extension) @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange_static_extension.T_valueRange_static_extension) class T_valueRange {
    public var _value : go.GoUInt16 = 0;
    public var _lo : go.GoUInt8 = 0;
    public var _hi : go.GoUInt8 = 0;
    public function new(?_value:go.GoUInt16, ?_lo:go.GoUInt8, ?_hi:go.GoUInt8) {
        if (_value != null) this._value = _value;
        if (_lo != null) this._lo = _lo;
        if (_hi != null) this._hi = _hi;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_lo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_hi", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new T_valueRange(_value, _lo, _hi);
    }
}

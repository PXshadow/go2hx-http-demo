package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(go._internal.strconv.Strconv_t_floatinfo_static_extension.T_floatInfo_static_extension) @:using(go._internal.strconv.Strconv_t_floatinfo_static_extension.T_floatInfo_static_extension) class T_floatInfo {
    public var _mantbits : go.GoUInt = 0;
    public var _expbits : go.GoUInt = 0;
    public var _bias : go.GoInt = 0;
    public function new(?_mantbits:go.GoUInt, ?_expbits:go.GoUInt, ?_bias:go.GoInt) {
        if (_mantbits != null) this._mantbits = _mantbits;
        if (_expbits != null) this._expbits = _expbits;
        if (_bias != null) this._bias = _bias;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mantbits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false }, { name : "_expbits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false }, { name : "_bias", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_floatInfo(_mantbits, _expbits, _bias);
    }
}

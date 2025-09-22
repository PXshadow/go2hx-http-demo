package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.field.Field_t_uint128_static_extension.T_uint128_static_extension) @:using(go._internal.crypto.internal.edwards25519.field.Field_t_uint128_static_extension.T_uint128_static_extension) class T_uint128 {
    public var _lo : go.GoUInt64 = 0;
    public var _hi : go.GoUInt64 = 0;
    public function new(?_lo:go.GoUInt64, ?_hi:go.GoUInt64) {
        if (_lo != null) this._lo = _lo;
        if (_hi != null) this._hi = _hi;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_lo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_hi", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }])));
    public function __copy__() {
        return new T_uint128(_lo, _hi);
    }
}

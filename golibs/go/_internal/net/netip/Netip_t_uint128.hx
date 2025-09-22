package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:structInit @:using(go._internal.net.netip.Netip_t_uint128_static_extension.T_uint128_static_extension) @:using(go._internal.net.netip.Netip_t_uint128_static_extension.T_uint128_static_extension) class T_uint128 {
    public var _hi : go.GoUInt64 = 0;
    public var _lo : go.GoUInt64 = 0;
    public function new(?_hi:go.GoUInt64, ?_lo:go.GoUInt64) {
        if (_hi != null) this._hi = _hi;
        if (_lo != null) this._lo = _lo;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_hi", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_lo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }])));
    public function __copy__() {
        return new T_uint128(_hi, _lo);
    }
}

package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(go._internal.strconv.Strconv_t_decimal_static_extension.T_decimal_static_extension) @:using(go._internal.strconv.Strconv_t_decimal_static_extension.T_decimal_static_extension) class T_decimal {
    public var _d : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(800, 800).__setNumber32__();
    public var _nd : go.GoInt = 0;
    public var _dp : go.GoInt = 0;
    public var _neg : Bool = false;
    public var _trunc : Bool = false;
    public function new(?_d:go.GoArray<go.GoUInt8>, ?_nd:go.GoInt, ?_dp:go.GoInt, ?_neg:Bool, ?_trunc:Bool) {
        if (_d != null) this._d = _d;
        if (_nd != null) this._nd = _nd;
        if (_dp != null) this._dp = _dp;
        if (_neg != null) this._neg = _neg;
        if (_trunc != null) this._trunc = _trunc;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_d", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 800) }, optional : false }, { name : "_nd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_dp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_neg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_trunc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_decimal(_d, _nd, _dp, _neg, _trunc);
    }
}

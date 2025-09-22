package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(go._internal.strconv.Strconv_t_decimalslice_static_extension.T_decimalSlice_static_extension) @:using(go._internal.strconv.Strconv_t_decimalslice_static_extension.T_decimalSlice_static_extension) class T_decimalSlice {
    public var _d : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _nd : go.GoInt = 0;
    public var _dp : go.GoInt = 0;
    public function new(?_d:go.Slice<go.GoUInt8>, ?_nd:go.GoInt, ?_dp:go.GoInt) {
        if (_d != null) this._d = _d;
        if (_nd != null) this._nd = _nd;
        if (_dp != null) this._dp = _dp;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_d", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_nd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_dp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_decimalSlice(_d, _nd, _dp);
    }
}

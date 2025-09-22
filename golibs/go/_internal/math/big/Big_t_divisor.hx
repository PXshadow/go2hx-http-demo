package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
@:structInit @:using(go._internal.math.big.Big_t_divisor_static_extension.T_divisor_static_extension) @:using(go._internal.math.big.Big_t_divisor_static_extension.T_divisor_static_extension) class T_divisor {
    public var _bbb : go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
    public var _nbits : go.GoInt = 0;
    public var _ndigits : go.GoInt = 0;
    public function new(?_bbb:go._internal.math.big.Big_t_nat.T_nat, ?_nbits:go.GoInt, ?_ndigits:go.GoInt) {
        if (_bbb != null) this._bbb = _bbb;
        if (_nbits != null) this._nbits = _nbits;
        if (_ndigits != null) this._ndigits = _ndigits;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_bbb", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat }, optional : false }, { name : "_nbits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_ndigits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_divisor(_bbb, _nbits, _ndigits);
    }
}

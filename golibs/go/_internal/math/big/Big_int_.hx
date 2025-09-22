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
@:structInit @:using(go._internal.math.big.Big_int__static_extension.Int__static_extension) @:using(go._internal.math.big.Big_int__static_extension.Int__static_extension) class Int_ {
    public var _neg : Bool = false;
    public var _abs : go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
    public function new(?_neg:Bool, ?_abs:go._internal.math.big.Big_t_nat.T_nat) {
        if (_neg != null) this._neg = _neg;
        if (_abs != null) this._abs = _abs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_neg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_abs", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat }, optional : false }])));
    public function __copy__() {
        return new Int_(_neg, _abs);
    }
}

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
@:structInit @:using(go._internal.math.big.Big_float__static_extension.Float__static_extension) @:using(go._internal.math.big.Big_float__static_extension.Float__static_extension) class Float_ {
    public var _prec : go.GoUInt32 = 0;
    public var _mode : go._internal.math.big.Big_roundingmode.RoundingMode = ((0 : go.GoUInt8) : go._internal.math.big.Big_roundingmode.RoundingMode);
    public var _acc : go._internal.math.big.Big_accuracy.Accuracy = ((0 : go.GoInt8) : go._internal.math.big.Big_accuracy.Accuracy);
    public var _form : go._internal.math.big.Big_t_form.T_form = ((0 : go.GoUInt8) : go._internal.math.big.Big_t_form.T_form);
    public var _neg : Bool = false;
    public var _mant : go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
    public var _exp : go.GoInt32 = 0;
    public function new(?_prec:go.GoUInt32, ?_mode:go._internal.math.big.Big_roundingmode.RoundingMode, ?_acc:go._internal.math.big.Big_accuracy.Accuracy, ?_form:go._internal.math.big.Big_t_form.T_form, ?_neg:Bool, ?_mant:go._internal.math.big.Big_t_nat.T_nat, ?_exp:go.GoInt32) {
        if (_prec != null) this._prec = _prec;
        if (_mode != null) this._mode = _mode;
        if (_acc != null) this._acc = _acc;
        if (_form != null) this._form = _form;
        if (_neg != null) this._neg = _neg;
        if (_mant != null) this._mant = _mant;
        if (_exp != null) this._exp = _exp;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_prec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_mode", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_roundingmodedotroundingmode.__type__godot_internaldotmathdotbigdotBig_roundingmodedotRoundingMode }, optional : false }, { name : "_acc", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_accuracydotaccuracy.__type__godot_internaldotmathdotbigdotBig_accuracydotAccuracy }, optional : false }, { name : "_form", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_formdott_form.__type__godot_internaldotmathdotbigdotBig_t_formdotT_form }, optional : false }, { name : "_neg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_mant", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat }, optional : false }, { name : "_exp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }])));
    public function __copy__() {
        return new Float_(_prec, _mode, _acc, _form, _neg, _mant, _exp);
    }
}

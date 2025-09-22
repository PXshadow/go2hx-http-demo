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
@:structInit @:using(go._internal.math.big.Big_rat_static_extension.Rat_static_extension) @:using(go._internal.math.big.Big_rat_static_extension.Rat_static_extension) class Rat {
    public var _a : go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
    public var _b : go._internal.math.big.Big_int_.Int_ = ({} : go._internal.math.big.Big_int_.Int_);
    public function new(?_a:go._internal.math.big.Big_int_.Int_, ?_b:go._internal.math.big.Big_int_.Int_) {
        if (_a != null) this._a = _a;
        if (_b != null) this._b = _b;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_a", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }, optional : false }, { name : "_b", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }, optional : false }])));
    public function __copy__() {
        return new Rat(_a, _b);
    }
}

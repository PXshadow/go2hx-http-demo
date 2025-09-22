package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.crypto.internal.bigmod.Bigmod_modulus_static_extension.Modulus_static_extension) @:using(go._internal.crypto.internal.bigmod.Bigmod_modulus_static_extension.Modulus_static_extension) class Modulus {
    public var _nat : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>);
    public var _leading : go.GoInt = 0;
    public var _m0inv : go.GoUInt = 0;
    public var _rr : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>);
    public function new(?_nat:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, ?_leading:go.GoInt, ?_m0inv:go.GoUInt, ?_rr:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>) {
        if (_nat != null) this._nat = _nat;
        if (_leading != null) this._leading = _leading;
        if (_m0inv != null) this._m0inv = _m0inv;
        if (_rr != null) this._rr = _rr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_nat", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_natdotnat.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_natdotNat }) }, optional : false }, { name : "_leading", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_m0inv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false }, { name : "_rr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_natdotnat.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_natdotNat }) }, optional : false }])));
    public function __copy__() {
        return new Modulus(_nat, _leading, _m0inv, _rr);
    }
}

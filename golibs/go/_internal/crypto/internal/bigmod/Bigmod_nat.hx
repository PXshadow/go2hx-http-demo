package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.crypto.internal.bigmod.Bigmod_nat_static_extension.Nat_static_extension) @:using(go._internal.crypto.internal.bigmod.Bigmod_nat_static_extension.Nat_static_extension) class Nat {
    public var _limbs : go.Slice<go.GoUInt> = (null : go.Slice<go.GoUInt>);
    public function new(?_limbs:go.Slice<go.GoUInt>) {
        if (_limbs != null) this._limbs = _limbs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_limbs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Nat(_limbs);
    }
}

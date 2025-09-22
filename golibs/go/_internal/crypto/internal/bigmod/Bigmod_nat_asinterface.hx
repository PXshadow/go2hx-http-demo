package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
class Nat_asInterface {
    @:keep
    public dynamic function expShort(_x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _e:go.GoUInt, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.expShort(_x, _e, _m);
    @:keep
    public dynamic function exp(_x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _e:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.exp(_x, _e, _m);
    @:keep
    public dynamic function mul(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.mul(_y, _m);
    @:keep
    public dynamic function _montgomeryMul(_a:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _b:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._montgomeryMul(_a, _b, _m);
    @:keep
    public dynamic function _montgomeryReduction(_m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._montgomeryReduction(_m);
    @:keep
    public dynamic function _montgomeryRepresentation(_m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._montgomeryRepresentation(_m);
    @:keep
    public dynamic function add(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.add(_y, _m);
    @:keep
    public dynamic function sub(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.sub(_y, _m);
    @:keep
    public dynamic function _maybeSubtractModulus(_always:go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):Void @:_0 __self__.value._maybeSubtractModulus(_always, _m);
    @:keep
    public dynamic function _resetFor(_m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._resetFor(_m);
    @:keep
    public dynamic function expandFor(_m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.expandFor(_m);
    @:keep
    public dynamic function mod(_x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.mod(_x, _m);
    @:keep
    public dynamic function _shiftIn(_y:go.GoUInt, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._shiftIn(_y, _m);
    @:keep
    public dynamic function _sub(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.GoUInt return @:_0 __self__.value._sub(_y);
    @:keep
    public dynamic function _add(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.GoUInt return @:_0 __self__.value._add(_y);
    @:keep
    public dynamic function _assign(_on:go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._assign(_on, _y);
    @:keep
    public dynamic function _cmpGeq(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice return @:_0 __self__.value._cmpGeq(_y);
    @:keep
    public dynamic function isZero():go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice return @:_0 __self__.value.isZero();
    @:keep
    public dynamic function equal(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice return @:_0 __self__.value.equal(_y);
    @:keep
    public dynamic function _setBytes(_b:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Error return @:_0 __self__.value._setBytes(_b, _m);
    @:keep
    public dynamic function setOverflowingBytes(_b:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):{ var _0 : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>; var _1 : go.Error; } return @:_0 __self__.value.setOverflowingBytes(_b, _m);
    @:keep
    public dynamic function setBytes(_b:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):{ var _0 : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>; var _1 : go.Error; } return @:_0 __self__.value.setBytes(_b, _m);
    @:keep
    public dynamic function bytes(_m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes(_m);
    @:keep
    public dynamic function _setBig(_n:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._setBig(_n);
    @:keep
    public dynamic function _set(_y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._set(_y);
    @:keep
    public dynamic function _reset(_n:go.GoInt):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._reset(_n);
    @:keep
    public dynamic function _expand(_n:go.GoInt):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value._expand(_n);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.bigmod.Bigmod_natpointer.NatPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

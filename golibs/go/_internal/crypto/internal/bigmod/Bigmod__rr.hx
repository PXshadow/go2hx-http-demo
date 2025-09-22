package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function _rr(_m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        var _rr = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().expandFor(_m);
        var _n = ((@:checkr _rr ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        (@:checkr _rr ?? throw "null pointer dereference")._limbs[(_n - (1 : go.GoInt) : go.GoInt)] = (1u32 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L326"
        {
            var _i = (_n - (1 : go.GoInt) : go.GoInt);
            while ((_i < ((2 : go.GoInt) * _n : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L327"
                _rr._shiftIn((0u32 : go.GoUInt), _m);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L329"
        return _rr;
    }

package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
function _decrypt(_priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _ciphertext:go.Slice<go.GoUInt8>, _check:Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L642"
        if ((((@:checkr _priv ?? throw "null pointer dereference").primes.length) <= (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L643"
            go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
        };
        var _err:go.Error = (null : go.Error), _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>), _c:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>), n:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>), _t0 = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L652"
        if (({
            final value = (@:checkr _priv ?? throw "null pointer dereference").precomputed._n;
            (value == null || (value : Dynamic).__nil__);
        })) {
            {
                var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig((@:checkr _priv ?? throw "null pointer dereference").publicKey.n);
                n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L654"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L655"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
            {
                var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().setBytes(_ciphertext, n);
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L658"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L659"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
            _m = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().exp(_c, (@:checkr _priv ?? throw "null pointer dereference").d.bytes(), n);
        } else {
            n = (@:checkr _priv ?? throw "null pointer dereference").precomputed._n;
            var __tv0 = (@:checkr _priv ?? throw "null pointer dereference").precomputed._p, __tv1 = (@:checkr _priv ?? throw "null pointer dereference").precomputed._q;
var q = __tv1, p = __tv0;
            var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().setBytes((@:checkr _priv ?? throw "null pointer dereference").precomputed.qinv.bytes(), p), qinv:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L666"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L667"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
            {
                var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().setBytes(_ciphertext, n);
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L670"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L671"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
            _m = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().exp(_t0.mod(_c, p), (@:checkr _priv ?? throw "null pointer dereference").precomputed.dp.bytes(), p);
            var _m2 = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().exp(_t0.mod(_c, q), (@:checkr _priv ?? throw "null pointer dereference").precomputed.dq.bytes(), q);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L679"
            _m.sub(_t0.mod(_m2, p), p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L681"
            _m.mul(qinv, p);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L683"
            _m.expandFor(n).mul(_t0.mod(q.nat(), n), n);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L685"
            _m.add(_m2.expandFor(n), n);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L688"
        if (_check) {
            var _c1 = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().expShort(_m, ((@:checkr _priv ?? throw "null pointer dereference").publicKey.e : go.GoUInt), n);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L690"
            if (_c1.equal(_c) != ((1u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L691"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errdecryption.errDecryption };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L695"
        return { _0 : _m.bytes(n), _1 : (null : go.Error) };
    }

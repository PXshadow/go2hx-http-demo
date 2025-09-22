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
function _encrypt(_pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>, _plaintext:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L479"
        go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
        var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig((@:checkr _pub ?? throw "null pointer dereference").n), n:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L486"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L487"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().setBytes(_plaintext, n), _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L490"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L491"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _e = ((@:checkr _pub ?? throw "null pointer dereference").e : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L495"
        return { _0 : go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().expShort(_m, _e, n).bytes(n), _1 : (null : go.Error) };
    }

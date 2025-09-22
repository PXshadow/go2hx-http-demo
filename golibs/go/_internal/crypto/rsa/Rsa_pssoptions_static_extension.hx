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
@:keep @:allow(go._internal.crypto.rsa.Rsa.PSSOptions_asInterface) class PSSOptions_static_extension {
    @:keep
    @:tdfield
    static public function _saltLength( _opts:go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>):go.GoInt {
        @:recv var _opts:go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions> = _opts;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L275"
        if (({
            final value = _opts;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L276"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L278"
        return (@:checkr _opts ?? throw "null pointer dereference").saltLength;
    }
    @:keep
    @:tdfield
    static public function hashFunc( _opts:go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>):go._internal.crypto.Crypto_hash.Hash {
        @:recv var _opts:go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions> = _opts;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L271"
        return (@:checkr _opts ?? throw "null pointer dereference").hash;
    }
}

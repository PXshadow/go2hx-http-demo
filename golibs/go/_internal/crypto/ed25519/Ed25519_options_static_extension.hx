package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.ed25519.Ed25519.Options_asInterface) class Options_static_extension {
    @:keep
    @:tdfield
    static public function hashFunc( _o:go.Ref<go._internal.crypto.ed25519.Ed25519_options.Options>):go._internal.crypto.Crypto_hash.Hash {
        @:recv var _o:go.Ref<go._internal.crypto.ed25519.Ed25519_options.Options> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L131"
        return (@:checkr _o ?? throw "null pointer dereference").hash;
    }
}

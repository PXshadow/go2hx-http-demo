package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function verify(_publicKey:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey, _message:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L262"
        return go._internal.crypto.ed25519.Ed25519__verify._verify(_publicKey, _message, _sig, (go.Go.str() : go.GoString)?.__copy__(), (go.Go.str() : go.GoString)?.__copy__());
    }

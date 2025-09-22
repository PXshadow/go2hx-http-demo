package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function newKeyFromSeed(_seed:go.Slice<go.GoUInt8>):go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey {
        var _privateKey = (new go.Slice<go.GoUInt8>((64 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L162"
        go._internal.crypto.ed25519.Ed25519__newkeyfromseed._newKeyFromSeed(_privateKey, _seed);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L163"
        return _privateKey;
    }

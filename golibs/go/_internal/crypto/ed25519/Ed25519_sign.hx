package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function sign(_privateKey:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey, _message:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        var _signature = (new go.Slice<go.GoUInt8>((64 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L190"
        go._internal.crypto.ed25519.Ed25519__sign._sign(_signature, _privateKey, _message, (go.Go.str() : go.GoString)?.__copy__(), (go.Go.str() : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L191"
        return _signature;
    }

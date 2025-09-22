package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
function generateKey(_rand:go._internal.io.Io_reader.Reader):{ var _0 : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey; var _1 : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L139"
        if (_rand == null) {
            _rand = go._internal.crypto.rand.Rand_reader.reader;
        };
        var _seed = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L144"
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _seed), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L145"
                return { _0 : null, _1 : null, _2 : _err };
            };
        };
        var _privateKey = (go._internal.crypto.ed25519.Ed25519_newkeyfromseed.newKeyFromSeed(_seed) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey);
        var _publicKey = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L150"
        _publicKey.__copyTo__((_privateKey.__slice__((32 : go.GoInt)) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/ed25519/ed25519.go#L152"
        return { _0 : _publicKey, _1 : _privateKey, _2 : (null : go.Error) };
    }

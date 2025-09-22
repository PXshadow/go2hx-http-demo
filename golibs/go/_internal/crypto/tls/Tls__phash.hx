package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
function _pHash(_result:go.Slice<go.GoUInt8>, _secret:go.Slice<go.GoUInt8>, _seed:go.Slice<go.GoUInt8>, _hash:() -> go._internal.hash.Hash_hash.Hash):Void {
        var _h = (go._internal.crypto.hmac.Hmac_new_.new_(_hash, _secret) : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L29"
        _h.write(_seed);
        var _a = _h.sum((null : go.Slice<go.GoUInt8>));
        var _j = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L33"
        while ((_j < (_result.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L34"
            _h.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L35"
            _h.write(_a);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L36"
            _h.write(_seed);
            var _b = _h.sum((null : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L38"
            (_result.__slice__(_j) : go.Slice<go.GoUInt8>).__copyTo__(_b);
            _j = (_j + ((_b.length)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L41"
            _h.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L42"
            _h.write(_a);
            _a = _h.sum((null : go.Slice<go.GoUInt8>));
        };
    }

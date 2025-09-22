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
function _tls10MAC(_h:go._internal.hash.Hash_hash.Hash, _out:go.Slice<go.GoUInt8>, _seq:go.Slice<go.GoUInt8>, _header:go.Slice<go.GoUInt8>, _data:go.Slice<go.GoUInt8>, _extra:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L585"
        _h.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L586"
        _h.write(_seq);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L587"
        _h.write(_header);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L588"
        _h.write(_data);
        var _res = _h.sum(_out);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L590"
        if (_extra != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L591"
            _h.write(_extra);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L593"
        return _res;
    }

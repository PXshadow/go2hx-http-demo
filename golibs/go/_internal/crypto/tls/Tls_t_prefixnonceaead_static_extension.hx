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
@:keep @:allow(go._internal.crypto.tls.Tls.T_prefixNonceAEAD_asInterface) class T_prefixNonceAEAD_static_extension {
    @:keep
    @:tdfield
    static public function open( _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD>, _out:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L464"
        ((@:checkr _f ?? throw "null pointer dereference")._nonce.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_nonce);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L465"
        return (@:checkr _f ?? throw "null pointer dereference")._aead.open(_out, ((@:checkr _f ?? throw "null pointer dereference")._nonce.__slice__(0) : go.Slice<go.GoUInt8>), _ciphertext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function seal( _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD>, _out:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L459"
        ((@:checkr _f ?? throw "null pointer dereference")._nonce.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_nonce);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L460"
        return (@:checkr _f ?? throw "null pointer dereference")._aead.seal(_out, ((@:checkr _f ?? throw "null pointer dereference")._nonce.__slice__(0) : go.Slice<go.GoUInt8>), _plaintext, _additionalData);
    }
    @:keep
    @:tdfield
    static public function _explicitNonceLen( _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD>):go.GoInt {
        @:recv var _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L456"
        return _f.nonceSize();
    }
    @:keep
    @:tdfield
    static public function overhead( _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD>):go.GoInt {
        @:recv var _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L455"
        return (@:checkr _f ?? throw "null pointer dereference")._aead.overhead();
    }
    @:keep
    @:tdfield
    static public function nonceSize( _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD>):go.GoInt {
        @:recv var _f:go.Ref<go._internal.crypto.tls.Tls_t_prefixnonceaead.T_prefixNonceAEAD> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L454"
        return (8 : go.GoInt);
    }
}

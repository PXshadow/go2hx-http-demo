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
function _aeadAESGCMTLS13(_key:go.Slice<go.GoUInt8>, _nonceMask:go.Slice<go.GoUInt8>):go._internal.crypto.tls.Tls_t_aead.T_aead {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L528"
        if ((_nonceMask.length) != ((12 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L529"
            throw new go.AnyInterface(("tls: internal error: wrong nonce length" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var __tmp__ = go._internal.crypto.aes.Aes_newcipher.newCipher(_key), _aes:go._internal.crypto.cipher.Cipher_block.Block = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L532"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L533"
            throw ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        var __tmp__ = go._internal.crypto.cipher.Cipher_newgcm.newGCM(_aes), _aead:go._internal.crypto.cipher.Cipher_aead.AEAD = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L536"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L537"
            throw ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        var _ret = (go.Go.setRef(({ _aead : _aead } : go._internal.crypto.tls.Tls_t_xornonceaead.T_xorNonceAEAD), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_xornonceaeaddott_xornonceaead.__type__godot_internaldotcryptodottlsdotTls_t_xornonceaeaddotT_xorNonceAEAD })) : go.Ref<go._internal.crypto.tls.Tls_t_xornonceaead.T_xorNonceAEAD>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L541"
        ((@:checkr _ret ?? throw "null pointer dereference")._nonceMask.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_nonceMask);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L542"
        return go.Go.asInterface(_ret, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_xornonceaeaddott_xornonceaead.__type__godot_internaldotcryptodottlsdotTls_t_xornonceaeaddotT_xorNonceAEAD }));
    }

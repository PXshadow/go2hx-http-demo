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
function _prfAndHashForVersion(_version:go.GoUInt16, _suite:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>):{ var _0 : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> Void; var _1 : go._internal.crypto.Crypto_hash.Hash; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L89"
        {
            final __value__ = _version;
            if (__value__ == ((769 : go.GoUInt16)) || __value__ == ((770 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L91"
                return { _0 : go._internal.crypto.tls.Tls__prf10._prf10, _1 : (0u32 : go._internal.crypto.Crypto_hash.Hash) };
            } else if (__value__ == ((771 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L93"
                if (((@:checkr _suite ?? throw "null pointer dereference")._flags & (8 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L94"
                    return { _0 : go._internal.crypto.tls.Tls__prf12._prf12(go._internal.crypto.sha512.Sha512_new384.new384), _1 : (6u32 : go._internal.crypto.Crypto_hash.Hash) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L96"
                return { _0 : go._internal.crypto.tls.Tls__prf12._prf12(go._internal.crypto.sha256.Sha256_new_.new_), _1 : (5u32 : go._internal.crypto.Crypto_hash.Hash) };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/prf.go#L98"
                throw new go.AnyInterface(("unknown version" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }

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
function _verifyHandshakeSignature(_sigType:go.GoUInt8, _pubkey:go._internal.crypto.Crypto_publickey.PublicKey, _hashFunc:go._internal.crypto.Crypto_hash.Hash, _signed:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L23"
        {
            final __value__ = _sigType;
            if (__value__ == ((227 : go.GoUInt8))) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_pubkey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>), _1 : false };
                }, _pubKey = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L26"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L27"
                    return go._internal.fmt.Fmt_errorf.errorf(("expected an ECDSA public key, got %T" : go.GoString), _pubkey);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L29"
                if (!go._internal.crypto.ecdsa.Ecdsa_verifyasn1.verifyASN1(_pubKey, _signed, _sig)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L30"
                    return go._internal.errors.Errors_new_.new_(("ECDSA verification failure" : go.GoString));
                };
            } else if (__value__ == ((228 : go.GoUInt8))) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_pubkey, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _1 : true };
                } catch(__exception__) {
                    { _0 : (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _1 : false };
                }, _pubKey = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L34"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L35"
                    return go._internal.fmt.Fmt_errorf.errorf(("expected an Ed25519 public key, got %T" : go.GoString), _pubkey);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L37"
                if (!go._internal.crypto.ed25519.Ed25519_verify.verify(_pubKey, _signed, _sig)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L38"
                    return go._internal.errors.Errors_new_.new_(("Ed25519 verification failure" : go.GoString));
                };
            } else if (__value__ == ((225 : go.GoUInt8))) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_pubkey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : false };
                }, _pubKey = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L42"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L43"
                    return go._internal.fmt.Fmt_errorf.errorf(("expected an RSA public key, got %T" : go.GoString), _pubkey);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L45"
                {
                    var _err = (go._internal.crypto.rsa.Rsa_verifypkcs1v15.verifyPKCS1v15(_pubKey, _hashFunc, _signed, _sig) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L46"
                        return _err;
                    };
                };
            } else if (__value__ == ((226 : go.GoUInt8))) {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_pubkey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : false };
                }, _pubKey = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L50"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L51"
                    return go._internal.fmt.Fmt_errorf.errorf(("expected an RSA public key, got %T" : go.GoString), _pubkey);
                };
                var _signOpts = (go.Go.setRef(({ saltLength : (-1 : go.GoInt) } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L54"
                {
                    var _err = (go._internal.crypto.rsa.Rsa_verifypss.verifyPSS(_pubKey, _hashFunc, _signed, _sig, _signOpts) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L55"
                        return _err;
                    };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L58"
                return go._internal.errors.Errors_new_.new_(("internal error: unknown signature type" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L60"
        return (null : go.Error);
    }

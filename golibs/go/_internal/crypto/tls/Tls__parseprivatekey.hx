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
function _parsePrivateKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.Crypto_privatekey.PrivateKey; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L340"
        {
            var __tmp__ = go._internal.crypto.x509.X509_parsepkcs1privatekey.parsePKCS1PrivateKey(_der), _key:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L341"
                return { _0 : new go.AnyInterface(go.Go.asInterface(_key, _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey }))), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L343"
        {
            var __tmp__ = go._internal.crypto.x509.X509_parsepkcs8privatekey.parsePKCS8PrivateKey(_der), _key:go.AnyInterface = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L344"
                {
                    final __type__ = _key;
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })) || go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey })) || go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey)) {
                        var _key:go.AnyInterface = __type__?.__underlying__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L346"
                        return { _0 : _key, _1 : (null : go.Error) };
                    } else {
                        var _key:go.AnyInterface = __type__?.__underlying__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L348"
                        return { _0 : (null : go._internal.crypto.Crypto_privatekey.PrivateKey), _1 : go._internal.errors.Errors_new_.new_(("tls: found unknown private key type in PKCS#8 wrapping" : go.GoString)) };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L351"
        {
            var __tmp__ = go._internal.crypto.x509.X509_parseecprivatekey.parseECPrivateKey(_der), _key:go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L352"
                return { _0 : new go.AnyInterface(go.Go.asInterface(_key, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey }))), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L355"
        return { _0 : (null : go._internal.crypto.Crypto_privatekey.PrivateKey), _1 : go._internal.errors.Errors_new_.new_(("tls: failed to parse private key" : go.GoString)) };
    }

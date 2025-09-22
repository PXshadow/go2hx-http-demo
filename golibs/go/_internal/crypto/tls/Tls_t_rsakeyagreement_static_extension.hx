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
@:keep @:allow(go._internal.crypto.tls.Tls.T_rsaKeyAgreement_asInterface) class T_rsaKeyAgreement_static_extension {
    @:keep
    @:tdfield
    static public function _generateClientKeyExchange( _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>; var _2 : go.Error; } {
        @:recv var _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement = _ka?.__copy__();
        var _preMasterSecret = (new go.Slice<go.GoUInt8>((48 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _preMasterSecret[(0 : go.GoInt)] = (((@:checkr _clientHello ?? throw "null pointer dereference")._vers >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8);
        _preMasterSecret[(1 : go.GoInt)] = ((@:checkr _clientHello ?? throw "null pointer dereference")._vers : go.GoUInt8);
        var __tmp__ = go._internal.io.Io_readfull.readFull(_config._rand(), (_preMasterSecret.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>)), __3:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L86"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L87"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : null, _2 : _err };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _cert ?? throw "null pointer dereference").publicKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : false };
        }, _rsaKey = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L91"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L92"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : null, _2 : go._internal.errors.Errors_new_.new_(("tls: server certificate contains incorrect key type for selected ciphersuite" : go.GoString)) };
        };
        var __tmp__ = go._internal.crypto.rsa.Rsa_encryptpkcs1v15.encryptPKCS1v15(_config._rand(), _rsaKey, _preMasterSecret), _encrypted:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L95"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L96"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : null, _2 : _err };
        };
        var _ckx = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_clientkeyexchangemsgdott_clientkeyexchangemsg.__type__godot_internaldotcryptodottlsdotTls_t_clientkeyexchangemsgdotT_clientKeyExchangeMsg })) : go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>);
        (@:checkr _ckx ?? throw "null pointer dereference")._ciphertext = (new go.Slice<go.GoUInt8>(((_encrypted.length) + (2 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        (@:checkr _ckx ?? throw "null pointer dereference")._ciphertext[(0 : go.GoInt)] = (((_encrypted.length) >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8);
        (@:checkr _ckx ?? throw "null pointer dereference")._ciphertext[(1 : go.GoInt)] = (_encrypted.length : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L102"
        ((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_encrypted);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L103"
        return { _0 : _preMasterSecret, _1 : _ckx, _2 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _processServerKeyExchange( _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _serverHello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>, _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _skx:go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>):go.Error {
        @:recv var _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement = _ka?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L78"
        return go._internal.errors.Errors_new_.new_(("tls: unexpected ServerKeyExchange" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function _processClientKeyExchange( _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _ckx:go.Ref<go._internal.crypto.tls.Tls_t_clientkeyexchangemsg.T_clientKeyExchangeMsg>, _version:go.GoUInt16):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement = _ka?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L50"
        if ((((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L51"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.tls.Tls__errclientkeyexchange._errClientKeyExchange };
        };
        var _ciphertextLen = ((((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext[(0 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) | ((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext[(1 : go.GoInt)] : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L54"
        if (_ciphertextLen != ((((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.length) - (2 : go.GoInt) : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L55"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.tls.Tls__errclientkeyexchange._errClientKeyExchange };
        };
        var _ciphertext = ((@:checkr _ckx ?? throw "null pointer dereference")._ciphertext.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_decrypterdotdecrypter.__type__godot_internaldotcryptodotCrypto_decrypterdotDecrypter) : go._internal.crypto.Crypto_decrypter.Decrypter), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_decrypter.Decrypter), _1 : false };
        }, _priv = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L60"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L61"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("tls: certificate private key does not implement crypto.Decrypter" : go.GoString)) };
        };
        var __tmp__ = _priv.decrypt(_config._rand(), _ciphertext, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(({ sessionKeyLen : (48 : go.GoInt) } : go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions.PKCS1v15DecryptOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pkcs1v15decryptoptionsdotpkcs1v15decryptoptions.__type__godot_internaldotcryptodotrsadotRsa_pkcs1v15decryptoptionsdotPKCS1v15DecryptOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions.PKCS1v15DecryptOptions>), _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pkcs1v15decryptoptionsdotpkcs1v15decryptoptions.__type__godot_internaldotcryptodotrsadotRsa_pkcs1v15decryptoptionsdotPKCS1v15DecryptOptions), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pkcs1v15decryptoptionsdotpkcs1v15decryptoptions.__type__godot_internaldotcryptodotrsadotRsa_pkcs1v15decryptoptionsdotPKCS1v15DecryptOptions })))), _preMasterSecret:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L65"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L66"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L74"
        return { _0 : _preMasterSecret, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _generateServerKeyExchange( _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _hello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_serverkeyexchangemsg.T_serverKeyExchangeMsg>; var _1 : go.Error; } {
        @:recv var _ka:go._internal.crypto.tls.Tls_t_rsakeyagreement.T_rsaKeyAgreement = _ka?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_agreement.go#L46"
        return { _0 : null, _1 : (null : go.Error) };
    }
}

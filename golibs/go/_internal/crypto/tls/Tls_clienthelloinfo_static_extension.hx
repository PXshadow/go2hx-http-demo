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
@:keep @:allow(go._internal.crypto.tls.Tls.ClientHelloInfo_asInterface) class ClientHelloInfo_static_extension {
    @:keep
    @:tdfield
    static public function supportsCertificate( _chi:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo>, _c:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>):go.Error {
        @:recv var _chi:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> = _chi;
        var _config = (@:checkr _chi ?? throw "null pointer dereference")._config;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1174"
        if (({
            final value = _config;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _config = (go.Go.setRef((new go._internal.crypto.tls.Tls_config.Config() : go._internal.crypto.tls.Tls_config.Config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })) : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
        };
        var __tmp__ = _config._mutualVersion(false, (@:checkr _chi ?? throw "null pointer dereference").supportedVersions), _vers:go.GoUInt16 = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1178"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1179"
            return go._internal.errors.Errors_new_.new_(("no mutually supported protocol versions" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1184"
        if ((@:checkr _chi ?? throw "null pointer dereference").serverName != ((go.Go.str() : go.GoString))) {
            var __tmp__ = _c._leaf(), _x509Cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1186"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1187"
                return go._internal.fmt.Fmt_errorf.errorf(("failed to parse certificate: %w" : go.GoString), ({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1189"
            {
                var _err = (_x509Cert.verifyHostname((@:checkr _chi ?? throw "null pointer dereference").serverName?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1190"
                    return go._internal.fmt.Fmt_errorf.errorf(("certificate is not valid for requested server name: %w" : go.GoString), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                };
            };
        };
        var _supportsRSAFallback = (function(_unsupported:go.Error):go.Error {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1200"
            if (_vers == ((772 : go.GoUInt16))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1201"
                return _unsupported;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1206"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert((@:checkr _c ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_decrypterdotdecrypter.__type__godot_internaldotcryptodotCrypto_decrypterdotDecrypter) : go._internal.crypto.Crypto_decrypter.Decrypter), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.crypto.Crypto_decrypter.Decrypter), _1 : false };
                }, _priv = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1207"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(_priv.public_(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : false };
                        }, __3 = __tmp__._0, _ok = __tmp__._1;
                        if (!_ok) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1208"
                            return _unsupported;
                        };
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1211"
                    return _unsupported;
                };
            };
            var _rsaCipherSuite = go._internal.crypto.tls.Tls__selectciphersuite._selectCipherSuite((@:checkr _chi ?? throw "null pointer dereference").cipherSuites, _config._cipherSuites(), function(_c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>):Bool {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1216"
                if (((@:checkr _c ?? throw "null pointer dereference")._flags & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1217"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1219"
                if (((_vers < (771 : go.GoUInt16) : Bool) && (((@:checkr _c ?? throw "null pointer dereference")._flags & (4 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1220"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1222"
                return true;
            });
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1224"
            if (({
                final value = _rsaCipherSuite;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1225"
                return _unsupported;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1227"
            return (null : go.Error);
        } : go.Error -> go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1232"
        if ((((@:checkr _chi ?? throw "null pointer dereference").signatureSchemes.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1233"
            {
                var __tmp__ = go._internal.crypto.tls.Tls__selectsignaturescheme._selectSignatureScheme(_vers, _c, (@:checkr _chi ?? throw "null pointer dereference").signatureSchemes), __3:go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1234"
                    return _supportsRSAFallback(_err);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1241"
        if (_vers == ((772 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1242"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1246"
        if (!go._internal.crypto.tls.Tls__supportsecdhe._supportsECDHE(_config, (@:checkr _chi ?? throw "null pointer dereference").supportedCurves, (@:checkr _chi ?? throw "null pointer dereference").supportedPoints)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1247"
            return _supportsRSAFallback(go._internal.errors.Errors_new_.new_(("client doesn\'t support ECDHE, can only use legacy RSA key exchange" : go.GoString)));
        };
        var _ecdsaCipherSuite:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1251"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert((@:checkr _c ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
            }, _priv = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1252"
                {
                    final __type__ = _priv.public_();
                    {
                        var __bool__ = true;
                        while (__bool__) {
                            __bool__ = false;
                            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                                var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                                var _curve:go._internal.crypto.tls.Tls_curveid.CurveID = ((0 : go.GoUInt16) : go._internal.crypto.tls.Tls_curveid.CurveID);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1255"
                                {
                                    final __value__ = (@:checkr _pub ?? throw "null pointer dereference").curve;
                                    if (({
                                        final __t__ = __value__;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }) == (({
                                        final __t__ = go._internal.crypto.elliptic.Elliptic_p256.p256();
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }))) {
                                        _curve = (23 : go._internal.crypto.tls.Tls_curveid.CurveID);
                                    } else if (({
                                        final __t__ = __value__;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }) == (({
                                        final __t__ = go._internal.crypto.elliptic.Elliptic_p384.p384();
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }))) {
                                        _curve = (24 : go._internal.crypto.tls.Tls_curveid.CurveID);
                                    } else if (({
                                        final __t__ = __value__;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }) == (({
                                        final __t__ = go._internal.crypto.elliptic.Elliptic_p521.p521();
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }))) {
                                        _curve = (25 : go._internal.crypto.tls.Tls_curveid.CurveID);
                                    } else {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1263"
                                        return _supportsRSAFallback(go._internal.crypto.tls.Tls__unsupportedcertificateerror._unsupportedCertificateError(_c));
                                    };
                                };
                                var _curveOk:Bool = false;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1266"
                                if ((@:checkr _chi ?? throw "null pointer dereference").supportedCurves != null) for (__3 => _c in (@:checkr _chi ?? throw "null pointer dereference").supportedCurves) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1267"
                                    if (((_c == _curve) && _config._supportsCurve(_c) : Bool)) {
                                        _curveOk = true;
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1269"
                                        break;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1272"
                                if (!_curveOk) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1273"
                                    return go._internal.errors.Errors_new_.new_(("client doesn\'t support certificate curve" : go.GoString));
                                };
                                _ecdsaCipherSuite = true;
                            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                                var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1277"
                                if (((_vers < (771 : go.GoUInt16) : Bool) || ((@:checkr _chi ?? throw "null pointer dereference").signatureSchemes.length == (0 : go.GoInt)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1278"
                                    return go._internal.errors.Errors_new_.new_(("connection doesn\'t support Ed25519" : go.GoString));
                                };
                                _ecdsaCipherSuite = true;
                            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                                var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                            } else {
                                var _pub:go._internal.crypto.Crypto_publickey.PublicKey = __type__?.__underlying__();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1283"
                                return _supportsRSAFallback(go._internal.crypto.tls.Tls__unsupportedcertificateerror._unsupportedCertificateError(_c));
                            };
                            break;
                        };
                    };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1286"
                return _supportsRSAFallback(go._internal.crypto.tls.Tls__unsupportedcertificateerror._unsupportedCertificateError(_c));
            };
        };
        var _cipherSuite = go._internal.crypto.tls.Tls__selectciphersuite._selectCipherSuite((@:checkr _chi ?? throw "null pointer dereference").cipherSuites, _config._cipherSuites(), function(_c:go.Ref<go._internal.crypto.tls.Tls_t_ciphersuite.T_cipherSuite>):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1293"
            if (((@:checkr _c ?? throw "null pointer dereference")._flags & (1 : go.GoInt) : go.GoInt) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1294"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1296"
            if (((@:checkr _c ?? throw "null pointer dereference")._flags & (2 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1297"
                if (!_ecdsaCipherSuite) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1298"
                    return false;
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1301"
                if (_ecdsaCipherSuite) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1302"
                    return false;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1305"
            if (((_vers < (771 : go.GoUInt16) : Bool) && (((@:checkr _c ?? throw "null pointer dereference")._flags & (4 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1306"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1308"
            return true;
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1310"
        if (({
            final value = _cipherSuite;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1311"
            return _supportsRSAFallback(go._internal.errors.Errors_new_.new_(("client doesn\'t support any cipher suites compatible with the certificate" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L1314"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function context( _c:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo>):go._internal.context.Context_context.Context {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/common.go#L460"
        return (@:checkr _c ?? throw "null pointer dereference")._ctx;
    }
}

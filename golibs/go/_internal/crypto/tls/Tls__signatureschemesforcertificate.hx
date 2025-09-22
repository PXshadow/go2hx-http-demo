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
function _signatureSchemesForCertificate(_version:go.GoUInt16, _cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>):go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
        }, _priv = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L175"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L176"
            return (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
        };
        var _sigAlgs:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> = (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L180"
        {
            final __type__ = _priv.public_();
            {
                var __bool__ = true;
                while (__bool__) {
                    __bool__ = false;
                    if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                        var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L182"
                        if (_version != ((772 : go.GoUInt16))) {
                            _sigAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(4, 4, ...[(1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (515 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L191"
                            break;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L193"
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
                                _sigAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(1, 1, ...[(1027 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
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
                                _sigAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(1, 1, ...[(1283 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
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
                                _sigAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(1, 1, ...[(1539 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                            } else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L201"
                                return (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                            };
                        };
                    } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                        var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                        var _size = (_pub.size() : go.GoInt);
                        _sigAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>((0 : go.GoInt).toBasic(), (go._internal.crypto.tls.Tls__rsasignatureschemes._rsaSignatureSchemes.length)).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L206"
                        if (go._internal.crypto.tls.Tls__rsasignatureschemes._rsaSignatureSchemes != null) for (__3 => _candidate in go._internal.crypto.tls.Tls__rsasignatureschemes._rsaSignatureSchemes) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L207"
                            if (((_size >= _candidate._minModulusBytes : Bool) && (_version <= _candidate._maxVersion : Bool) : Bool)) {
                                _sigAlgs = (_sigAlgs.__append__(_candidate._scheme) : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                            };
                        };
                    } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                        var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
                        _sigAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(1, 1, ...[(2055 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                    } else {
                        var _pub:go._internal.crypto.Crypto_publickey.PublicKey = __type__?.__underlying__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L214"
                        return (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                    };
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L217"
        if ((@:checkr _cert ?? throw "null pointer dereference").supportedSignatureAlgorithms != null) {
            var _filteredSigAlgs:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme> = (null : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L219"
            if (_sigAlgs != null) for (__3 => _sigAlg in _sigAlgs) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L220"
                if (go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm(_sigAlg, (@:checkr _cert ?? throw "null pointer dereference").supportedSignatureAlgorithms)) {
                    _filteredSigAlgs = (_filteredSigAlgs.__append__(_sigAlg) : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L224"
            return _filteredSigAlgs;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L226"
        return _sigAlgs;
    }

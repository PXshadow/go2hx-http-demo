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
function _unsupportedCertificateError(_cert:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L258"
        {
            final __type__ = (@:checkr _cert ?? throw "null pointer dereference").privateKey;
            if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey) || go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L260"
                return go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported certificate: private key is %T, expected *%T" : go.GoString), (@:checkr _cert ?? throw "null pointer dereference").privateKey, (@:checkr _cert ?? throw "null pointer dereference").privateKey);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L263"
                return go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported certificate: private key is *ed25519.PrivateKey, expected ed25519.PrivateKey" : go.GoString));
            };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _cert ?? throw "null pointer dereference").privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_signerdotsigner.__type__godot_internaldotcryptodotCrypto_signerdotSigner) : go._internal.crypto.Crypto_signer.Signer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.Crypto_signer.Signer), _1 : false };
        }, _signer = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L267"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L268"
            return go._internal.fmt.Fmt_errorf.errorf(("tls: certificate private key (%T) does not implement crypto.Signer" : go.GoString), (@:checkr _cert ?? throw "null pointer dereference").privateKey);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L272"
        {
            final __type__ = _signer.public_();
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L274"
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
                    }))) {} else if (({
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
                    }))) {} else if (({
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
                    }))) {} else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L279"
                        return go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported certificate curve (%s)" : go.GoString), new go.AnyInterface((@:checkr _pub ?? throw "null pointer dereference").curve.params().name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                    };
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L282"
                return go._internal.fmt.Fmt_errorf.errorf(("tls: certificate RSA key size too small for supported signature algorithms" : go.GoString));
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
            } else {
                var _pub:go._internal.crypto.Crypto_publickey.PublicKey = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L285"
                return go._internal.fmt.Fmt_errorf.errorf(("tls: unsupported certificate key (%T)" : go.GoString), _pub);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L288"
        if ((@:checkr _cert ?? throw "null pointer dereference").supportedSignatureAlgorithms != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L289"
            return go._internal.fmt.Fmt_errorf.errorf(("tls: peer doesn\'t support the certificate custom signature algorithms" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L292"
        return go._internal.fmt.Fmt_errorf.errorf(("tls: internal error: unsupported key (%T)" : go.GoString), (@:checkr _cert ?? throw "null pointer dereference").privateKey);
    }

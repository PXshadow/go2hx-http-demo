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
function x509KeyPair(_certPEMBlock:go.Slice<go.GoUInt8>, _keyPEMBlock:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.tls.Tls_certificate.Certificate; var _1 : go.Error; } {
        var _fail = (function(_err:go.Error):{ var _0 : go._internal.crypto.tls.Tls_certificate.Certificate; var _1 : go.Error; } {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L246"
            return { _0 : (new go._internal.crypto.tls.Tls_certificate.Certificate() : go._internal.crypto.tls.Tls_certificate.Certificate), _1 : _err };
        } : go.Error -> { var _0 : go._internal.crypto.tls.Tls_certificate.Certificate; var _1 : go.Error; });
        var _cert:go._internal.crypto.tls.Tls_certificate.Certificate = ({} : go._internal.crypto.tls.Tls_certificate.Certificate);
        var _skippedBlockTypes:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L250"
        while (true) {
            var _certDERBlock:go.Ref<go._internal.encoding.pem.Pem_block.Block> = (null : go.Ref<go._internal.encoding.pem.Pem_block.Block>);
            {
                var __tmp__ = go._internal.encoding.pem.Pem_decode.decode(_certPEMBlock);
                _certDERBlock = @:tmpset0 __tmp__._0;
                _certPEMBlock = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L253"
            if (({
                final value = _certDERBlock;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L254"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L256"
            if ((@:checkr _certDERBlock ?? throw "null pointer dereference").type == (("CERTIFICATE" : go.GoString))) {
                _cert.certificate = (_cert.certificate.__append__((@:checkr _certDERBlock ?? throw "null pointer dereference").bytes) : go.Slice<go.Slice<go.GoUInt8>>);
            } else {
                _skippedBlockTypes = (_skippedBlockTypes.__append__((@:checkr _certDERBlock ?? throw "null pointer dereference").type?.__copy__()) : go.Slice<go.GoString>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L263"
        if ((_cert.certificate.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L264"
            if ((_skippedBlockTypes.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L265"
                return _fail(go._internal.errors.Errors_new_.new_(("tls: failed to find any PEM data in certificate input" : go.GoString)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L267"
            if (((_skippedBlockTypes.length == (1 : go.GoInt)) && go._internal.strings.Strings_hassuffix.hasSuffix(_skippedBlockTypes[(0 : go.GoInt)]?.__copy__(), ("PRIVATE KEY" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L268"
                return _fail(go._internal.errors.Errors_new_.new_(("tls: failed to find certificate PEM data in certificate input, but did find a private key; PEM inputs may have been switched" : go.GoString)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L270"
            return _fail(go._internal.fmt.Fmt_errorf.errorf(("tls: failed to find \"CERTIFICATE\" PEM block in certificate input after skipping PEM blocks of the following types: %v" : go.GoString), new go.AnyInterface(_skippedBlockTypes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))));
        };
        _skippedBlockTypes = (_skippedBlockTypes.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoString>);
        var _keyDERBlock:go.Ref<go._internal.encoding.pem.Pem_block.Block> = (null : go.Ref<go._internal.encoding.pem.Pem_block.Block>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L275"
        while (true) {
            {
                var __tmp__ = go._internal.encoding.pem.Pem_decode.decode(_keyPEMBlock);
                _keyDERBlock = @:tmpset0 __tmp__._0;
                _keyPEMBlock = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L277"
            if (({
                final value = _keyDERBlock;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L278"
                if ((_skippedBlockTypes.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L279"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: failed to find any PEM data in key input" : go.GoString)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L281"
                if (((_skippedBlockTypes.length == (1 : go.GoInt)) && (_skippedBlockTypes[(0 : go.GoInt)] == ("CERTIFICATE" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L282"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: found a certificate rather than a key in the PEM for the private key" : go.GoString)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L284"
                return _fail(go._internal.fmt.Fmt_errorf.errorf(("tls: failed to find PEM block with type ending in \"PRIVATE KEY\" in key input after skipping PEM blocks of the following types: %v" : go.GoString), new go.AnyInterface(_skippedBlockTypes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L286"
            if ((((@:checkr _keyDERBlock ?? throw "null pointer dereference").type == ("PRIVATE KEY" : go.GoString)) || go._internal.strings.Strings_hassuffix.hasSuffix((@:checkr _keyDERBlock ?? throw "null pointer dereference").type?.__copy__(), (" PRIVATE KEY" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L287"
                break;
            };
            _skippedBlockTypes = (_skippedBlockTypes.__append__((@:checkr _keyDERBlock ?? throw "null pointer dereference").type?.__copy__()) : go.Slice<go.GoString>);
        };
        var __tmp__ = go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_cert.certificate[(0 : go.GoInt)]), _x509Cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L295"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L296"
            return _fail(_err);
        };
        {
            var __tmp__ = go._internal.crypto.tls.Tls__parseprivatekey._parsePrivateKey((@:checkr _keyDERBlock ?? throw "null pointer dereference").bytes);
            _cert.privateKey = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L300"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L301"
            return _fail(_err);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L304"
        {
            final __type__ = (@:checkr _x509Cert ?? throw "null pointer dereference").publicKey;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_cert.privateKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>), _1 : false };
                }, _priv = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L307"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L308"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: private key type does not match public key type" : go.GoString)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L310"
                if ((@:checkr _pub ?? throw "null pointer dereference").n.cmp((@:checkr _priv ?? throw "null pointer dereference").publicKey.n) != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L311"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: private key does not match public key" : go.GoString)));
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_cert.privateKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>), _1 : false };
                }, _priv = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L315"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L316"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: private key type does not match public key type" : go.GoString)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L318"
                if ((((@:checkr _pub ?? throw "null pointer dereference").x.cmp((@:checkr _priv ?? throw "null pointer dereference").publicKey.x) != (0 : go.GoInt)) || ((@:checkr _pub ?? throw "null pointer dereference").y.cmp((@:checkr _priv ?? throw "null pointer dereference").publicKey.y) != (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L319"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: private key does not match public key" : go.GoString)));
                };
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_cert.privateKey, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey), _1 : true };
                } catch(__exception__) {
                    { _0 : (new go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey(0, 0) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey), _1 : false };
                }, _priv = __tmp__._0, _ok = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L323"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L324"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: private key type does not match public key type" : go.GoString)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L326"
                if (!go._internal.bytes.Bytes_equal.equal((go.Go.typeAssert(_priv.public_(), _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _pub)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L327"
                    return _fail(go._internal.errors.Errors_new_.new_(("tls: private key does not match public key" : go.GoString)));
                };
            } else {
                var _pub:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L330"
                return _fail(go._internal.errors.Errors_new_.new_(("tls: unknown public key algorithm" : go.GoString)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L333"
        return { _0 : _cert?.__copy__(), _1 : (null : go.Error) };
    }

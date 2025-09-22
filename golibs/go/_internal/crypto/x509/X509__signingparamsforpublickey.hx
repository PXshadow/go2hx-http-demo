package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _signingParamsForPublicKey(_pub:go.AnyInterface, _requestedSigAlgo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm):{ var _0 : go._internal.crypto.Crypto_hash.Hash; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } {
        var _hashFunc = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash), _sigAlgo = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _err = (null : go.Error);
        var _pubType:go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1411"
        {
            final __type__ = _pub;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                _pubType = (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
                _hashFunc = (5u32 : go._internal.crypto.Crypto_hash.Hash);
                _sigAlgo.algorithm = go._internal.crypto.x509.X509__oidsignaturesha256withrsa._oidSignatureSHA256WithRSA;
                _sigAlgo.parameters = go._internal.encoding.asn1.Asn1_nullrawvalue.nullRawValue?.__copy__();
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                _pubType = (3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1421"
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
                        final __t__ = go._internal.crypto.elliptic.Elliptic_p224.p224();
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotellipticdotelliptic_curvedotcurve.__type__godot_internaldotcryptodotellipticdotElliptic_curvedotCurve)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) || ({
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
                        _hashFunc = (5u32 : go._internal.crypto.Crypto_hash.Hash);
                        _sigAlgo.algorithm = go._internal.crypto.x509.X509__oidsignatureecdsawithsha256._oidSignatureECDSAWithSHA256;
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
                        _hashFunc = (6u32 : go._internal.crypto.Crypto_hash.Hash);
                        _sigAlgo.algorithm = go._internal.crypto.x509.X509__oidsignatureecdsawithsha384._oidSignatureECDSAWithSHA384;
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
                        _hashFunc = (7u32 : go._internal.crypto.Crypto_hash.Hash);
                        _sigAlgo.algorithm = go._internal.crypto.x509.X509__oidsignatureecdsawithsha512._oidSignatureECDSAWithSHA512;
                    } else {
                        _err = go._internal.errors.Errors_new_.new_(("x509: unknown elliptic curve" : go.GoString));
                    };
                };
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
                _pubType = (4 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
                _sigAlgo.algorithm = go._internal.crypto.x509.X509__oidsignatureed25519._oidSignatureEd25519;
            } else {
                var _pub:go.AnyInterface = __type__?.__underlying__();
                _err = go._internal.errors.Errors_new_.new_(("x509: only RSA, ECDSA and Ed25519 keys supported" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1443"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1444"
            return { _0 : _hashFunc, _1 : _sigAlgo, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1447"
        if (_requestedSigAlgo == ((0 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1448"
            return { _0 : _hashFunc, _1 : _sigAlgo, _2 : _err };
        };
        var _found = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1452"
        if (go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails != null) for (__1 => _details in go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1453"
            if (_details._algo == (_requestedSigAlgo)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1454"
                if (_details._pubKeyAlgo != (_pubType)) {
                    _err = go._internal.errors.Errors_new_.new_(("x509: requested SignatureAlgorithm does not match private key type" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1456"
                    return { _0 : _hashFunc, _1 : _sigAlgo, _2 : _err };
                };
                {
                    final __tmp__0 = _details._oid;
                    final __tmp__1 = _details._hash;
                    _sigAlgo.algorithm = @:binopAssign __tmp__0;
                    _hashFunc = @:binopAssign __tmp__1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1459"
                if (((_hashFunc == (0u32 : go._internal.crypto.Crypto_hash.Hash)) && (_pubType != (4 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm)) : Bool)) {
                    _err = go._internal.errors.Errors_new_.new_(("x509: cannot sign with hash function requested" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1461"
                    return { _0 : _hashFunc, _1 : _sigAlgo, _2 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1463"
                if (_hashFunc == ((2u32 : go._internal.crypto.Crypto_hash.Hash))) {
                    _err = go._internal.errors.Errors_new_.new_(("x509: signing with MD5 is not supported" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1465"
                    return { _0 : _hashFunc, _1 : _sigAlgo, _2 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1467"
                if (_requestedSigAlgo._isRSAPSS()) {
                    _sigAlgo.parameters = (go._internal.crypto.x509.X509__hashtopssparameters._hashToPSSParameters[_hashFunc] ?? ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue))?.__copy__();
                };
                _found = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1471"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1475"
        if (!_found) {
            _err = go._internal.errors.Errors_new_.new_(("x509: unknown SignatureAlgorithm" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1479"
        return { _0 : _hashFunc, _1 : _sigAlgo, _2 : _err };
    }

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
function _checkSignature(_algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm, _signed:go.Slice<go.GoUInt8>, _signature:go.Slice<go.GoUInt8>, _publicKey:go._internal.crypto.Crypto_publickey.PublicKey, _allowSHA1:Bool):go.Error {
        var _err = (null : go.Error);
        var _hashType:go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
        var _pubKeyAlgo:go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm = ((0 : go.GoInt) : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L880"
        if (go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails != null) for (__1 => _details in go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L881"
            if (_details._algo == (_algo)) {
                _hashType = _details._hash;
                _pubKeyAlgo = _details._pubKeyAlgo;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L887"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _hashType;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (0u32 : go._internal.crypto.Crypto_hash.Hash)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L889"
                        if (_pubKeyAlgo != ((4 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L890"
                            return _err = go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm;
                        };
                        break;
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (2u32 : go._internal.crypto.Crypto_hash.Hash)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L893"
                        return _err = go.Go.asInterface((_algo : go._internal.crypto.x509.X509_insecurealgorithmerror.InsecureAlgorithmError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_insecurealgorithmerrordotinsecurealgorithmerror.__type__godot_internaldotcryptodotx509dotX509_insecurealgorithmerrordotInsecureAlgorithmError);
                        break;
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (3u32 : go._internal.crypto.Crypto_hash.Hash)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L896"
                        if (!_allowSHA1) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L897"
                            if (go._internal.crypto.x509.X509__x509sha1._x509sha1.value() != (("1" : go.GoString))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L898"
                                return _err = go.Go.asInterface((_algo : go._internal.crypto.x509.X509_insecurealgorithmerror.InsecureAlgorithmError), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_insecurealgorithmerrordotinsecurealgorithmerror.__type__godot_internaldotcryptodotx509dotX509_insecurealgorithmerrordotInsecureAlgorithmError);
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L900"
                            go._internal.crypto.x509.X509__x509sha1._x509sha1.incNonDefault();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L902"
                        @:fallthrough {
                            __switchIndex__ = 3;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L904"
                        if (!_hashType.available()) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L905"
                            return _err = go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm;
                        };
                        var _h = (_hashType.new_() : go._internal.hash.Hash_hash.Hash);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L908"
                        _h.write(_signed);
                        _signed = _h.sum((null : go.Slice<go.GoUInt8>));
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L912"
        {
            final __type__ = _publicKey;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L914"
                if (_pubKeyAlgo != ((1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L915"
                    return _err = go._internal.crypto.x509.X509__signaturepublickeyalgomismatcherror._signaturePublicKeyAlgoMismatchError(_pubKeyAlgo, new go.AnyInterface(go.Go.asInterface(_pub, _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L917"
                if (_algo._isRSAPSS()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L918"
                    return _err = go._internal.crypto.rsa.Rsa_verifypss.verifyPSS(_pub, _hashType, _signed, _signature, (go.Go.setRef(({ saltLength : (-1 : go.GoInt) } : go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_pssoptionsdotpssoptions.__type__godot_internaldotcryptodotrsadotRsa_pssoptionsdotPSSOptions })) : go.Ref<go._internal.crypto.rsa.Rsa_pssoptions.PSSOptions>));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L920"
                    return _err = go._internal.crypto.rsa.Rsa_verifypkcs1v15.verifyPKCS1v15(_pub, _hashType, _signed, _signature);
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L923"
                if (_pubKeyAlgo != ((3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L924"
                    return _err = go._internal.crypto.x509.X509__signaturepublickeyalgomismatcherror._signaturePublicKeyAlgoMismatchError(_pubKeyAlgo, new go.AnyInterface(go.Go.asInterface(_pub, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L926"
                if (!go._internal.crypto.ecdsa.Ecdsa_verifyasn1.verifyASN1(_pub, _signed, _signature)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L927"
                    return _err = go._internal.errors.Errors_new_.new_(("x509: ECDSA verification failure" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L929"
                return _err;
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L931"
                if (_pubKeyAlgo != ((4 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L932"
                    return _err = go._internal.crypto.x509.X509__signaturepublickeyalgomismatcherror._signaturePublicKeyAlgoMismatchError(_pubKeyAlgo, new go.AnyInterface(go.Go.asInterface(_pub, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L934"
                if (!go._internal.crypto.ed25519.Ed25519_verify.verify(_pub, _signed, _signature)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L935"
                    return _err = go._internal.errors.Errors_new_.new_(("x509: Ed25519 verification failure" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L937"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L939"
        return _err = go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm;
    }

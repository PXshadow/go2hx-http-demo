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
function marshalPKCS8PrivateKey(_key:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _privKey:go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8 = ({} : go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L104"
        {
            final __type__ = _key;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey }))) {
                var _k:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>) : __type__.__underlying__().value);
                _privKey.algo = ({ algorithm : go._internal.crypto.x509.X509__oidpublickeyrsa._oidPublicKeyRSA, parameters : go._internal.encoding.asn1.Asn1_nullrawvalue.nullRawValue?.__copy__() } : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
                _privKey.privateKey = go._internal.crypto.x509.X509_marshalpkcs1privatekey.marshalPKCS1PrivateKey(_k);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey }))) {
                var _k:go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>) : __type__.__underlying__().value);
                var __tmp__ = go._internal.crypto.x509.X509__oidfromnamedcurve._oidFromNamedCurve((@:checkr _k ?? throw "null pointer dereference").publicKey.curve), _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = __tmp__._0, _ok:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L114"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L115"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: unknown curve while marshaling to PKCS#8" : go.GoString)) };
                };
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_oid, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier))), _oidBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L118"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L119"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to marshal curve OID: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                };
                _privKey.algo = ({ algorithm : go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA, parameters : ({ fullBytes : _oidBytes } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue) } : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L127"
                {
                    {
                        var __tmp__ = go._internal.crypto.x509.X509__marshalecprivatekeywithoid._marshalECPrivateKeyWithOID(_k, null);
                        _privKey.privateKey = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L128"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to marshal EC private key while building PKCS#8: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                    };
                };
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey)) {
                var _k:go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey(0, 0) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey(0, 0) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey(0, 0) : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey) : __type__.__underlying__().value);
                _privKey.algo = ({ algorithm : go._internal.crypto.x509.X509__oidpublickeyed25519._oidPublicKeyEd25519 } : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
                var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_k.seed(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })))), _curvePrivateKey:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L136"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L137"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to marshal private key: %v" : go.GoString), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) };
                };
                _privKey.privateKey = _curvePrivateKey;
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdhdotEcdh_privatekeydotPrivateKey }))) {
                var _k:go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L142"
                if (({
                    final __t__ = _k.curve();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == (({
                    final __t__ = go._internal.crypto.ecdh.Ecdh_x25519.x25519();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_curvedotcurve.__type__godot_internaldotcryptodotecdhdotEcdh_curvedotCurve)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    _privKey.algo = ({ algorithm : go._internal.crypto.x509.X509__oidpublickeyx25519._oidPublicKeyX25519 } : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
                    var _err:go.Error = (null : go.Error);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L147"
                    {
                        {
                            var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(_k.bytes(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
                            _privKey.privateKey = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L148"
                            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: failed to marshal private key: %v" : go.GoString), ({
                                final __t__ = _err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            })) };
                        };
                    };
                } else {
                    var __tmp__ = go._internal.crypto.x509.X509__oidfromecdhcurve._oidFromECDHCurve(_k.curve()), _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = __tmp__._0, _ok:Bool = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L152"
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L153"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("x509: unknown curve while marshaling to PKCS#8" : go.GoString)) };
                    };
                    var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_oid, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier))), _oidBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L156"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L157"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to marshal curve OID: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                    };
                    _privKey.algo = ({ algorithm : go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA, parameters : ({ fullBytes : _oidBytes } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue) } : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L165"
                    {
                        {
                            var __tmp__ = go._internal.crypto.x509.X509__marshalecdhprivatekey._marshalECDHPrivateKey(_k);
                            _privKey.privateKey = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L166"
                            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to marshal EC private key while building PKCS#8: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                        };
                    };
                };
            } else {
                var _k:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L171"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: unknown key type while marshaling PKCS#8: %T" : go.GoString), _key) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L174"
        return go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_privKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8)));
    }

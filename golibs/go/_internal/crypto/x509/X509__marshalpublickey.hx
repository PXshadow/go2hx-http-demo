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
function _marshalPublicKey(_pub:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } {
        var _publicKeyBytes = (null : go.Slice<go.GoUInt8>), _publicKeyAlgorithm = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L85"
        {
            final __type__ = _pub;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>) : __type__.__underlying__().value);
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(({ n : (@:checkr _pub ?? throw "null pointer dereference").n, e : (@:checkr _pub ?? throw "null pointer dereference").e } : go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey)));
                    _publicKeyBytes = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L91"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L92"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : (new go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier() : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _2 : _err };
                        _publicKeyBytes = __tmp__._0;
                        _publicKeyAlgorithm = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                _publicKeyAlgorithm.algorithm = go._internal.crypto.x509.X509__oidpublickeyrsa._oidPublicKeyRSA;
                _publicKeyAlgorithm.parameters = go._internal.encoding.asn1.Asn1_nullrawvalue.nullRawValue?.__copy__();
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>) : __type__.__underlying__().value);
                var __tmp__ = go._internal.crypto.x509.X509__oidfromnamedcurve._oidFromNamedCurve((@:checkr _pub ?? throw "null pointer dereference").curve), _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = __tmp__._0, _ok:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L100"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L101"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : (new go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier() : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _2 : go._internal.errors.Errors_new_.new_(("x509: unsupported elliptic curve" : go.GoString)) };
                        _publicKeyBytes = __tmp__._0;
                        _publicKeyAlgorithm = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L103"
                if (!(@:checkr _pub ?? throw "null pointer dereference").curve.isOnCurve((@:checkr _pub ?? throw "null pointer dereference").x, (@:checkr _pub ?? throw "null pointer dereference").y)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L104"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : (new go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier() : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _2 : go._internal.errors.Errors_new_.new_(("x509: invalid elliptic curve public key" : go.GoString)) };
                        _publicKeyBytes = __tmp__._0;
                        _publicKeyAlgorithm = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                _publicKeyBytes = go._internal.crypto.elliptic.Elliptic_marshal.marshal((@:checkr _pub ?? throw "null pointer dereference").curve, (@:checkr _pub ?? throw "null pointer dereference").x, (@:checkr _pub ?? throw "null pointer dereference").y);
                _publicKeyAlgorithm.algorithm = go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA;
                var _paramBytes:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_oid, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier)));
                    _paramBytes = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L110"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L111"
                    return { _0 : _publicKeyBytes, _1 : _publicKeyAlgorithm, _2 : _err };
                };
                _publicKeyAlgorithm.parameters.fullBytes = _paramBytes;
            } else if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)) {
                var _pub:go._internal.crypto.ed25519.Ed25519_publickey.PublicKey = __type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__() == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : go.Go.fromAsInterfaceToValue(__type__ == null ? (new go._internal.crypto.ed25519.Ed25519_publickey.PublicKey(0, 0) : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey) : __type__.__underlying__().value);
                _publicKeyBytes = _pub;
                _publicKeyAlgorithm.algorithm = go._internal.crypto.x509.X509__oidpublickeyed25519._oidPublicKeyEd25519;
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_publickeydotpublickey.__type__godot_internaldotcryptodotecdhdotEcdh_publickeydotPublicKey }))) {
                var _pub:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> = __type__ == null ? (null : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>) : __type__.__underlying__().value);
                _publicKeyBytes = _pub.bytes();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L119"
                if (({
                    final __t__ = _pub.curve();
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
                    _publicKeyAlgorithm.algorithm = go._internal.crypto.x509.X509__oidpublickeyx25519._oidPublicKeyX25519;
                } else {
                    var __tmp__ = go._internal.crypto.x509.X509__oidfromecdhcurve._oidFromECDHCurve(_pub.curve()), _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier = __tmp__._0, _ok:Bool = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L123"
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L124"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : (new go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier() : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _2 : go._internal.errors.Errors_new_.new_(("x509: unsupported elliptic curve" : go.GoString)) };
                            _publicKeyBytes = __tmp__._0;
                            _publicKeyAlgorithm = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                    _publicKeyAlgorithm.algorithm = go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA;
                    var _paramBytes:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
                    {
                        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_oid, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier)));
                        _paramBytes = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L129"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L130"
                        return { _0 : _publicKeyBytes, _1 : _publicKeyAlgorithm, _2 : _err };
                    };
                    _publicKeyAlgorithm.parameters.fullBytes = _paramBytes;
                };
            } else {
                var _pub:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L135"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : (new go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier() : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier), _2 : go._internal.fmt.Fmt_errorf.errorf(("x509: unsupported public key type: %T" : go.GoString), _pub) };
                    _publicKeyBytes = __tmp__._0;
                    _publicKeyAlgorithm = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L138"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier; var _2 : go.Error; } = { _0 : _publicKeyBytes, _1 : _publicKeyAlgorithm?.__copy__(), _2 : (null : go.Error) };
            _publicKeyBytes = __tmp__._0;
            _publicKeyAlgorithm = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }

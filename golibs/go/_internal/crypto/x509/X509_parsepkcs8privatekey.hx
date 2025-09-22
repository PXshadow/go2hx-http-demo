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
function parsePKCS8PrivateKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.AnyInterface; var _1 : go.Error; } {
        var _key = (null : go.AnyInterface), _err = (null : go.Error);
        var _privKey:go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8 = ({} : go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L37"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_privKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8 })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8 })))), __1:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L38"
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey() : go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey })) : go.Ref<go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L39"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse private key (use ParseECPrivateKey instead for this key format)" : go.GoString)) };
                            _key = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L41"
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey() : go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey })))), __3:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L42"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse private key (use ParsePKCS1PrivateKey instead for this key format)" : go.GoString)) };
                            _key = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L44"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : _err };
                    _key = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L46"
        if (_privKey.algo.algorithm.equal(go._internal.crypto.x509.X509__oidpublickeyrsa._oidPublicKeyRSA)) {
            {
                var __tmp__ = go._internal.crypto.x509.X509_parsepkcs1privatekey.parsePKCS1PrivateKey(_privKey.privateKey);
                _key = new go.AnyInterface(go.Go.asInterface(@:tmpset0 __tmp__._0, _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L49"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L50"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to parse RSA private key embedded in PKCS#8: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                    _key = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L52"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : _key, _1 : (null : go.Error) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (_privKey.algo.algorithm.equal(go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA)) {
            var _bytes = _privKey.algo.parameters.fullBytes;
            var _namedCurveOID = (go.Go.setRef((new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L57"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_bytes, new go.AnyInterface(go.Go.asInterface(_namedCurveOID, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    _namedCurveOID = null;
                };
            };
            {
                var __tmp__ = go._internal.crypto.x509.X509__parseecprivatekey._parseECPrivateKey(_namedCurveOID, _privKey.privateKey);
                _key = new go.AnyInterface(go.Go.asInterface(@:tmpset0 __tmp__._0, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey })));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L61"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L62"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_((("x509: failed to parse EC private key embedded in PKCS#8: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                    _key = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L64"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : _key, _1 : (null : go.Error) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (_privKey.algo.algorithm.equal(go._internal.crypto.x509.X509__oidpublickeyed25519._oidPublicKeyEd25519)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L67"
            {
                var _l = (_privKey.algo.parameters.fullBytes.length : go.GoInt);
                if (_l != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L68"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid Ed25519 private key parameters" : go.GoString)) };
                        _key = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _curvePrivateKey:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L71"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_privKey.privateKey, new go.AnyInterface((go.Go.setRef(_curvePrivateKey, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L72"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: invalid Ed25519 private key: %v" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })) };
                        _key = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L74"
            {
                var _l = (_curvePrivateKey.length : go.GoInt);
                if (_l != ((32 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L75"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: invalid Ed25519 private key length: %d" : go.GoString), new go.AnyInterface(_l, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))) };
                        _key = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L77"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : new go.AnyInterface(go.Go.asInterface(go._internal.crypto.ed25519.Ed25519_newkeyfromseed.newKeyFromSeed(_curvePrivateKey), _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_privatekeydotprivatekey.__type__godot_internaldotcryptodoted25519dotEd25519_privatekeydotPrivateKey)), _1 : (null : go.Error) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (_privKey.algo.algorithm.equal(go._internal.crypto.x509.X509__oidpublickeyx25519._oidPublicKeyX25519)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L80"
            {
                var _l = (_privKey.algo.parameters.fullBytes.length : go.GoInt);
                if (_l != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L81"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid X25519 private key parameters" : go.GoString)) };
                        _key = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _curvePrivateKey:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L84"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_privKey.privateKey, new go.AnyInterface((go.Go.setRef(_curvePrivateKey, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L85"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: invalid X25519 private key: %v" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })) };
                        _key = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L87"
            return ({
                @:explicitConversion final __tmp__ = go._internal.crypto.ecdh.Ecdh_x25519.x25519().newPrivateKey(_curvePrivateKey);
                { _0 : new go.AnyInterface(go.Go.asInterface(__tmp__._0, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdhdotEcdh_privatekeydotPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdhdotEcdh_privatekeydotPrivateKey }))), _1 : __tmp__._1 };
            });
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs8.go#L90"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.AnyInterface; var _1 : go.Error; } = { _0 : (null : go.AnyInterface), _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: PKCS#8 wrapping contained private key with unknown algorithm: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_privKey.algo.algorithm, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier))) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
    }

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
function _parseECPrivateKey(_namedCurveOID:go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>, _der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } {
        var _key = (null : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>), _err = (null : go.Error);
        var _privKey:go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey = ({} : go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L86"
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_privKey, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey })) : go.Ref<go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey })))), __1:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L87"
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8() : go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8 })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8 })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L88"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse private key (use ParsePKCS8PrivateKey instead for this key format)" : go.GoString)) };
                            _key = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L90"
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey() : go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey })))), __3:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L91"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse private key (use ParsePKCS1PrivateKey instead for this key format)" : go.GoString)) };
                            _key = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L93"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_((("x509: failed to parse EC private key: " : go.GoString) + _err.error()?.__copy__() : go.GoString)?.__copy__()) };
                    _key = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L95"
        if (_privKey.version != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L96"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("x509: unknown EC private key version %d" : go.GoString), new go.AnyInterface(_privKey.version, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _curve:go._internal.crypto.elliptic.Elliptic_curve.Curve = (null : go._internal.crypto.elliptic.Elliptic_curve.Curve);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L100"
        if (({
            final value = _namedCurveOID;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            _curve = go._internal.crypto.x509.X509__namedcurvefromoid._namedCurveFromOID((_namedCurveOID : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier));
        } else {
            _curve = go._internal.crypto.x509.X509__namedcurvefromoid._namedCurveFromOID(_privKey.namedCurveOID);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L105"
        if (_curve == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L106"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: unknown elliptic curve" : go.GoString)) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _k = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).setBytes(_privKey.privateKey);
        var _curveOrder = _curve.params().n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L111"
        if ((_k.cmp(_curveOrder) >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L112"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid elliptic curve private key value" : go.GoString)) };
                _key = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _priv = (go.Go.setRef(({} : go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotecdsadotEcdsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>);
        (@:checkr _priv ?? throw "null pointer dereference").publicKey.curve = _curve;
        (@:checkr _priv ?? throw "null pointer dereference").d = _k;
        var _privateKey = (new go.Slice<go.GoUInt8>((((_curveOrder.bitLen() + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L122"
        while (((_privKey.privateKey.length) > (_privateKey.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L123"
            if (_privKey.privateKey[(0 : go.GoInt)] != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L124"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: invalid private key length" : go.GoString)) };
                    _key = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            _privKey.privateKey = (_privKey.privateKey.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L132"
        (_privateKey.__slice__(((_privateKey.length) - (_privKey.privateKey.length) : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_privKey.privateKey);
        {
            var __tmp__ = _curve.scalarBaseMult(_privateKey);
            (@:checkr _priv ?? throw "null pointer dereference").publicKey.x = @:tmpset0 __tmp__._0;
            (@:checkr _priv ?? throw "null pointer dereference").publicKey.y = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/sec1.go#L135"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } = { _0 : _priv, _1 : (null : go.Error) };
            _key = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }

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
function _parsePublicKey(_keyData:go.Ref<go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo>):{ var _0 : go.AnyInterface; var _1 : go.Error; } {
        var _oid = ((@:checkr _keyData ?? throw "null pointer dereference").algorithm.algorithm : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier);
        var _params = ((@:checkr _keyData ?? throw "null pointer dereference").algorithm.parameters?.__copy__() : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
        var _der = ((@:checkr _keyData ?? throw "null pointer dereference").publicKey.rightAlign() : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L221"
        if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyrsa._oidPublicKeyRSA)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L225"
            if (!go._internal.bytes.Bytes_equal.equal(_params.fullBytes, go._internal.encoding.asn1.Asn1_nullbytes.nullBytes)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L226"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: RSA key missing NULL parameters" : go.GoString)) };
            };
            var _p = (go.Go.setRef(({ n : (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>) } : go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L230"
            if (!_der.readASN1((go.Go.setRef(_der, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L231"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RSA public key" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L233"
            if (!_der.readASN1Integer(new go.AnyInterface(go.Go.asInterface((@:checkr _p ?? throw "null pointer dereference").n, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }))))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L234"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RSA modulus" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L236"
            if (!_der.readASN1Integer(new go.AnyInterface(go.Go.pointer((@:checkr _p ?? throw "null pointer dereference").e), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L237"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid RSA public exponent" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L240"
            if (((@:checkr _p ?? throw "null pointer dereference").n.sign() <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L241"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: RSA modulus is not a positive number" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L243"
            if (((@:checkr _p ?? throw "null pointer dereference").e <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L244"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: RSA public exponent is not a positive number" : go.GoString)) };
            };
            var _pub = (go.Go.setRef(({ e : (@:checkr _p ?? throw "null pointer dereference").e, n : (@:checkr _p ?? throw "null pointer dereference").n } : go._internal.crypto.rsa.Rsa_publickey.PublicKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L251"
            return { _0 : new go.AnyInterface(go.Go.asInterface(_pub, _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }))), _1 : (null : go.Error) };
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA)) {
            var _paramsDer = (_params.fullBytes : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            var _namedCurveOID = (go.Go.setRef((new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier })) : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L255"
            if (!_paramsDer.readASN1ObjectIdentifier(_namedCurveOID)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L256"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid ECDSA parameters" : go.GoString)) };
            };
            var _namedCurve = (go._internal.crypto.x509.X509__namedcurvefromoid._namedCurveFromOID((_namedCurveOID : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier)) : go._internal.crypto.elliptic.Elliptic_curve.Curve);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L259"
            if (_namedCurve == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L260"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: unsupported elliptic curve" : go.GoString)) };
            };
            var __tmp__ = go._internal.crypto.elliptic.Elliptic_unmarshal.unmarshal(_namedCurve, _der), _x:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._0, _y:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L263"
            if (({
                final value = _x;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L264"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: failed to unmarshal elliptic curve point" : go.GoString)) };
            };
            var _pub = (go.Go.setRef(({ curve : _namedCurve, x : _x, y : _y } : go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.ecdsa.Ecdsa_publickey.PublicKey>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L271"
            return { _0 : new go.AnyInterface(go.Go.asInterface(_pub, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdsadotecdsa_publickeydotpublickey.__type__godot_internaldotcryptodotecdsadotEcdsa_publickeydotPublicKey }))), _1 : (null : go.Error) };
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyed25519._oidPublicKeyEd25519)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L275"
            if ((_params.fullBytes.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L276"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: Ed25519 key encoded with illegal parameters" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L278"
            if ((_der.length) != ((32 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L279"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: wrong Ed25519 public key size" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L281"
            return { _0 : new go.AnyInterface(go.Go.asInterface((_der : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey), _internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodoted25519doted25519_publickeydotpublickey.__type__godot_internaldotcryptodoted25519dotEd25519_publickeydotPublicKey)), _1 : (null : go.Error) };
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyx25519._oidPublicKeyX25519)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L285"
            if ((_params.fullBytes.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L286"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: X25519 key encoded with illegal parameters" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L288"
            return ({
                @:explicitConversion final __tmp__ = go._internal.crypto.ecdh.Ecdh_x25519.x25519().newPublicKey(_der);
                { _0 : new go.AnyInterface(go.Go.asInterface(__tmp__._0, _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_publickeydotpublickey.__type__godot_internaldotcryptodotecdhdotEcdh_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotecdhdotecdh_publickeydotpublickey.__type__godot_internaldotcryptodotecdhdotEcdh_publickeydotPublicKey }))), _1 : __tmp__._1 };
            });
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeydsa._oidPublicKeyDSA)) {
            var _y = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L291"
            if (!_der.readASN1Integer(new go.AnyInterface(go.Go.asInterface(_y, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }))))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L292"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid DSA public key" : go.GoString)) };
            };
            var _pub = (go.Go.setRef(({ y : _y, parameters : ({ p : (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), q : (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), g : (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>) } : go._internal.crypto.dsa.Dsa_parameters.Parameters) } : go._internal.crypto.dsa.Dsa_publickey.PublicKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdsadotdsa_publickeydotpublickey.__type__godot_internaldotcryptodotdsadotDsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.dsa.Dsa_publickey.PublicKey>);
            var _paramsDer = (_params.fullBytes : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L303"
            if ((((!_paramsDer.readASN1((go.Go.setRef(_paramsDer, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_string_dotstring_.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_string_dotString_ })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>), (48 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag)) || !_paramsDer.readASN1Integer(new go.AnyInterface(go.Go.asInterface((@:checkr _pub ?? throw "null pointer dereference").parameters.p, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })))) : Bool) || !_paramsDer.readASN1Integer(new go.AnyInterface(go.Go.asInterface((@:checkr _pub ?? throw "null pointer dereference").parameters.q, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })))) : Bool) || !_paramsDer.readASN1Integer(new go.AnyInterface(go.Go.asInterface((@:checkr _pub ?? throw "null pointer dereference").parameters.g, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })))) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L307"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: invalid DSA parameters" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L309"
            if ((((((@:checkr _pub ?? throw "null pointer dereference").y.sign() <= (0 : go.GoInt) : Bool) || ((@:checkr _pub ?? throw "null pointer dereference").parameters.p.sign() <= (0 : go.GoInt) : Bool) : Bool) || ((@:checkr _pub ?? throw "null pointer dereference").parameters.q.sign() <= (0 : go.GoInt) : Bool) : Bool) || ((@:checkr _pub ?? throw "null pointer dereference").parameters.g.sign() <= (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L311"
                return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: zero or negative DSA parameter" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L313"
            return { _0 : new go.AnyInterface(go.Go.asInterface(_pub, _internal.gotype.Gotype___type__godot_internaldotcryptodotdsadotdsa_publickeydotpublickey.__type__godot_internaldotcryptodotdsadotDsa_publickeydotPublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdsadotdsa_publickeydotpublickey.__type__godot_internaldotcryptodotdsadotDsa_publickeydotPublicKey }))), _1 : (null : go.Error) };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L315"
            return { _0 : (null : go.AnyInterface), _1 : go._internal.errors.Errors_new_.new_(("x509: unknown public key algorithm" : go.GoString)) };
        };
    }

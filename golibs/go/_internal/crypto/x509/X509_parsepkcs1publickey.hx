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
function parsePKCS1PublicKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>; var _1 : go.Error; } {
        var _pub:go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey = ({} : go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey);
        var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_pub, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs1publickey.T_pkcs1PublicKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1publickeydott_pkcs1publickey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1publickeydotT_pkcs1PublicKey })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L141"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L142"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo() : go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })) : go.Ref<go._internal.crypto.x509.X509_t_publickeyinfo.T_publicKeyInfo>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_publickeyinfodott_publickeyinfo.__type__godot_internaldotcryptodotx509dotX509_t_publickeyinfodotT_publicKeyInfo })))), __1:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L143"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse public key (use ParsePKIXPublicKey instead for this key format)" : go.GoString)) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L145"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L147"
        if (((_rest.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L148"
            return { _0 : null, _1 : go.Go.asInterface(({ msg : ("trailing data" : go.GoString) } : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L151"
        if (((_pub.n.sign() <= (0 : go.GoInt) : Bool) || (_pub.e <= (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L152"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: public key contains zero or negative value" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L154"
        if ((_pub.e > (2147483647 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L155"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: public key contains large public exponent" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L158"
        return { _0 : (go.Go.setRef(({ e : _pub.e, n : _pub.n } : go._internal.crypto.rsa.Rsa_publickey.PublicKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey })) : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>), _1 : (null : go.Error) };
    }

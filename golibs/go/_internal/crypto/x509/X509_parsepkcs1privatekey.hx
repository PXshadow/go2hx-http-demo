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
function parsePKCS1PrivateKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>; var _1 : go.Error; } {
        var _priv:go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey = ({} : go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey);
        var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef(_priv, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey })))), _rest:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L50"
        if (((_rest.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L51"
            return { _0 : null, _1 : go.Go.asInterface(({ msg : ("trailing data" : go.GoString) } : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L53"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L54"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey() : go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey })) : go.Ref<go._internal.crypto.x509.X509_t_ecprivatekey.T_ecPrivateKey>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_ecprivatekeydott_ecprivatekey.__type__godot_internaldotcryptodotx509dotX509_t_ecprivatekeydotT_ecPrivateKey })))), __1:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L55"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse private key (use ParseECPrivateKey instead for this key format)" : go.GoString)) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L57"
            {
                var __tmp__ = go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_der, new go.AnyInterface(go.Go.asInterface((go.Go.setRef((new go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8() : go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8 })) : go.Ref<go._internal.crypto.x509.X509_t_pkcs8.T_pkcs8>), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs8dott_pkcs8.__type__godot_internaldotcryptodotx509dotX509_t_pkcs8dotT_pkcs8 })))), __2:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L58"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: failed to parse private key (use ParsePKCS8PrivateKey instead for this key format)" : go.GoString)) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L60"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L63"
        if ((_priv.version > (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L64"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: unsupported private key version" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L67"
        if (((((_priv.n.sign() <= (0 : go.GoInt) : Bool) || (_priv.d.sign() <= (0 : go.GoInt) : Bool) : Bool) || (_priv.p.sign() <= (0 : go.GoInt) : Bool) : Bool) || (_priv.q.sign() <= (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L68"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: private key contains zero or negative value" : go.GoString)) };
        };
        var _key = (go.Go.setRef(({} : go._internal.crypto.rsa.Rsa_privatekey.PrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>);
        (@:checkr _key ?? throw "null pointer dereference").publicKey = ({ e : _priv.e, n : _priv.n } : go._internal.crypto.rsa.Rsa_publickey.PublicKey);
        (@:checkr _key ?? throw "null pointer dereference").d = _priv.d;
        (@:checkr _key ?? throw "null pointer dereference").primes = (new go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>(((2 : go.GoInt) + (_priv.additionalPrimes.length) : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>);
        (@:checkr _key ?? throw "null pointer dereference").primes[(0 : go.GoInt)] = _priv.p;
        (@:checkr _key ?? throw "null pointer dereference").primes[(1 : go.GoInt)] = _priv.q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L81"
        if (_priv.additionalPrimes != null) for (_i => _a in _priv.additionalPrimes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L82"
            if ((_a.prime.sign() <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L83"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("x509: private key contains zero or negative prime" : go.GoString)) };
            };
            (@:checkr _key ?? throw "null pointer dereference").primes[(_i + (2 : go.GoInt) : go.GoInt)] = _a.prime;
        };
        _err = _key.validate();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L91"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L92"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L94"
        _key.precompute();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L96"
        return { _0 : _key, _1 : (null : go.Error) };
    }

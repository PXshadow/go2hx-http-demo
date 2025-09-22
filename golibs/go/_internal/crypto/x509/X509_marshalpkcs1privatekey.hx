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
function marshalPKCS1PrivateKey(_key:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L105"
        _key.precompute();
        var _version = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L108"
        if ((((@:checkr _key ?? throw "null pointer dereference").primes.length) > (2 : go.GoInt) : Bool)) {
            _version = (1 : go.GoInt);
        };
        var _priv = ({ version : _version, n : (@:checkr _key ?? throw "null pointer dereference").publicKey.n, e : (@:checkr _key ?? throw "null pointer dereference").publicKey.e, d : (@:checkr _key ?? throw "null pointer dereference").d, p : (@:checkr _key ?? throw "null pointer dereference").primes[(0 : go.GoInt)], q : (@:checkr _key ?? throw "null pointer dereference").primes[(1 : go.GoInt)], dp : (@:checkr _key ?? throw "null pointer dereference").precomputed.dp, dq : (@:checkr _key ?? throw "null pointer dereference").precomputed.dq, qinv : (@:checkr _key ?? throw "null pointer dereference").precomputed.qinv } : go._internal.crypto.x509.X509_t_pkcs1privatekey.T_pkcs1PrivateKey);
        _priv.additionalPrimes = (new go.Slice<go._internal.crypto.x509.X509_t_pkcs1additionalrsaprime.T_pkcs1AdditionalRSAPrime>(((@:checkr _key ?? throw "null pointer dereference").precomputed.cRTValues.length : go.GoInt).toBasic(), 0, ...[for (i in 0 ... (((@:checkr _key ?? throw "null pointer dereference").precomputed.cRTValues.length : go.GoInt).toBasic() > 0 ? ((@:checkr _key ?? throw "null pointer dereference").precomputed.cRTValues.length : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.x509.X509_t_pkcs1additionalrsaprime.T_pkcs1AdditionalRSAPrime)]) : go.Slice<go._internal.crypto.x509.X509_t_pkcs1additionalrsaprime.T_pkcs1AdditionalRSAPrime>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L125"
        if ((@:checkr _key ?? throw "null pointer dereference").precomputed.cRTValues != null) for (_i => _values in (@:checkr _key ?? throw "null pointer dereference").precomputed.cRTValues) {
            _priv.additionalPrimes[(_i : go.GoInt)].prime = (@:checkr _key ?? throw "null pointer dereference").primes[((2 : go.GoInt) + _i : go.GoInt)];
            _priv.additionalPrimes[(_i : go.GoInt)].exp = _values.exp;
            _priv.additionalPrimes[(_i : go.GoInt)].coeff = _values.coeff;
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(new go.AnyInterface(go.Go.asInterface(_priv, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t_pkcs1privatekeydott_pkcs1privatekey.__type__godot_internaldotcryptodotx509dotX509_t_pkcs1privatekeydotT_pkcs1PrivateKey))), _b:go.Slice<go.GoUInt8> = __tmp__._0, __1:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkcs1.go#L132"
        return _b;
    }

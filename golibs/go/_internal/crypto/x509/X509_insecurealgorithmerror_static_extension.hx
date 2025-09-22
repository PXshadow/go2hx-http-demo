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
@:keep @:allow(go._internal.crypto.x509.X509.InsecureAlgorithmError_asInterface) class InsecureAlgorithmError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.crypto.x509.X509_insecurealgorithmerror.InsecureAlgorithmError):go.GoString {
        @:recv var _e:go._internal.crypto.x509.X509_insecurealgorithmerror.InsecureAlgorithmError = _e;
        var _override:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L792"
        if ((((_e : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm) == (3 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm)) || ((_e : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm) == (9 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm)) : Bool)) {
            _override = (" (temporarily override with GODEBUG=x509sha1=1)" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L795"
        return (go._internal.fmt.Fmt_sprintf.sprintf(("x509: cannot verify signature: insecure algorithm %v" : go.GoString), new go.AnyInterface(go.Go.asInterface((_e : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_signaturealgorithmdotsignaturealgorithm.__type__godot_internaldotcryptodotx509dotX509_signaturealgorithmdotSignatureAlgorithm), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_signaturealgorithmdotsignaturealgorithm.__type__godot_internaldotcryptodotx509dotX509_signaturealgorithmdotSignatureAlgorithm))) + _override?.__copy__() : go.GoString)?.__copy__();
    }
}

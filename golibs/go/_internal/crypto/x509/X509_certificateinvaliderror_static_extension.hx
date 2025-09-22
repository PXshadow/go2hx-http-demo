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
@:keep @:allow(go._internal.crypto.x509.X509.CertificateInvalidError_asInterface) class CertificateInvalidError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError):go.GoString {
        @:recv var _e:go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L70"
        {
            final __value__ = _e.reason;
            if (__value__ == ((0 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L72"
                return ("x509: certificate is not authorized to sign other certificates" : go.GoString);
            } else if (__value__ == ((1 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L74"
                return (("x509: certificate has expired or is not yet valid: " : go.GoString) + _e.detail?.__copy__() : go.GoString)?.__copy__();
            } else if (__value__ == ((2 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L76"
                return (("x509: a root or intermediate certificate is not authorized to sign for this name: " : go.GoString) + _e.detail?.__copy__() : go.GoString)?.__copy__();
            } else if (__value__ == ((9 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L78"
                return (("x509: a root or intermediate certificate is not authorized for an extended key usage: " : go.GoString) + _e.detail?.__copy__() : go.GoString)?.__copy__();
            } else if (__value__ == ((3 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L80"
                return ("x509: too many intermediates for path length constraint" : go.GoString);
            } else if (__value__ == ((4 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L82"
                return ("x509: certificate specifies an incompatible key usage" : go.GoString);
            } else if (__value__ == ((5 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L84"
                return ("x509: issuer name does not match subject from issuing certificate" : go.GoString);
            } else if (__value__ == ((6 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L86"
                return ("x509: issuer has name constraints but leaf doesn\'t have a SAN extension" : go.GoString);
            } else if (__value__ == ((7 : go._internal.crypto.x509.X509_invalidreason.InvalidReason))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L88"
                return (("x509: issuer has name constraints but leaf contains unknown or unconstrained name: " : go.GoString) + _e.detail?.__copy__() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L90"
        return ("x509: unknown error" : go.GoString);
    }
}

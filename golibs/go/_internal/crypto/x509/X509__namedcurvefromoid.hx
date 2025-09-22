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
function _namedCurveFromOID(_oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):go._internal.crypto.elliptic.Elliptic_curve.Curve {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L528"
        if (_oid.equal(go._internal.crypto.x509.X509__oidnamedcurvep224._oidNamedCurveP224)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L530"
            return go._internal.crypto.elliptic.Elliptic_p224.p224();
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidnamedcurvep256._oidNamedCurveP256)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L532"
            return go._internal.crypto.elliptic.Elliptic_p256.p256();
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidnamedcurvep384._oidNamedCurveP384)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L534"
            return go._internal.crypto.elliptic.Elliptic_p384.p384();
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidnamedcurvep521._oidNamedCurveP521)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L536"
            return go._internal.crypto.elliptic.Elliptic_p521.p521();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L538"
        return (null : go._internal.crypto.elliptic.Elliptic_curve.Curve);
    }

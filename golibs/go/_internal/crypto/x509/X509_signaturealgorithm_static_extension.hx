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
@:keep @:allow(go._internal.crypto.x509.X509.SignatureAlgorithm_asInterface) class SignatureAlgorithm_static_extension {
    @:keep
    @:tdfield
    static public function string( _algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm):go.GoString {
        @:recv var _algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm = _algo;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L245"
        if (go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails != null) for (__1 => _details in go._internal.crypto.x509.X509__signaturealgorithmdetails._signatureAlgorithmDetails) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L246"
            if (_details._algo == (_algo)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L247"
                return _details._name?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L250"
        return go._internal.strconv.Strconv_itoa.itoa((_algo : go.GoInt))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _isRSAPSS( _algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm):Bool {
        @:recv var _algo:go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm = _algo;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L236"
        {
            final __value__ = _algo;
            if (__value__ == ((13 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm)) || __value__ == ((14 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm)) || __value__ == ((15 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L238"
                return true;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L240"
                return false;
            };
        };
    }
}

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
@:keep @:allow(go._internal.crypto.x509.X509.SystemRootsError_asInterface) class SystemRootsError_static_extension {
    @:keep
    @:tdfield
    static public function unwrap( _se:go._internal.crypto.x509.X509_systemrootserror.SystemRootsError):go.Error {
        @:recv var _se:go._internal.crypto.x509.X509_systemrootserror.SystemRootsError = _se?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L169"
        return _se.err;
    }
    @:keep
    @:tdfield
    static public function error( _se:go._internal.crypto.x509.X509_systemrootserror.SystemRootsError):go.GoString {
        @:recv var _se:go._internal.crypto.x509.X509_systemrootserror.SystemRootsError = _se?.__copy__();
        var _msg = (("x509: failed to load system roots and no roots provided" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L163"
        if (_se.err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L164"
            return ((_msg + ("; " : go.GoString)?.__copy__() : go.GoString) + _se.err.error()?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L166"
        return _msg?.__copy__();
    }
}

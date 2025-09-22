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
@:keep @:allow(go._internal.crypto.x509.X509.HostnameError_asInterface) class HostnameError_static_extension {
    @:keep
    @:tdfield
    static public function error( _h:go._internal.crypto.x509.X509_hostnameerror.HostnameError):go.GoString {
        @:recv var _h:go._internal.crypto.x509.X509_hostnameerror.HostnameError = _h?.__copy__();
        var _c = _h.certificate;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L103"
        if ((!_c._hasSANExtension() && go._internal.crypto.x509.X509__matchhostnames._matchHostnames((@:checkr _c ?? throw "null pointer dereference").subject.commonName?.__copy__(), _h.host?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L104"
            return ("x509: certificate relies on legacy Common Name field, use SANs instead" : go.GoString);
        };
        var _valid:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L108"
        {
            var _ip = (go._internal.net.Net_parseip.parseIP(_h.host?.__copy__()) : go._internal.net.Net_ip.IP);
            if (_ip != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L110"
                if (((@:checkr _c ?? throw "null pointer dereference").iPAddresses.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L111"
                    return ((("x509: cannot validate certificate for " : go.GoString) + _h.host?.__copy__() : go.GoString) + (" because it doesn\'t contain any IP SANs" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L113"
                if ((@:checkr _c ?? throw "null pointer dereference").iPAddresses != null) for (__1 => _san in (@:checkr _c ?? throw "null pointer dereference").iPAddresses) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L114"
                    if (((_valid.length) > (0 : go.GoInt) : Bool)) {
                        _valid = (_valid + ((", " : go.GoString))?.__copy__() : go.GoString);
                    };
                    _valid = (_valid + ((_san.string() : go.GoString))?.__copy__() : go.GoString);
                };
            } else {
                _valid = go._internal.strings.Strings_join.join((@:checkr _c ?? throw "null pointer dereference").dNSNames, (", " : go.GoString))?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L123"
        if ((_valid.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L124"
            return (("x509: certificate is not valid for any names, but wanted to match " : go.GoString) + _h.host?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L126"
        return (((("x509: certificate is valid for " : go.GoString) + _valid?.__copy__() : go.GoString) + (", not " : go.GoString)?.__copy__() : go.GoString) + _h.host?.__copy__() : go.GoString)?.__copy__();
    }
}

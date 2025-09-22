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
function _matchHostnames(_pattern:go.GoString, _host:go.GoString):Bool {
        _pattern = go._internal.crypto.x509.X509__tolowercaseascii._toLowerCaseASCII(_pattern?.__copy__())?.__copy__();
        _host = go._internal.crypto.x509.X509__tolowercaseascii._toLowerCaseASCII(go._internal.strings.Strings_trimsuffix.trimSuffix(_host?.__copy__(), ("." : go.GoString))?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1020"
        if (((_pattern.length == (0 : go.GoInt)) || (_host.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1021"
            return false;
        };
        var _patternParts = go._internal.strings.Strings_split.split(_pattern?.__copy__(), ("." : go.GoString));
        var _hostParts = go._internal.strings.Strings_split.split(_host?.__copy__(), ("." : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1027"
        if ((_patternParts.length) != ((_hostParts.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1028"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1031"
        if (_patternParts != null) for (_i => _patternPart in _patternParts) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1032"
            if (((_i == (0 : go.GoInt)) && (_patternPart == ("*" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1033"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1035"
            if (_patternPart != (_hostParts[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1036"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1040"
        return true;
    }

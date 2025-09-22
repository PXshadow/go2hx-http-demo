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
function _validHostname(_host:go.GoString, _isPattern:Bool):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L966"
        if (!_isPattern) {
            _host = go._internal.strings.Strings_trimsuffix.trimSuffix(_host?.__copy__(), ("." : go.GoString))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L969"
        if ((_host.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L970"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L973"
        if (go._internal.strings.Strings_split.split(_host?.__copy__(), ("." : go.GoString)) != null) for (_i => _part in go._internal.strings.Strings_split.split(_host?.__copy__(), ("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L974"
            if (_part == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L976"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L978"
            if (((_isPattern && _i == ((0 : go.GoInt)) : Bool) && (_part == ("*" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L982"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L984"
            if (_part != null) for (_j => _c in _part) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L985"
                if ((((97 : go.GoInt32) <= _c : Bool) && (_c <= (122 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L986"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L988"
                if ((((48 : go.GoInt32) <= _c : Bool) && (_c <= (57 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L989"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L991"
                if ((((65 : go.GoInt32) <= _c : Bool) && (_c <= (90 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L992"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L994"
                if (((_c == (45 : go.GoInt32)) && (_j != (0 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L995"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L997"
                if (_c == ((95 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1000"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1002"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1006"
        return true;
    }

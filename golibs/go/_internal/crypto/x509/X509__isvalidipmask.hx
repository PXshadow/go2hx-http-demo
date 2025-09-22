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
function _isValidIPMask(_mask:go.Slice<go.GoUInt8>):Bool {
        var _seenZero = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L462"
        if (_mask != null) for (__1 => _b in _mask) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L463"
            if (_seenZero) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L464"
                if (_b != ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L465"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L468"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L471"
            {
                final __value__ = _b;
                if (__value__ == ((0 : go.GoUInt8)) || __value__ == ((128 : go.GoUInt8)) || __value__ == ((192 : go.GoUInt8)) || __value__ == ((224 : go.GoUInt8)) || __value__ == ((240 : go.GoUInt8)) || __value__ == ((248 : go.GoUInt8)) || __value__ == ((252 : go.GoUInt8)) || __value__ == ((254 : go.GoUInt8))) {
                    _seenZero = true;
                } else if (__value__ == ((255 : go.GoUInt8))) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L476"
                    return false;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L480"
        return true;
    }

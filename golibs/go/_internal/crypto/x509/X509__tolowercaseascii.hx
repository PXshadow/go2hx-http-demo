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
function _toLowerCaseASCII(_in:go.GoString):go.GoString {
        var _isAlreadyLowerCase = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1049"
        if (_in != null) for (__1 => _c in _in) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1050"
            if (_c == ((65533 : go.GoInt32))) {
                _isAlreadyLowerCase = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1054"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1056"
            if ((((65 : go.GoInt32) <= _c : Bool) && (_c <= (90 : go.GoInt32) : Bool) : Bool)) {
                _isAlreadyLowerCase = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1058"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1062"
        if (_isAlreadyLowerCase) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1063"
            return _in?.__copy__();
        };
        var _out = (_in : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1067"
        if (_out != null) for (_i => _c in _out) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1068"
            if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool)) {
                _out[(_i : go.GoInt)] = (_out[(_i : go.GoInt)] + ((32 : go.GoUInt8)) : go.GoUInt8);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1072"
        return (_out : go.GoString)?.__copy__();
    }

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
function _asn1BitLength(_bitString:go.Slice<go.GoUInt8>):go.GoInt {
        var _bitLen = ((_bitString.length) * (8 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1005"
        if (_bitString != null) for (_i => _ in _bitString) {
            var _b = (_bitString[(((_bitString.length) - _i : go.GoInt) - (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1008"
            {
                var _bit = ((0u32 : go.GoUInt) : go.GoUInt);
                while ((_bit < (8u32 : go.GoUInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1009"
                    if ((((_b >> _bit : go.GoUInt8)) & (1 : go.GoUInt8) : go.GoUInt8) == ((1 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1010"
                        return _bitLen;
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1012"
                    _bitLen--;
                    _bit++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1016"
        return (0 : go.GoInt);
    }

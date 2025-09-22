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
function _isPrintable(_b:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L35"
        return (((((((((((((97 : go.GoUInt8) <= _b : Bool) && (_b <= (122 : go.GoUInt8) : Bool) : Bool) || (((65 : go.GoUInt8) <= _b : Bool) && (_b <= (90 : go.GoUInt8) : Bool) : Bool) : Bool) || (((48 : go.GoUInt8) <= _b : Bool) && (_b <= (57 : go.GoUInt8) : Bool) : Bool) : Bool) || (((39 : go.GoUInt8) <= _b : Bool) && (_b <= (41 : go.GoUInt8) : Bool) : Bool) : Bool) || (((43 : go.GoUInt8) <= _b : Bool) && (_b <= (47 : go.GoUInt8) : Bool) : Bool) : Bool) || _b == ((32 : go.GoUInt8)) : Bool) || _b == ((58 : go.GoUInt8)) : Bool) || _b == ((61 : go.GoUInt8)) : Bool) || _b == ((63 : go.GoUInt8)) : Bool) || _b == ((42 : go.GoUInt8)) : Bool) || (_b == (38 : go.GoUInt8)) : Bool);
    }

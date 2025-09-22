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
function _reverseBitsInAByte(_in:go.GoUInt8):go.GoUInt8 {
        var _b1 = ((_in >> (4i64 : go.GoUInt64) : go.GoUInt8) | (_in << (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoUInt8);
        var _b2 = (((_b1 >> (2i64 : go.GoUInt64) : go.GoUInt8) & (51 : go.GoUInt8) : go.GoUInt8) | ((_b1 << (2i64 : go.GoUInt64) : go.GoUInt8) & (204 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
        var _b3 = (((_b2 >> (1i64 : go.GoUInt64) : go.GoUInt8) & (85 : go.GoUInt8) : go.GoUInt8) | ((_b2 << (1i64 : go.GoUInt64) : go.GoUInt8) & (170 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L996"
        return _b3;
    }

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
function _matchExactly(_hostA:go.GoString, _hostB:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1010"
        if ((((_hostA == ((go.Go.str() : go.GoString)) || _hostA == (("." : go.GoString)) : Bool) || _hostB == ((go.Go.str() : go.GoString)) : Bool) || (_hostB == ("." : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1011"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L1013"
        return go._internal.crypto.x509.X509__tolowercaseascii._toLowerCaseASCII(_hostA?.__copy__()) == (go._internal.crypto.x509.X509__tolowercaseascii._toLowerCaseASCII(_hostB?.__copy__()));
    }

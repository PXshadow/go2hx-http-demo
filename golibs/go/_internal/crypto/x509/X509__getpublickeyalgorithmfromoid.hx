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
function _getPublicKeyAlgorithmFromOID(_oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L491"
        if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyrsa._oidPublicKeyRSA)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L493"
            return (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeydsa._oidPublicKeyDSA)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L495"
            return (2 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyecdsa._oidPublicKeyECDSA)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L497"
            return (3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
        } else if (_oid.equal(go._internal.crypto.x509.X509__oidpublickeyed25519._oidPublicKeyEd25519)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L499"
            return (4 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L501"
        return (0 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm);
    }

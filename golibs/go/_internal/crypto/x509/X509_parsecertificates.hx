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
function parseCertificates(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>; var _1 : go.Error; } {
        var _certs:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>> = (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L999"
        while (((_der.length) > (0 : go.GoInt) : Bool)) {
            var __tmp__ = go._internal.crypto.x509.X509__parsecertificate._parseCertificate(_der), _cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1001"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1002"
                return { _0 : (null : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>), _1 : _err };
            };
            _certs = (_certs.__append__(_cert) : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>);
            _der = (_der.__slice__(((@:checkr _cert ?? throw "null pointer dereference").raw.length)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/parser.go#L1007"
        return { _0 : _certs, _1 : (null : go.Error) };
    }

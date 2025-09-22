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
function _buildCSRExtensions(_template:go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>):{ var _0 : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>; var _1 : go.Error; } {
        var _ret:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1381"
        if (((((((((@:checkr _template ?? throw "null pointer dereference").dNSNames.length) > (0 : go.GoInt) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").emailAddresses.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").iPAddresses.length) > (0 : go.GoInt) : Bool) : Bool) || (((@:checkr _template ?? throw "null pointer dereference").uRIs.length) > (0 : go.GoInt) : Bool) : Bool)) && !go._internal.crypto.x509.X509__oidinextensions._oidInExtensions(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName, (@:checkr _template ?? throw "null pointer dereference").extraExtensions) : Bool)) {
            var __tmp__ = go._internal.crypto.x509.X509__marshalsans._marshalSANs((@:checkr _template ?? throw "null pointer dereference").dNSNames, (@:checkr _template ?? throw "null pointer dereference").emailAddresses, (@:checkr _template ?? throw "null pointer dereference").iPAddresses, (@:checkr _template ?? throw "null pointer dereference").uRIs), _sanBytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1384"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1385"
                return { _0 : (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : _err };
            };
            _ret = (_ret.__append__(({ id : go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName, value : _sanBytes } : go._internal.crypto.x509.pkix.Pkix_extension.Extension)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/x509.go#L1394"
        return { _0 : (_ret.__append__(...((@:checkr _template ?? throw "null pointer dereference").extraExtensions : Array<go._internal.crypto.x509.pkix.Pkix_extension.Extension>)) : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>), _1 : (null : go.Error) };
    }

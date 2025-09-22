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
function _alreadyInChain(_candidate:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _chain:go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>):Bool {
        {};
        var _candidateSAN:go.Ref<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Ref<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L856"
        if ((@:checkr _candidate ?? throw "null pointer dereference").extensions != null) for (__1 => _ext in (@:checkr _candidate ?? throw "null pointer dereference").extensions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L857"
            if (_ext.id.equal(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName)) {
                _candidateSAN = (go.Go.setRef(_ext, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L859"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L863"
        if (_chain != null) for (__2 => _cert in _chain) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L864"
            if (!go._internal.bytes.Bytes_equal.equal((@:checkr _candidate ?? throw "null pointer dereference").rawSubject, (@:checkr _cert ?? throw "null pointer dereference").rawSubject)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L865"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L867"
            if (!(go.Go.typeAssert((@:checkr _candidate ?? throw "null pointer dereference").publicKey, _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_t__alreadyinchain___localname___pubkeyequal_27559dott__alreadyinchain___localname___pubkeyequal_27559.__type__godot_internaldotcryptodotx509dotX509_t__alreadyinchain___localname___pubkeyequal_27559dotT__alreadyInChain___localname___pubKeyEqual_27559) : go._internal.crypto.x509.X509_t__alreadyinchain___localname___pubkeyequal_27559.T__alreadyInChain___localname___pubKeyEqual_27559).equal((@:checkr _cert ?? throw "null pointer dereference").publicKey)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L868"
                continue;
            };
            var _certSAN:go.Ref<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Ref<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L871"
            if ((@:checkr _cert ?? throw "null pointer dereference").extensions != null) for (__3 => _ext in (@:checkr _cert ?? throw "null pointer dereference").extensions) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L872"
                if (_ext.id.equal(go._internal.crypto.x509.X509__oidextensionsubjectaltname._oidExtensionSubjectAltName)) {
                    _certSAN = (go.Go.setRef(_ext, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension })) : go.Ref<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L874"
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L877"
            if ((({
                final value = _candidateSAN;
                (value == null || (value : Dynamic).__nil__);
            }) && ({
                final value = _certSAN;
                (value == null || (value : Dynamic).__nil__);
            }) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L878"
                return true;
            } else if ((({
                final value = _candidateSAN;
                (value == null || (value : Dynamic).__nil__);
            }) || ({
                final value = _certSAN;
                (value == null || (value : Dynamic).__nil__);
            }) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L880"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L882"
            if (go._internal.bytes.Bytes_equal.equal((@:checkr _candidateSAN ?? throw "null pointer dereference").value, (@:checkr _certSAN ?? throw "null pointer dereference").value)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L883"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/verify.go#L886"
        return false;
    }

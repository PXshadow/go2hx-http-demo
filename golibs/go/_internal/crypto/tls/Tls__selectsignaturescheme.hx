package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
function _selectSignatureScheme(_vers:go.GoUInt16, _c:go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>, _peerAlgs:go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>):{ var _0 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme; var _1 : go.Error; } {
        var _supportedAlgs = go._internal.crypto.tls.Tls__signatureschemesforcertificate._signatureSchemesForCertificate(_vers, _c);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L234"
        if ((_supportedAlgs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L235"
            return { _0 : (0 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), _1 : go._internal.crypto.tls.Tls__unsupportedcertificateerror._unsupportedCertificateError(_c) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L237"
        if (((_peerAlgs.length == (0 : go.GoInt)) && (_vers == (771 : go.GoUInt16)) : Bool)) {
            _peerAlgs = (new go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>(2, 2, ...[(513 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), (515 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme)]).__setNumber32__() : go.Slice<go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L244"
        if (_peerAlgs != null) for (__3 => _preferredAlg in _peerAlgs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L245"
            if ((go._internal.crypto.tls.Tls__needfips._needFIPS() && !go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm(_preferredAlg, go._internal.crypto.tls.Tls__fipssupportedsignaturealgorithms._fipsSupportedSignatureAlgorithms) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L246"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L248"
            if (go._internal.crypto.tls.Tls__issupportedsignaturealgorithm._isSupportedSignatureAlgorithm(_preferredAlg, _supportedAlgs)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L249"
                return { _0 : _preferredAlg, _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/auth.go#L252"
        return { _0 : (0 : go._internal.crypto.tls.Tls_signaturescheme.SignatureScheme), _1 : go._internal.errors.Errors_new_.new_(("tls: peer doesn\'t support any of the certificate\'s signature algorithms" : go.GoString)) };
    }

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
function _supportsECDHE(_c:go.Ref<go._internal.crypto.tls.Tls_config.Config>, _supportedCurves:go.Slice<go._internal.crypto.tls.Tls_curveid.CurveID>, _supportedPoints:go.Slice<go.GoUInt8>):Bool {
        var _supportsCurve = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L318"
        if (_supportedCurves != null) for (__3 => _curve in _supportedCurves) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L319"
            if (_c._supportsCurve(_curve)) {
                _supportsCurve = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L321"
                break;
            };
        };
        var _supportsPointFormat = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L326"
        if (_supportedPoints != null) for (__4 => _pointFormat in _supportedPoints) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L327"
            if (_pointFormat == ((0 : go.GoUInt8))) {
                _supportsPointFormat = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L329"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L336"
        if ((_supportedPoints.length) == ((0 : go.GoInt))) {
            _supportsPointFormat = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L340"
        return (_supportsCurve && _supportsPointFormat : Bool);
    }

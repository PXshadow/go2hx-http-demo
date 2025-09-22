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
function _curveForCurveID(_id:go._internal.crypto.tls.Tls_curveid.CurveID):{ var _0 : go._internal.crypto.ecdh.Ecdh_curve.Curve; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L132"
        {
            final __value__ = _id;
            if (__value__ == ((29 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L134"
                return { _0 : go._internal.crypto.ecdh.Ecdh_x25519.x25519(), _1 : true };
            } else if (__value__ == ((23 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L136"
                return { _0 : go._internal.crypto.ecdh.Ecdh_p256.p256(), _1 : true };
            } else if (__value__ == ((24 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L138"
                return { _0 : go._internal.crypto.ecdh.Ecdh_p384.p384(), _1 : true };
            } else if (__value__ == ((25 : go._internal.crypto.tls.Tls_curveid.CurveID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L140"
                return { _0 : go._internal.crypto.ecdh.Ecdh_p521.p521(), _1 : true };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/key_schedule.go#L142"
                return { _0 : (null : go._internal.crypto.ecdh.Ecdh_curve.Curve), _1 : false };
            };
        };
    }

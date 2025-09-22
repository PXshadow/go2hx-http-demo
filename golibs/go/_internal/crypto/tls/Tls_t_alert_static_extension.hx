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
@:keep @:allow(go._internal.crypto.tls.Tls.T_alert_asInterface) class T_alert_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.crypto.tls.Tls_t_alert.T_alert):go.GoString {
        @:recv var _e:go._internal.crypto.tls.Tls_t_alert.T_alert = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/alert.go#L108"
        return (_e.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function string( _e:go._internal.crypto.tls.Tls_t_alert.T_alert):go.GoString {
        @:recv var _e:go._internal.crypto.tls.Tls_t_alert.T_alert = _e;
        var __tmp__ = (go._internal.crypto.tls.Tls__alerttext._alertText != null && go._internal.crypto.tls.Tls__alerttext._alertText.__exists__(_e) ? { _0 : go._internal.crypto.tls.Tls__alerttext._alertText[_e], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _s:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/alert.go#L101"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/alert.go#L102"
            return (("tls: " : go.GoString) + _s?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/alert.go#L104"
        return ((("tls: alert(" : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_e : go.GoInt))?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
}

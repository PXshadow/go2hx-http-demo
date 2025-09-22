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
@:keep @:allow(go._internal.crypto.tls.Tls.T_permanentError_asInterface) class T_permanentError_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError>):Bool {
        @:recv var _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L192"
        return false;
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError>):Bool {
        @:recv var _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L191"
        return (@:checkr _e ?? throw "null pointer dereference")._err.timeout();
    }
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError>):go.Error {
        @:recv var _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L190"
        return (@:checkr _e ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.crypto.tls.Tls_t_permanenterror.T_permanentError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L189"
        return (@:checkr _e ?? throw "null pointer dereference")._err.error()?.__copy__();
    }
}

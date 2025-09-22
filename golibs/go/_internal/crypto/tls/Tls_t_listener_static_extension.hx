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
@:keep @:allow(go._internal.crypto.tls.Tls.T_listener_asInterface) class T_listener_static_extension {
    @:keep
    @:tdfield
    static public function accept( _l:go.Ref<go._internal.crypto.tls.Tls_t_listener.T_listener>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.crypto.tls.Tls_t_listener.T_listener> = _l;
        var __tmp__ = (@:checkr _l ?? throw "null pointer dereference").listener.accept(), _c:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L67"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L68"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L70"
        return { _0 : go.Go.asInterface(go._internal.crypto.tls.Tls_server.server(_c, (@:checkr _l ?? throw "null pointer dereference")._config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })), _1 : (null : go.Error) };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.crypto.tls.Tls_t_listener.T_listener):go.Error return @:_5 __self__.close();
    @:embedded
    @:embeddededffieldsffun
    public static function addr( __self__:go._internal.crypto.tls.Tls_t_listener.T_listener):go._internal.net.Net_addr.Addr return @:_5 __self__.addr();
}

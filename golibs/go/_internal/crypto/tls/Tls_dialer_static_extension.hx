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
@:keep @:allow(go._internal.crypto.tls.Tls.Dialer_asInterface) class Dialer_static_extension {
    @:keep
    @:tdfield
    static public function dialContext( _d:go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer> = _d;
        var __tmp__ = go._internal.crypto.tls.Tls__dial._dial(_ctx, _d._netDialer(), _network?.__copy__(), _addr?.__copy__(), (@:checkr _d ?? throw "null pointer dereference").config), _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L218"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L220"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L222"
        return { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _netDialer( _d:go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer>):go.Ref<go._internal.net.Net_dialer.Dialer> {
        @:recv var _d:go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L201"
        if (({
            final value = (@:checkr _d ?? throw "null pointer dereference").netDialer;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L202"
            return (@:checkr _d ?? throw "null pointer dereference").netDialer;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L204"
        return (go.Go.setRef(({} : go._internal.net.Net_dialer.Dialer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_dialerdotdialer.__type__godot_internaldotnetdotNet_dialerdotDialer })) : go.Ref<go._internal.net.Net_dialer.Dialer>);
    }
    @:keep
    @:tdfield
    static public function dial( _d:go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer>, _network:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L197"
        return _d.dialContext(go._internal.context.Context_background.background(), _network?.__copy__(), _addr?.__copy__());
    }
}

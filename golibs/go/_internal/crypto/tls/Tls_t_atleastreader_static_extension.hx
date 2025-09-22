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
@:keep @:allow(go._internal.crypto.tls.Tls.T_atLeastReader_asInterface) class T_atLeastReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.crypto.tls.Tls_t_atleastreader.T_atLeastReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.crypto.tls.Tls_t_atleastreader.T_atLeastReader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L802"
        if (((@:checkr _r ?? throw "null pointer dereference").n <= (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L803"
            return { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
        };
        var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").r.read(_p), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        (@:checkr _r ?? throw "null pointer dereference").n = ((@:checkr _r ?? throw "null pointer dereference").n - ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L807"
        if ((((@:checkr _r ?? throw "null pointer dereference").n > (0i64 : go.GoInt64) : Bool) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == ({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L808"
            return { _0 : _n, _1 : go._internal.io.Io_errunexpectedeof.errUnexpectedEOF };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L810"
        if ((((@:checkr _r ?? throw "null pointer dereference").n <= (0i64 : go.GoInt64) : Bool) && (_err == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L811"
            return { _0 : _n, _1 : go._internal.io.Io_eof.eOF };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/conn.go#L813"
        return { _0 : _n, _1 : _err };
    }
}

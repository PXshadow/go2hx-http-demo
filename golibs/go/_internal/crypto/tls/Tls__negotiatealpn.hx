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
function _negotiateALPN(_serverProtos:go.Slice<go.GoString>, _clientProtos:go.Slice<go.GoString>, _quic:Bool):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L286"
        if (((_serverProtos.length == (0 : go.GoInt)) || (_clientProtos.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L287"
            if ((_quic && (_serverProtos.length != (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L289"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("tls: client did not request an application protocol" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L291"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
        };
        var _http11fallback:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L294"
        if (_serverProtos != null) for (__3 => _s in _serverProtos) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L295"
            if (_clientProtos != null) for (__4 => _c in _clientProtos) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L296"
                if (_s == (_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L297"
                    return { _0 : _s?.__copy__(), _1 : (null : go.Error) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L299"
                if (((_s == ("h2" : go.GoString)) && (_c == ("http/1.1" : go.GoString)) : Bool)) {
                    _http11fallback = true;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L308"
        if (_http11fallback) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L309"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L311"
        return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("tls: client requested unsupported application protocols (%s)" : go.GoString), new go.AnyInterface(_clientProtos, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))) };
    }

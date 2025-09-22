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
function _checkALPN(_clientProtos:go.Slice<go.GoString>, _serverProto:go.GoString, _quic:Bool):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L825"
        if (_serverProto == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L826"
            if ((_quic && ((_clientProtos.length) > (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L828"
                return go._internal.errors.Errors_new_.new_(("tls: server did not select an ALPN protocol" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L830"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L832"
        if ((_clientProtos.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L833"
            return go._internal.errors.Errors_new_.new_(("tls: server advertised unrequested ALPN extension" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L835"
        if (_clientProtos != null) for (__3 => _proto in _clientProtos) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L836"
            if (_proto == (_serverProto)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L837"
                return (null : go.Error);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L840"
        return go._internal.errors.Errors_new_.new_(("tls: server selected unadvertised ALPN protocol" : go.GoString));
    }

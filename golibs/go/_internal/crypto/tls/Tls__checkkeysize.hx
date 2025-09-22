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
function _checkKeySize(_n:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; } {
        var _max = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L948"
        {
            var _v = (go._internal.crypto.tls.Tls__tlsmaxrsasize._tlsmaxrsasize.value()?.__copy__() : go.GoString);
            if (_v != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L949"
                {
                    var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_v?.__copy__()), _max:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L950"
                        if (((_n <= _max : Bool)) != ((_n <= (8192 : go.GoInt) : Bool))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L951"
                            go._internal.crypto.tls.Tls__tlsmaxrsasize._tlsmaxrsasize.incNonDefault();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L953"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _max, _1 : (_n <= _max : Bool) };
                            _max = __tmp__._0;
                            _ok = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L956"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (8192 : go.GoInt), _1 : (_n <= (8192 : go.GoInt) : Bool) };
            _max = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }

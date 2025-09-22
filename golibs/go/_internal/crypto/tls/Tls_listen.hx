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
function listen(_network:go.GoString, _laddr:go.GoString, _config:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L89"
        if ((({
            final value = _config;
            (value == null || (value : Dynamic).__nil__);
        }) || ((((@:checkr _config ?? throw "null pointer dereference").certificates.length) == ((0 : go.GoInt)) && (@:checkr _config ?? throw "null pointer dereference").getCertificate == null : Bool) && (@:checkr _config ?? throw "null pointer dereference").getConfigForClient == null : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L91"
            return { _0 : (null : go._internal.net.Net_listener.Listener), _1 : go._internal.errors.Errors_new_.new_(("tls: neither Certificates, GetCertificate, nor GetConfigForClient set in Config" : go.GoString)) };
        };
        var __tmp__ = go._internal.net.Net_listen.listen(_network?.__copy__(), _laddr?.__copy__()), _l:go._internal.net.Net_listener.Listener = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L94"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L95"
            return { _0 : (null : go._internal.net.Net_listener.Listener), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/tls.go#L97"
        return { _0 : go._internal.crypto.tls.Tls_newlistener.newListener(_l, _config), _1 : (null : go.Error) };
    }

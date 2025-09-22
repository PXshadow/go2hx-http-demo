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
function _hostnameInSNI(_name:go.GoString):go.GoString {
        var _host = (_name?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1127"
        if (((((_host.length) > (0 : go.GoInt) : Bool) && _host[(0 : go.GoInt)] == ((91 : go.GoUInt8)) : Bool) && (_host[((_host.length) - (1 : go.GoInt) : go.GoInt)] == (93 : go.GoUInt8)) : Bool)) {
            _host = (_host.__slice__((1 : go.GoInt), ((_host.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1130"
        {
            var _i = (go._internal.strings.Strings_lastindex.lastIndex(_host?.__copy__(), ("%" : go.GoString)) : go.GoInt);
            if ((_i > (0 : go.GoInt) : Bool)) {
                _host = (_host.__slice__(0, _i) : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1133"
        if (go._internal.net.Net_parseip.parseIP(_host?.__copy__()) != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1134"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1136"
        while ((((_name.length) > (0 : go.GoInt) : Bool) && (_name[((_name.length) - (1 : go.GoInt) : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
            _name = (_name.__slice__(0, ((_name.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_client.go#L1139"
        return _name?.__copy__();
    }

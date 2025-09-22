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
function _clientHelloInfo(_ctx:go._internal.context.Context_context.Context, _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _clientHello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>):go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo> {
        var _supportedVersions = (@:checkr _clientHello ?? throw "null pointer dereference")._supportedVersions;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L938"
        if (((@:checkr _clientHello ?? throw "null pointer dereference")._supportedVersions.length) == ((0 : go.GoInt))) {
            _supportedVersions = go._internal.crypto.tls.Tls__supportedversionsfrommax._supportedVersionsFromMax((@:checkr _clientHello ?? throw "null pointer dereference")._vers);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server.go#L942"
        return (go.Go.setRef(({ cipherSuites : (@:checkr _clientHello ?? throw "null pointer dereference")._cipherSuites, serverName : (@:checkr _clientHello ?? throw "null pointer dereference")._serverName?.__copy__(), supportedCurves : (@:checkr _clientHello ?? throw "null pointer dereference")._supportedCurves, supportedPoints : (@:checkr _clientHello ?? throw "null pointer dereference")._supportedPoints, signatureSchemes : (@:checkr _clientHello ?? throw "null pointer dereference")._supportedSignatureAlgorithms, supportedProtos : (@:checkr _clientHello ?? throw "null pointer dereference")._alpnProtocols, supportedVersions : _supportedVersions, conn : (@:checkr _c ?? throw "null pointer dereference")._conn, _config : (@:checkr _c ?? throw "null pointer dereference")._config, _ctx : _ctx } : go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_clienthelloinfodotclienthelloinfo.__type__godot_internaldotcryptodottlsdotTls_clienthelloinfodotClientHelloInfo })) : go.Ref<go._internal.crypto.tls.Tls_clienthelloinfo.ClientHelloInfo>);
    }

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
function _illegalClientHelloChange(_ch:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>, _ch1:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L536"
        if ((((((((@:checkr _ch ?? throw "null pointer dereference")._supportedVersions.length) != (((@:checkr _ch1 ?? throw "null pointer dereference")._supportedVersions.length)) || ((@:checkr _ch ?? throw "null pointer dereference")._cipherSuites.length) != (((@:checkr _ch1 ?? throw "null pointer dereference")._cipherSuites.length)) : Bool) || ((@:checkr _ch ?? throw "null pointer dereference")._supportedCurves.length) != (((@:checkr _ch1 ?? throw "null pointer dereference")._supportedCurves.length)) : Bool) || ((@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length) != (((@:checkr _ch1 ?? throw "null pointer dereference")._supportedSignatureAlgorithms.length)) : Bool) || ((@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert.length) != (((@:checkr _ch1 ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert.length)) : Bool) || ((@:checkr _ch ?? throw "null pointer dereference")._alpnProtocols.length != ((@:checkr _ch1 ?? throw "null pointer dereference")._alpnProtocols.length)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L542"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L544"
        if ((@:checkr _ch ?? throw "null pointer dereference")._supportedVersions != null) for (_i => _ in (@:checkr _ch ?? throw "null pointer dereference")._supportedVersions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L545"
            if ((@:checkr _ch ?? throw "null pointer dereference")._supportedVersions[(_i : go.GoInt)] != ((@:checkr _ch1 ?? throw "null pointer dereference")._supportedVersions[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L546"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L549"
        if ((@:checkr _ch ?? throw "null pointer dereference")._cipherSuites != null) for (_i => _ in (@:checkr _ch ?? throw "null pointer dereference")._cipherSuites) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L550"
            if ((@:checkr _ch ?? throw "null pointer dereference")._cipherSuites[(_i : go.GoInt)] != ((@:checkr _ch1 ?? throw "null pointer dereference")._cipherSuites[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L551"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L554"
        if ((@:checkr _ch ?? throw "null pointer dereference")._supportedCurves != null) for (_i => _ in (@:checkr _ch ?? throw "null pointer dereference")._supportedCurves) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L555"
            if ((@:checkr _ch ?? throw "null pointer dereference")._supportedCurves[(_i : go.GoInt)] != ((@:checkr _ch1 ?? throw "null pointer dereference")._supportedCurves[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L556"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L559"
        if ((@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithms != null) for (_i => _ in (@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithms) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L560"
            if ((@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithms[(_i : go.GoInt)] != ((@:checkr _ch1 ?? throw "null pointer dereference")._supportedSignatureAlgorithms[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L561"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L564"
        if ((@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert != null) for (_i => _ in (@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L565"
            if ((@:checkr _ch ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert[(_i : go.GoInt)] != ((@:checkr _ch1 ?? throw "null pointer dereference")._supportedSignatureAlgorithmsCert[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L566"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L569"
        if ((@:checkr _ch ?? throw "null pointer dereference")._alpnProtocols != null) for (_i => _ in (@:checkr _ch ?? throw "null pointer dereference")._alpnProtocols) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L570"
            if ((@:checkr _ch ?? throw "null pointer dereference")._alpnProtocols[(_i : go.GoInt)] != ((@:checkr _ch1 ?? throw "null pointer dereference")._alpnProtocols[(_i : go.GoInt)])) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L571"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/handshake_server_tls13.go#L574"
        return ((((((((((((((@:checkr _ch ?? throw "null pointer dereference")._vers != ((@:checkr _ch1 ?? throw "null pointer dereference")._vers) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._random, (@:checkr _ch1 ?? throw "null pointer dereference")._random) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._sessionId, (@:checkr _ch1 ?? throw "null pointer dereference")._sessionId) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._compressionMethods, (@:checkr _ch1 ?? throw "null pointer dereference")._compressionMethods) : Bool) || (@:checkr _ch ?? throw "null pointer dereference")._serverName != ((@:checkr _ch1 ?? throw "null pointer dereference")._serverName) : Bool) || (@:checkr _ch ?? throw "null pointer dereference")._ocspStapling != ((@:checkr _ch1 ?? throw "null pointer dereference")._ocspStapling) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._supportedPoints, (@:checkr _ch1 ?? throw "null pointer dereference")._supportedPoints) : Bool) || (@:checkr _ch ?? throw "null pointer dereference")._ticketSupported != ((@:checkr _ch1 ?? throw "null pointer dereference")._ticketSupported) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._sessionTicket, (@:checkr _ch1 ?? throw "null pointer dereference")._sessionTicket) : Bool) || (@:checkr _ch ?? throw "null pointer dereference")._secureRenegotiationSupported != ((@:checkr _ch1 ?? throw "null pointer dereference")._secureRenegotiationSupported) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._secureRenegotiation, (@:checkr _ch1 ?? throw "null pointer dereference")._secureRenegotiation) : Bool) || (@:checkr _ch ?? throw "null pointer dereference")._scts != ((@:checkr _ch1 ?? throw "null pointer dereference")._scts) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._cookie, (@:checkr _ch1 ?? throw "null pointer dereference")._cookie) : Bool) || !go._internal.bytes.Bytes_equal.equal((@:checkr _ch ?? throw "null pointer dereference")._pskModes, (@:checkr _ch1 ?? throw "null pointer dereference")._pskModes) : Bool);
    }

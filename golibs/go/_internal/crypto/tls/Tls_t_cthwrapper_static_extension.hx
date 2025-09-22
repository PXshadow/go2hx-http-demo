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
@:keep @:allow(go._internal.crypto.tls.Tls.T_cthWrapper_asInterface) class T_cthWrapper_static_extension {
    @:keep
    @:tdfield
    static public function sum( _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper>, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L574"
        return (@:checkr _c ?? throw "null pointer dereference")._h.constantTimeSum(_b);
    }
    @:keep
    @:tdfield
    static public function write( _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L573"
        return (@:checkr _c ?? throw "null pointer dereference")._h.write(_p);
    }
    @:keep
    @:tdfield
    static public function reset( _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L572"
        (@:checkr _c ?? throw "null pointer dereference")._h.reset();
    }
    @:keep
    @:tdfield
    static public function blockSize( _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper>):go.GoInt {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L571"
        return (@:checkr _c ?? throw "null pointer dereference")._h.blockSize();
    }
    @:keep
    @:tdfield
    static public function size( _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper>):go.GoInt {
        @:recv var _c:go.Ref<go._internal.crypto.tls.Tls_t_cthwrapper.T_cthWrapper> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/tls/cipher_suites.go#L570"
        return (@:checkr _c ?? throw "null pointer dereference")._h.size();
    }
}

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
@:interface typedef ClientSessionCache = go.StructType & {
    /**
        * Get searches for a ClientSessionState associated with the given key.
        * On return, ok is true if one was found.
        
        
    **/
    @:interfacetypeffun
    public dynamic function get(_sessionKey:go.GoString):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>; var _1 : Bool; };
    /**
        * Put adds the ClientSessionState to the cache with the given key. It might
        * get called multiple times in a connection if a TLS 1.3 server provides
        * more than one session ticket. If called with a nil *ClientSessionState,
        * it should remove the cache entry.
        
        
    **/
    @:interfacetypeffun
    public dynamic function put(_sessionKey:go.GoString, _cs:go.Ref<go._internal.crypto.tls.Tls_clientsessionstate.ClientSessionState>):Void;
};

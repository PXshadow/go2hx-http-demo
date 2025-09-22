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
@:interface typedef T_aead = go.StructType & {
    /**
        * explicitNonceLen returns the number of bytes of explicit nonce
        * included in each record. This is eight for older AEADs and
        * zero for modern ones.
        
        
    **/
    @:interfacetypeffun
    public dynamic function _explicitNonceLen():go.GoInt;
    public dynamic function nonceSize():go.GoInt;
    public dynamic function open(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.Slice<go.GoUInt8>, _3:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    public dynamic function overhead():go.GoInt;
    public dynamic function seal(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.Slice<go.GoUInt8>, _3:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8>;
};

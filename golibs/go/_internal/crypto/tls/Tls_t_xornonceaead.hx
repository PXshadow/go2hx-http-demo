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
@:structInit @:using(go._internal.crypto.tls.Tls_t_xornonceaead_static_extension.T_xorNonceAEAD_static_extension) @:using(go._internal.crypto.tls.Tls_t_xornonceaead_static_extension.T_xorNonceAEAD_static_extension) class T_xorNonceAEAD {
    public var _nonceMask : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(12, 12).__setNumber32__();
    public var _aead : go._internal.crypto.cipher.Cipher_aead.AEAD = (null : go._internal.crypto.cipher.Cipher_aead.AEAD);
    public function new(?_nonceMask:go.GoArray<go.GoUInt8>, ?_aead:go._internal.crypto.cipher.Cipher_aead.AEAD) {
        if (_nonceMask != null) this._nonceMask = _nonceMask;
        if (_aead != null) this._aead = _aead;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_nonceMask", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 12) }, optional : false }, { name : "_aead", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_aeaddotaead.__type__godot_internaldotcryptodotcipherdotCipher_aeaddotAEAD }, optional : false }])));
    public function __copy__() {
        return new T_xorNonceAEAD(_nonceMask, _aead);
    }
}

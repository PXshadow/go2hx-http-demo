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
@:structInit @:using(go._internal.crypto.tls.Tls_t_ciphersuite_static_extension.T_cipherSuite_static_extension) @:using(go._internal.crypto.tls.Tls_t_ciphersuite_static_extension.T_cipherSuite_static_extension) class T_cipherSuite {
    public var _id : go.GoUInt16 = 0;
    public var _keyLen : go.GoInt = 0;
    public var _macLen : go.GoInt = 0;
    public var _ivLen : go.GoInt = 0;
    public var _ka : go.GoUInt16 -> go._internal.crypto.tls.Tls_t_keyagreement.T_keyAgreement = null;
    public var _flags : go.GoInt = 0;
    public var _cipher : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, Bool) -> go.AnyInterface = null;
    public var _mac : go.Slice<go.GoUInt8> -> go._internal.hash.Hash_hash.Hash = null;
    public var _aead : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> go._internal.crypto.tls.Tls_t_aead.T_aead = null;
    public function new(?_id:go.GoUInt16, ?_keyLen:go.GoInt, ?_macLen:go.GoInt, ?_ivLen:go.GoInt, ?_ka:go.GoUInt16 -> go._internal.crypto.tls.Tls_t_keyagreement.T_keyAgreement, ?_flags:go.GoInt, ?_cipher:(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, Bool) -> go.AnyInterface, ?_mac:go.Slice<go.GoUInt8> -> go._internal.hash.Hash_hash.Hash, ?_aead:(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> go._internal.crypto.tls.Tls_t_aead.T_aead) {
        if (_id != null) this._id = _id;
        if (_keyLen != null) this._keyLen = _keyLen;
        if (_macLen != null) this._macLen = _macLen;
        if (_ivLen != null) this._ivLen = _ivLen;
        if (_ka != null) this._ka = _ka;
        if (_flags != null) this._flags = _flags;
        if (_cipher != null) this._cipher = _cipher;
        if (_mac != null) this._mac = _mac;
        if (_aead != null) this._aead = _aead;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_keyLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_macLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_ivLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_ka", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(uint16_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_keyagreementdott_keyagreement.__type__godot_internaldotcryptodottlsdotTls_t_keyagreementdotT_keyAgreement] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_flags", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_cipher", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.interfaceType(true, [])] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_mac", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_aead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_t_aeaddott_aead.__type__godot_internaldotcryptodottlsdotTls_t_aeaddotT_aead] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_cipherSuite(_id, _keyLen, _macLen, _ivLen, _ka, _flags, _cipher, _mac, _aead);
    }
}

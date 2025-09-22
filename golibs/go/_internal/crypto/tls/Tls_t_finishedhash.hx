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
@:structInit @:using(go._internal.crypto.tls.Tls_t_finishedhash_static_extension.T_finishedHash_static_extension) @:using(go._internal.crypto.tls.Tls_t_finishedhash_static_extension.T_finishedHash_static_extension) class T_finishedHash {
    public var _client : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _server : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _clientMD5 : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _serverMD5 : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _buffer : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _version : go.GoUInt16 = 0;
    public var _prf : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> Void = null;
    public function new(?_client:go._internal.hash.Hash_hash.Hash, ?_server:go._internal.hash.Hash_hash.Hash, ?_clientMD5:go._internal.hash.Hash_hash.Hash, ?_serverMD5:go._internal.hash.Hash_hash.Hash, ?_buffer:go.Slice<go.GoUInt8>, ?_version:go.GoUInt16, ?_prf:(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>, go.Slice<go.GoUInt8>) -> Void) {
        if (_client != null) this._client = _client;
        if (_server != null) this._server = _server;
        if (_clientMD5 != null) this._clientMD5 = _clientMD5;
        if (_serverMD5 != null) this._serverMD5 = _serverMD5;
        if (_buffer != null) this._buffer = _buffer;
        if (_version != null) this._version = _version;
        if (_prf != null) this._prf = _prf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_client", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_server", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_clientMD5", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_serverMD5", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_buffer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_prf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_finishedHash(_client, _server, _clientMD5, _serverMD5, _buffer, _version, _prf);
    }
}

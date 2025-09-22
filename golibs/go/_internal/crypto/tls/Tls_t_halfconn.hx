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
@:structInit @:using(go._internal.crypto.tls.Tls_t_halfconn_static_extension.T_halfConn_static_extension) @:using(go._internal.crypto.tls.Tls_t_halfconn_static_extension.T_halfConn_static_extension) class T_halfConn {
    @:embedded
    public var mutex : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _err : go.Error = (null : go.Error);
    public var _version : go.GoUInt16 = 0;
    public var _cipher : go.AnyInterface = (null : go.AnyInterface);
    public var _mac : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _seq : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
    public var _scratchBuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(13, 13).__setNumber32__();
    public var _nextCipher : go.AnyInterface = (null : go.AnyInterface);
    public var _nextMac : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _level : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel = ((0 : go.GoInt) : go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel);
    public var _trafficSecret : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?mutex:go._internal.sync.Sync_mutex.Mutex, ?_err:go.Error, ?_version:go.GoUInt16, ?_cipher:go.AnyInterface, ?_mac:go._internal.hash.Hash_hash.Hash, ?_seq:go.GoArray<go.GoUInt8>, ?_scratchBuf:go.GoArray<go.GoUInt8>, ?_nextCipher:go.AnyInterface, ?_nextMac:go._internal.hash.Hash_hash.Hash, ?_level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, ?_trafficSecret:go.Slice<go.GoUInt8>) {
        if (mutex != null) this.mutex = mutex;
        if (_err != null) this._err = _err;
        if (_version != null) this._version = _version;
        if (_cipher != null) this._cipher = _cipher;
        if (_mac != null) this._mac = _mac;
        if (_seq != null) this._seq = _seq;
        if (_scratchBuf != null) this._scratchBuf = _scratchBuf;
        if (_nextCipher != null) this._nextCipher = _nextCipher;
        if (_nextMac != null) this._nextMac = _nextMac;
        if (_level != null) this._level = _level;
        if (_trafficSecret != null) this._trafficSecret = _trafficSecret;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "mutex", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_version", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false },
{ name : "_cipher", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false },
{ name : "_mac", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false },
{ name : "_seq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 8) }, optional : false },
{ name : "_scratchBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 13) }, optional : false },
{ name : "_nextCipher", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false },
{ name : "_nextMac", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false },
{ name : "_level", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_quicencryptionleveldotquicencryptionlevel.__type__godot_internaldotcryptodottlsdotTls_quicencryptionleveldotQUICEncryptionLevel }, optional : false },
{ name : "_trafficSecret", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public var lock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_lock():() -> Void return @:check32 this.mutex.lock;
    public var tryLock(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_tryLock():() -> Bool return @:check32 this.mutex.tryLock;
    public var unlock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unlock():() -> Void return @:check32 this.mutex.unlock;
    public var _lockSlow(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__lockSlow():() -> Void return @:check32 this.mutex._lockSlow;
    public var _unlockSlow(get, never) : go.GoInt32 -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__unlockSlow():go.GoInt32 -> Void return @:check32 this.mutex._unlockSlow;
    public function __copy__() {
        return new T_halfConn(
mutex,
_err,
_version,
_cipher,
_mac,
_seq,
_scratchBuf,
_nextCipher,
_nextMac,
_level,
_trafficSecret);
    }
}

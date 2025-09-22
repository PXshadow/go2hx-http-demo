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
@:structInit @:using(go._internal.crypto.tls.Tls_t_certcache_static_extension.T_certCache_static_extension) @:using(go._internal.crypto.tls.Tls_t_certcache_static_extension.T_certCache_static_extension) class T_certCache {
    @:embedded
    public var map_ : go._internal.sync.Sync_map_.Map_ = ({} : go._internal.sync.Sync_map_.Map_);
    public function new(?map_:go._internal.sync.Sync_map_.Map_) {
        if (map_ != null) this.map_ = map_;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "map_", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_map_dotmap_.__type__godot_internaldotsyncdotSync_map_dotMap_ }, optional : false }])));
    public var compareAndDelete(get, never) : (go.AnyInterface, go.AnyInterface) -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_compareAndDelete():(go.AnyInterface, go.AnyInterface) -> Bool return @:check32 this.map_.compareAndDelete;
    public var compareAndSwap(get, never) : (go.AnyInterface, go.AnyInterface, go.AnyInterface) -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_compareAndSwap():(go.AnyInterface, go.AnyInterface, go.AnyInterface) -> Bool return @:check32 this.map_.compareAndSwap;
    public var delete(get, never) : go.AnyInterface -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_delete():go.AnyInterface -> Void return @:check32 this.map_.delete;
    public var load(get, never) : go.AnyInterface -> { var _0 : go.AnyInterface; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_load():go.AnyInterface -> { var _0 : go.AnyInterface; var _1 : Bool; } return @:check32 this.map_.load;
    public var loadAndDelete(get, never) : go.AnyInterface -> { var _0 : go.AnyInterface; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_loadAndDelete():go.AnyInterface -> { var _0 : go.AnyInterface; var _1 : Bool; } return @:check32 this.map_.loadAndDelete;
    public var loadOrStore(get, never) : (go.AnyInterface, go.AnyInterface) -> { var _0 : go.AnyInterface; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_loadOrStore():(go.AnyInterface, go.AnyInterface) -> { var _0 : go.AnyInterface; var _1 : Bool; } return @:check32 this.map_.loadOrStore;
    public var range(get, never) : ((go.AnyInterface, go.AnyInterface) -> Bool) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_range():((go.AnyInterface, go.AnyInterface) -> Bool) -> Void return @:check32 this.map_.range;
    public var store(get, never) : (go.AnyInterface, go.AnyInterface) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_store():(go.AnyInterface, go.AnyInterface) -> Void return @:check32 this.map_.store;
    public var swap(get, never) : (go.AnyInterface, go.AnyInterface) -> { var _0 : go.AnyInterface; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_swap():(go.AnyInterface, go.AnyInterface) -> { var _0 : go.AnyInterface; var _1 : Bool; } return @:check32 this.map_.swap;
    public var _dirtyLocked(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__dirtyLocked():() -> Void return @:check32 this.map_._dirtyLocked;
    public var _loadReadOnly(get, never) : () -> go._internal.sync.Sync_t_readonly.T_readOnly;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__loadReadOnly():() -> go._internal.sync.Sync_t_readonly.T_readOnly return @:check32 this.map_._loadReadOnly;
    public var _missLocked(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__missLocked():() -> Void return @:check32 this.map_._missLocked;
    public function __copy__() {
        return new T_certCache(map_);
    }
}

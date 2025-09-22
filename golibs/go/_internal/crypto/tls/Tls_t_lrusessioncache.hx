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
@:structInit @:using(go._internal.crypto.tls.Tls_t_lrusessioncache_static_extension.T_lruSessionCache_static_extension) @:using(go._internal.crypto.tls.Tls_t_lrusessioncache_static_extension.T_lruSessionCache_static_extension) class T_lruSessionCache {
    @:embedded
    public var mutex : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _m : go.GoMap<go.GoString, go.Ref<go._internal.container.list.List_element.Element>> = (null : go.GoMap<go.GoString, go.Ref<go._internal.container.list.List_element.Element>>);
    public var _q : go.Ref<go._internal.container.list.List_list.List> = (null : go.Ref<go._internal.container.list.List_list.List>);
    public var _capacity : go.GoInt = 0;
    public function new(?mutex:go._internal.sync.Sync_mutex.Mutex, ?_m:go.GoMap<go.GoString, go.Ref<go._internal.container.list.List_element.Element>>, ?_q:go.Ref<go._internal.container.list.List_list.List>, ?_capacity:go.GoInt) {
        if (mutex != null) this.mutex = mutex;
        if (_m != null) this._m = _m;
        if (_q != null) this._q = _q;
        if (_capacity != null) this._capacity = _capacity;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "mutex", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_m", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement }) }) }, optional : false }, { name : "_q", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_listdotlist.__type__godot_internaldotcontainerdotlistdotList_listdotList }) }, optional : false }, { name : "_capacity", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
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
        return new T_lruSessionCache(mutex, _m, _q, _capacity);
    }
}

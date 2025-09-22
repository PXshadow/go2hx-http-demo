package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.net.Net_t_ipv6zonecache_static_extension.T_ipv6ZoneCache_static_extension) @:using(go._internal.net.Net_t_ipv6zonecache_static_extension.T_ipv6ZoneCache_static_extension) class T_ipv6ZoneCache {
    @:embedded
    public var rWMutex : go._internal.sync.Sync_rwmutex.RWMutex = ({} : go._internal.sync.Sync_rwmutex.RWMutex);
    public var _lastFetched : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _toIndex : go.GoMap<go.GoString, go.GoInt> = (null : go.GoMap<go.GoString, go.GoInt>);
    public var _toName : go.GoMap<go.GoInt, go.GoString> = (null : go.GoMap<go.GoInt, go.GoString>);
    public function new(?rWMutex:go._internal.sync.Sync_rwmutex.RWMutex, ?_lastFetched:go._internal.time.Time_time.Time, ?_toIndex:go.GoMap<go.GoString, go.GoInt>, ?_toName:go.GoMap<go.GoInt, go.GoString>) {
        if (rWMutex != null) this.rWMutex = rWMutex;
        if (_lastFetched != null) this._lastFetched = _lastFetched;
        if (_toIndex != null) this._toIndex = _toIndex;
        if (_toName != null) this._toName = _toName;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "rWMutex", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_rwmutexdotrwmutex.__type__godot_internaldotsyncdotSync_rwmutexdotRWMutex }, optional : false }, { name : "_lastFetched", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "_toIndex", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }, { name : "_toName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }])));
    public var lock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_lock():() -> Void return @:check32 this.rWMutex.lock;
    public var rLock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_rLock():() -> Void return @:check32 this.rWMutex.rLock;
    public var rLocker(get, never) : () -> go._internal.sync.Sync_locker.Locker;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_rLocker():() -> go._internal.sync.Sync_locker.Locker return @:check32 this.rWMutex.rLocker;
    public var rUnlock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_rUnlock():() -> Void return @:check32 this.rWMutex.rUnlock;
    public var tryLock(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_tryLock():() -> Bool return @:check32 this.rWMutex.tryLock;
    public var tryRLock(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_tryRLock():() -> Bool return @:check32 this.rWMutex.tryRLock;
    public var unlock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unlock():() -> Void return @:check32 this.rWMutex.unlock;
    public var _rUnlockSlow(get, never) : go.GoInt32 -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__rUnlockSlow():go.GoInt32 -> Void return @:check32 this.rWMutex._rUnlockSlow;
    public function __copy__() {
        return new T_ipv6ZoneCache(rWMutex, _lastFetched, _toIndex, _toName);
    }
}

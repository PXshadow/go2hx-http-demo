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
class T_ipv6ZoneCache_asInterface {
    @:keep
    public dynamic function _index(_name:go.GoString):go.GoInt return @:_0 __self__.value._index(_name);
    @:keep
    public dynamic function _name(_index:go.GoInt):go.GoString return @:_0 __self__.value._name(_index);
    @:keep
    public dynamic function _update(_ift:go.Slice<go._internal.net.Net_interface.Interface>, _force:Bool):Bool return @:_0 __self__.value._update(_ift, _force);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _rUnlockSlow(_0:go.GoInt32):Void @:_0 __self__.value._rUnlockSlow(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function unlock():Void @:_0 __self__.value.unlock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function tryRLock():Bool return @:_0 __self__.value.tryRLock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function tryLock():Bool return @:_0 __self__.value.tryLock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function rUnlock():Void @:_0 __self__.value.rUnlock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function rLocker():go._internal.sync.Sync_locker.Locker return @:_0 __self__.value.rLocker();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function rLock():Void @:_0 __self__.value.rLock();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function lock():Void @:_0 __self__.value.lock();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_ipv6zonecachepointer.T_ipv6ZoneCachePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

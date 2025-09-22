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
@:keep @:allow(go._internal.net.Net.T_ipv6ZoneCache_asInterface) class T_ipv6ZoneCache_static_extension {
    @:keep
    @:tdfield
    static public function _index( _zc:go.Ref<go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache>, _name:go.GoString):go.GoInt {
        @:recv var _zc:go.Ref<go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache> = _zc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L242"
        if (_name == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L243"
            return (0 : go.GoInt);
        };
        var _updated = (go._internal.net.Net__zonecache._zoneCache._update((null : go.Slice<go._internal.net.Net_interface.Interface>), false) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L246"
        go._internal.net.Net__zonecache._zoneCache.rLock();
        var __tmp__ = (go._internal.net.Net__zonecache._zoneCache._toIndex != null && go._internal.net.Net__zonecache._zoneCache._toIndex.__exists__(_name?.__copy__()) ? { _0 : go._internal.net.Net__zonecache._zoneCache._toIndex[_name?.__copy__()], _1 : true } : { _0 : (0 : go.GoInt), _1 : false }), _index:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L248"
        go._internal.net.Net__zonecache._zoneCache.rUnlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L249"
        if ((!_ok && !_updated : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L250"
            go._internal.net.Net__zonecache._zoneCache._update((null : go.Slice<go._internal.net.Net_interface.Interface>), true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L251"
            go._internal.net.Net__zonecache._zoneCache.rLock();
            {
                var __tmp__ = (go._internal.net.Net__zonecache._zoneCache._toIndex != null && go._internal.net.Net__zonecache._zoneCache._toIndex.__exists__(_name?.__copy__()) ? { _0 : go._internal.net.Net__zonecache._zoneCache._toIndex[_name?.__copy__()], _1 : true } : { _0 : (0 : go.GoInt), _1 : false });
                _index = @:tmpset0 __tmp__._0;
                _ok = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L253"
            go._internal.net.Net__zonecache._zoneCache.rUnlock();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L255"
        if (!_ok) {
            {
                var __tmp__ = go._internal.net.Net__dtoi._dtoi(_name?.__copy__());
                _index = @:tmpset0 __tmp__._0;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L258"
        return _index;
    }
    @:keep
    @:tdfield
    static public function _name( _zc:go.Ref<go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache>, _index:go.GoInt):go.GoString {
        @:recv var _zc:go.Ref<go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache> = _zc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L222"
        if (_index == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L223"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _updated = (go._internal.net.Net__zonecache._zoneCache._update((null : go.Slice<go._internal.net.Net_interface.Interface>), false) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L226"
        go._internal.net.Net__zonecache._zoneCache.rLock();
        var __tmp__ = (go._internal.net.Net__zonecache._zoneCache._toName != null && go._internal.net.Net__zonecache._zoneCache._toName.__exists__(_index) ? { _0 : go._internal.net.Net__zonecache._zoneCache._toName[_index], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _name:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L228"
        go._internal.net.Net__zonecache._zoneCache.rUnlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L229"
        if ((!_ok && !_updated : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L230"
            go._internal.net.Net__zonecache._zoneCache._update((null : go.Slice<go._internal.net.Net_interface.Interface>), true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L231"
            go._internal.net.Net__zonecache._zoneCache.rLock();
            {
                var __tmp__ = (go._internal.net.Net__zonecache._zoneCache._toName != null && go._internal.net.Net__zonecache._zoneCache._toName.__exists__(_index) ? { _0 : go._internal.net.Net__zonecache._zoneCache._toName[_index], _1 : true } : { _0 : ("" : go.GoString), _1 : false });
                _name = @:tmpset0 __tmp__._0?.__copy__();
                _ok = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L233"
            go._internal.net.Net__zonecache._zoneCache.rUnlock();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L235"
        if (!_ok) {
            _name = go._internal.internal.itoa.Itoa_uitoa.uitoa((_index : go.GoUInt))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L238"
        return _name?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _update( _zc:go.Ref<go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache>, _ift:go.Slice<go._internal.net.Net_interface.Interface>, _force:Bool):Bool {
        @:recv var _zc:go.Ref<go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache> = _zc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _updated = false;
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L197"
            _zc.lock();
            {
                final __f__ = _zc.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _now = (go._internal.time.Time_now.now()?.__copy__() : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L200"
            if ((!_force && (@:checkr _zc ?? throw "null pointer dereference")._lastFetched.after(_now.add((-60000000000i64 : go._internal.time.Time_duration.Duration))?.__copy__()) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L201"
                {
                    final __ret__:Bool = _updated = false;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            (@:checkr _zc ?? throw "null pointer dereference")._lastFetched = _now?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L204"
            if ((_ift.length) == ((0 : go.GoInt))) {
                var _err:go.Error = (null : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L206"
                {
                    {
                        var __tmp__ = go._internal.net.Net__interfacetable._interfaceTable((0 : go.GoInt));
                        _ift = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L207"
                        {
                            final __ret__:Bool = _updated = false;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
            };
            (@:checkr _zc ?? throw "null pointer dereference")._toIndex = (({
                final x = new go.GoMap.GoStringMap<go.GoInt>();
                x.__defaultValue__ = () -> (0 : go.GoInt);
                {};
                x;
            } : go.GoMap<go.GoString, go.GoInt>) : go.GoMap<go.GoString, go.GoInt>);
            (@:checkr _zc ?? throw "null pointer dereference")._toName = (({
                final x = new go.GoMap.GoIntMap<go.GoString>();
                x.__defaultValue__ = () -> ("" : go.GoString);
                {};
                x;
            } : go.GoMap<go.GoInt, go.GoString>) : go.GoMap<go.GoInt, go.GoString>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L212"
            if (_ift != null) for (__3 => _ifi in _ift) {
                (@:checkr _zc ?? throw "null pointer dereference")._toIndex[_ifi.name] = _ifi.index;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L214"
                {
                    var __tmp__ = ((@:checkr _zc ?? throw "null pointer dereference")._toName != null && (@:checkr _zc ?? throw "null pointer dereference")._toName.__exists__(_ifi.index) ? { _0 : (@:checkr _zc ?? throw "null pointer dereference")._toName[_ifi.index], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), __4:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (!_ok) {
                        (@:checkr _zc ?? throw "null pointer dereference")._toName[_ifi.index] = _ifi.name?.__copy__();
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/interface.go#L218"
            {
                final __ret__:Bool = _updated = true;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return _updated;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return _updated;
            };
        };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _rUnlockSlow( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache, _0:go.GoInt32):Void return @:_5 __self__._rUnlockSlow(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function unlock( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):Void return @:_5 __self__.unlock();
    @:embedded
    @:embeddededffieldsffun
    public static function tryRLock( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):Bool return @:_5 __self__.tryRLock();
    @:embedded
    @:embeddededffieldsffun
    public static function tryLock( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):Bool return @:_5 __self__.tryLock();
    @:embedded
    @:embeddededffieldsffun
    public static function rUnlock( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):Void return @:_5 __self__.rUnlock();
    @:embedded
    @:embeddededffieldsffun
    public static function rLocker( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):go._internal.sync.Sync_locker.Locker return @:_5 __self__.rLocker();
    @:embedded
    @:embeddededffieldsffun
    public static function rLock( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):Void return @:_5 __self__.rLock();
    @:embedded
    @:embeddededffieldsffun
    public static function lock( __self__:go._internal.net.Net_t_ipv6zonecache.T_ipv6ZoneCache):Void return @:_5 __self__.lock();
}

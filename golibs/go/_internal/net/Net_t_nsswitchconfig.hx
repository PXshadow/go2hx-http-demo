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
@:structInit @:using(go._internal.net.Net_t_nsswitchconfig_static_extension.T_nsswitchConfig_static_extension) @:using(go._internal.net.Net_t_nsswitchconfig_static_extension.T_nsswitchConfig_static_extension) class T_nsswitchConfig {
    public var _initOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _ch : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _lastChecked : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _nssConf : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf> = (null : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>);
    public function new(?_initOnce:go._internal.sync.Sync_once.Once, ?_ch:go.Chan<{ }>, ?_lastChecked:go._internal.time.Time_time.Time, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_nssConf:go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>) {
        if (_initOnce != null) this._initOnce = _initOnce;
        if (_ch != null) this._ch = _ch;
        if (_lastChecked != null) this._lastChecked = _lastChecked;
        if (_mu != null) this._mu = _mu;
        if (_nssConf != null) this._nssConf = _nssConf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_initOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_ch", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_lastChecked", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_nssConf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_nssconfdott_nssconf.__type__godot_internaldotnetdotNet_t_nssconfdotT_nssConf }) }, optional : false }])));
    public function __copy__() {
        return new T_nsswitchConfig(_initOnce, _ch, _lastChecked, _mu, _nssConf);
    }
}

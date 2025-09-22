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
@:structInit @:using(go._internal.net.Net_t_pipedeadline_static_extension.T_pipeDeadline_static_extension) @:using(go._internal.net.Net_t_pipedeadline_static_extension.T_pipeDeadline_static_extension) class T_pipeDeadline {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _timer : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _cancel : go.Chan<{ }> = (null : go.Chan<{ }>);
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex, ?_timer:go.Ref<go._internal.time.Time_timer.Timer>, ?_cancel:go.Chan<{ }>) {
        if (_mu != null) this._mu = _mu;
        if (_timer != null) this._timer = _timer;
        if (_cancel != null) this._cancel = _cancel;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_timer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false }, { name : "_cancel", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }])));
    public function __copy__() {
        return new T_pipeDeadline(_mu, _timer, _cancel);
    }
}

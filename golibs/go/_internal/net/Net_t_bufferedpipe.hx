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
@:structInit @:using(go._internal.net.Net_t_bufferedpipe_static_extension.T_bufferedPipe_static_extension) @:using(go._internal.net.Net_t_bufferedpipe_static_extension.T_bufferedPipe_static_extension) class T_bufferedPipe {
    public var _softLimit : go.GoInt = 0;
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _closed : Bool = false;
    public var _rCond : go._internal.sync.Sync_cond.Cond = ({} : go._internal.sync.Sync_cond.Cond);
    public var _wCond : go._internal.sync.Sync_cond.Cond = ({} : go._internal.sync.Sync_cond.Cond);
    public var _rDeadline : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _wDeadline : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public function new(?_softLimit:go.GoInt, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_buf:go.Slice<go.GoUInt8>, ?_closed:Bool, ?_rCond:go._internal.sync.Sync_cond.Cond, ?_wCond:go._internal.sync.Sync_cond.Cond, ?_rDeadline:go._internal.time.Time_time.Time, ?_wDeadline:go._internal.time.Time_time.Time) {
        if (_softLimit != null) this._softLimit = _softLimit;
        if (_mu != null) this._mu = _mu;
        if (_buf != null) this._buf = _buf;
        if (_closed != null) this._closed = _closed;
        if (_rCond != null) this._rCond = _rCond;
        if (_wCond != null) this._wCond = _wCond;
        if (_rDeadline != null) this._rDeadline = _rDeadline;
        if (_wDeadline != null) this._wDeadline = _wDeadline;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_softLimit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_rCond", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_conddotcond.__type__godot_internaldotsyncdotSync_conddotCond }, optional : false }, { name : "_wCond", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_conddotcond.__type__godot_internaldotsyncdotSync_conddotCond }, optional : false }, { name : "_rDeadline", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "_wDeadline", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }])));
    public function __copy__() {
        return new T_bufferedPipe(_softLimit, _mu, _buf, _closed, _rCond, _wCond, _rDeadline, _wDeadline);
    }
}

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
@:structInit @:using(go._internal.net.Net_t_pipe_static_extension.T_pipe_static_extension) @:using(go._internal.net.Net_t_pipe_static_extension.T_pipe_static_extension) class T_pipe {
    public var _wrMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _rdRx : go.Chan<go.Slice<go.GoUInt8>> = (null : go.Chan<go.Slice<go.GoUInt8>>);
    public var _rdTx : go.Chan<go.GoInt> = (null : go.Chan<go.GoInt>);
    public var _wrTx : go.Chan<go.Slice<go.GoUInt8>> = (null : go.Chan<go.Slice<go.GoUInt8>>);
    public var _wrRx : go.Chan<go.GoInt> = (null : go.Chan<go.GoInt>);
    public var _once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _localDone : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _remoteDone : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _readDeadline : go._internal.net.Net_t_pipedeadline.T_pipeDeadline = ({} : go._internal.net.Net_t_pipedeadline.T_pipeDeadline);
    public var _writeDeadline : go._internal.net.Net_t_pipedeadline.T_pipeDeadline = ({} : go._internal.net.Net_t_pipedeadline.T_pipeDeadline);
    public function new(?_wrMu:go._internal.sync.Sync_mutex.Mutex, ?_rdRx:go.Chan<go.Slice<go.GoUInt8>>, ?_rdTx:go.Chan<go.GoInt>, ?_wrTx:go.Chan<go.Slice<go.GoUInt8>>, ?_wrRx:go.Chan<go.GoInt>, ?_once:go._internal.sync.Sync_once.Once, ?_localDone:go.Chan<{ }>, ?_remoteDone:go.Chan<{ }>, ?_readDeadline:go._internal.net.Net_t_pipedeadline.T_pipeDeadline, ?_writeDeadline:go._internal.net.Net_t_pipedeadline.T_pipeDeadline) {
        if (_wrMu != null) this._wrMu = _wrMu;
        if (_rdRx != null) this._rdRx = _rdRx;
        if (_rdTx != null) this._rdTx = _rdTx;
        if (_wrTx != null) this._wrTx = _wrTx;
        if (_wrRx != null) this._wrRx = _wrRx;
        if (_once != null) this._once = _once;
        if (_localDone != null) this._localDone = _localDone;
        if (_remoteDone != null) this._remoteDone = _remoteDone;
        if (_readDeadline != null) this._readDeadline = _readDeadline;
        if (_writeDeadline != null) this._writeDeadline = _writeDeadline;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_wrMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_rdRx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false }, { name : "_rdTx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }, { name : "_wrTx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false }, { name : "_wrRx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }, { name : "_once", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_localDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_remoteDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_readDeadline", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipedeadlinedott_pipedeadline.__type__godot_internaldotnetdotNet_t_pipedeadlinedotT_pipeDeadline }, optional : false }, { name : "_writeDeadline", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipedeadlinedott_pipedeadline.__type__godot_internaldotnetdotNet_t_pipedeadlinedotT_pipeDeadline }, optional : false }])));
    public function __copy__() {
        return new T_pipe(_wrMu, _rdRx, _rdTx, _wrTx, _wrRx, _once, _localDone, _remoteDone, _readDeadline, _writeDeadline);
    }
}

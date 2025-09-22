package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_t_pipe_static_extension.T_pipe_static_extension) @:using(go._internal.io.Io_t_pipe_static_extension.T_pipe_static_extension) class T_pipe {
    public var _wrMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _wrCh : go.Chan<go.Slice<go.GoUInt8>> = (null : go.Chan<go.Slice<go.GoUInt8>>);
    public var _rdCh : go.Chan<go.GoInt> = (null : go.Chan<go.GoInt>);
    public var _once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _done : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _rerr : go._internal.io.Io_t_onceerror.T_onceError = ({} : go._internal.io.Io_t_onceerror.T_onceError);
    public var _werr : go._internal.io.Io_t_onceerror.T_onceError = ({} : go._internal.io.Io_t_onceerror.T_onceError);
    public function new(?_wrMu:go._internal.sync.Sync_mutex.Mutex, ?_wrCh:go.Chan<go.Slice<go.GoUInt8>>, ?_rdCh:go.Chan<go.GoInt>, ?_once:go._internal.sync.Sync_once.Once, ?_done:go.Chan<{ }>, ?_rerr:go._internal.io.Io_t_onceerror.T_onceError, ?_werr:go._internal.io.Io_t_onceerror.T_onceError) {
        if (_wrMu != null) this._wrMu = _wrMu;
        if (_wrCh != null) this._wrCh = _wrCh;
        if (_rdCh != null) this._rdCh = _rdCh;
        if (_once != null) this._once = _once;
        if (_done != null) this._done = _done;
        if (_rerr != null) this._rerr = _rerr;
        if (_werr != null) this._werr = _werr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_wrMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_wrCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }) }, optional : false }, { name : "_rdCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }, { name : "_once", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_rerr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_onceerrordott_onceerror.__type__godot_internaldotiodotIo_t_onceerrordotT_onceError }, optional : false }, { name : "_werr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_onceerrordott_onceerror.__type__godot_internaldotiodotIo_t_onceerrordotT_onceError }, optional : false }])));
    public function __copy__() {
        return new T_pipe(_wrMu, _wrCh, _rdCh, _once, _done, _rerr, _werr);
    }
}

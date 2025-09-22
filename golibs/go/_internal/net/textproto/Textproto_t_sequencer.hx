package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_t_sequencer_static_extension.T_sequencer_static_extension) @:using(go._internal.net.textproto.Textproto_t_sequencer_static_extension.T_sequencer_static_extension) class T_sequencer {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _id : go.GoUInt = 0;
    public var _wait : go.GoMap<go.GoUInt, go.Chan<{ }>> = (null : go.GoMap<go.GoUInt, go.Chan<{ }>>);
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex, ?_id:go.GoUInt, ?_wait:go.GoMap<go.GoUInt, go.Chan<{ }>>) {
        if (_mu != null) this._mu = _mu;
        if (_id != null) this._id = _id;
        if (_wait != null) this._wait = _wait;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false }, { name : "_wait", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }) }, optional : false }])));
    public function __copy__() {
        return new T_sequencer(_mu, _id, _wait);
    }
}

package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_pipeline_static_extension.Pipeline_static_extension) @:using(go._internal.net.textproto.Textproto_pipeline_static_extension.Pipeline_static_extension) class Pipeline {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _id : go.GoUInt = 0;
    public var _request : go._internal.net.textproto.Textproto_t_sequencer.T_sequencer = ({} : go._internal.net.textproto.Textproto_t_sequencer.T_sequencer);
    public var _response : go._internal.net.textproto.Textproto_t_sequencer.T_sequencer = ({} : go._internal.net.textproto.Textproto_t_sequencer.T_sequencer);
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex, ?_id:go.GoUInt, ?_request:go._internal.net.textproto.Textproto_t_sequencer.T_sequencer, ?_response:go._internal.net.textproto.Textproto_t_sequencer.T_sequencer) {
        if (_mu != null) this._mu = _mu;
        if (_id != null) this._id = _id;
        if (_request != null) this._request = _request;
        if (_response != null) this._response = _response;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false }, { name : "_request", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_sequencerdott_sequencer.__type__godot_internaldotnetdottextprotodotTextproto_t_sequencerdotT_sequencer }, optional : false }, { name : "_response", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_sequencerdott_sequencer.__type__godot_internaldotnetdottextprotodotTextproto_t_sequencerdotT_sequencer }, optional : false }])));
    public function __copy__() {
        return new Pipeline(_mu, _id, _request, _response);
    }
}

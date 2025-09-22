package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
@:structInit @:using(go._internal.net.http.Http_t_wantconn_static_extension.T_wantConn_static_extension) @:using(go._internal.net.http.Http_t_wantconn_static_extension.T_wantConn_static_extension) class T_wantConn {
    public var _cm : go._internal.net.http.Http_t_connectmethod.T_connectMethod = ({} : go._internal.net.http.Http_t_connectmethod.T_connectMethod);
    public var _key : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey = ({} : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _ready : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _beforeDial : () -> Void = null;
    public var _afterDial : () -> Void = null;
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _pc : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = (null : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>);
    public var _err : go.Error = (null : go.Error);
    public function new(?_cm:go._internal.net.http.Http_t_connectmethod.T_connectMethod, ?_key:go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, ?_ctx:go._internal.context.Context_context.Context, ?_ready:go.Chan<{ }>, ?_beforeDial:() -> Void, ?_afterDial:() -> Void, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, ?_err:go.Error) {
        if (_cm != null) this._cm = _cm;
        if (_key != null) this._key = _key;
        if (_ctx != null) this._ctx = _ctx;
        if (_ready != null) this._ready = _ready;
        if (_beforeDial != null) this._beforeDial = _beforeDial;
        if (_afterDial != null) this._afterDial = _afterDial;
        if (_mu != null) this._mu = _mu;
        if (_pc != null) this._pc = _pc;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethoddott_connectmethod.__type__godot_internaldotnetdothttpdotHttp_t_connectmethoddotT_connectMethod }, optional : false }, { name : "_key", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey }, optional : false }, { name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "_ready", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_beforeDial", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_afterDial", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_pc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn }) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_wantConn(_cm, _key, _ctx, _ready, _beforeDial, _afterDial, _mu, _pc, _err);
    }
}

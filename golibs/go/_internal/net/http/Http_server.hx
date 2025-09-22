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
@:structInit @:using(go._internal.net.http.Http_server_static_extension.Server_static_extension) @:using(go._internal.net.http.Http_server_static_extension.Server_static_extension) class Server {
    public var addr : go.GoString = "";
    public var handler : go._internal.net.http.Http_handler.Handler = (null : go._internal.net.http.Http_handler.Handler);
    public var disableGeneralOptionsHandler : Bool = false;
    public var tLSConfig : go.Ref<go._internal.crypto.tls.Tls_config.Config> = (null : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
    public var readTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var readHeaderTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var writeTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var idleTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var maxHeaderBytes : go.GoInt = 0;
    public var tLSNextProto : go.GoMap<go.GoString, (go.Ref<go._internal.net.http.Http_server.Server>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, go._internal.net.http.Http_handler.Handler) -> Void> = (null : go.GoMap<go.GoString, (go.Ref<go._internal.net.http.Http_server.Server>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, go._internal.net.http.Http_handler.Handler) -> Void>);
    public var connState : (go._internal.net.Net_conn.Conn, go._internal.net.http.Http_connstate.ConnState) -> Void = null;
    public var errorLog : go.Ref<go._internal.log.Log_logger.Logger> = (null : go.Ref<go._internal.log.Log_logger.Logger>);
    public var baseContext : go._internal.net.Net_listener.Listener -> go._internal.context.Context_context.Context = null;
    public var connContext : (go._internal.context.Context_context.Context, go._internal.net.Net_conn.Conn) -> go._internal.context.Context_context.Context = null;
    public var _inShutdown : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public var _disableKeepAlives : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public var _nextProtoOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _nextProtoErr : go.Error = (null : go.Error);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _listeners : go.GoMap<go.Ref<go._internal.net.Net_listener.Listener>, { }> = (null : go.GoMap<go.Ref<go._internal.net.Net_listener.Listener>, { }>);
    public var _activeConn : go.GoMap<go.Ref<go._internal.net.http.Http_t_conn.T_conn>, { }> = (null : go.GoMap<go.Ref<go._internal.net.http.Http_t_conn.T_conn>, { }>);
    public var _onShutdown : go.Slice<() -> Void> = (null : go.Slice<() -> Void>);
    public var _listenerGroup : go._internal.sync.Sync_waitgroup.WaitGroup = ({} : go._internal.sync.Sync_waitgroup.WaitGroup);
    public function new(?addr:go.GoString, ?handler:go._internal.net.http.Http_handler.Handler, ?disableGeneralOptionsHandler:Bool, ?tLSConfig:go.Ref<go._internal.crypto.tls.Tls_config.Config>, ?readTimeout:go._internal.time.Time_duration.Duration, ?readHeaderTimeout:go._internal.time.Time_duration.Duration, ?writeTimeout:go._internal.time.Time_duration.Duration, ?idleTimeout:go._internal.time.Time_duration.Duration, ?maxHeaderBytes:go.GoInt, ?tLSNextProto:go.GoMap<go.GoString, (go.Ref<go._internal.net.http.Http_server.Server>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, go._internal.net.http.Http_handler.Handler) -> Void>, ?connState:(go._internal.net.Net_conn.Conn, go._internal.net.http.Http_connstate.ConnState) -> Void, ?errorLog:go.Ref<go._internal.log.Log_logger.Logger>, ?baseContext:go._internal.net.Net_listener.Listener -> go._internal.context.Context_context.Context, ?connContext:(go._internal.context.Context_context.Context, go._internal.net.Net_conn.Conn) -> go._internal.context.Context_context.Context, ?_inShutdown:go._internal.sync.atomic_.Atomic__bool_.Bool_, ?_disableKeepAlives:go._internal.sync.atomic_.Atomic__bool_.Bool_, ?_nextProtoOnce:go._internal.sync.Sync_once.Once, ?_nextProtoErr:go.Error, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_listeners:go.GoMap<go.Ref<go._internal.net.Net_listener.Listener>, { }>, ?_activeConn:go.GoMap<go.Ref<go._internal.net.http.Http_t_conn.T_conn>, { }>, ?_onShutdown:go.Slice<() -> Void>, ?_listenerGroup:go._internal.sync.Sync_waitgroup.WaitGroup) {
        if (addr != null) this.addr = addr;
        if (handler != null) this.handler = handler;
        if (disableGeneralOptionsHandler != null) this.disableGeneralOptionsHandler = disableGeneralOptionsHandler;
        if (tLSConfig != null) this.tLSConfig = tLSConfig;
        if (readTimeout != null) this.readTimeout = readTimeout;
        if (readHeaderTimeout != null) this.readHeaderTimeout = readHeaderTimeout;
        if (writeTimeout != null) this.writeTimeout = writeTimeout;
        if (idleTimeout != null) this.idleTimeout = idleTimeout;
        if (maxHeaderBytes != null) this.maxHeaderBytes = maxHeaderBytes;
        if (tLSNextProto != null) this.tLSNextProto = tLSNextProto;
        if (connState != null) this.connState = connState;
        if (errorLog != null) this.errorLog = errorLog;
        if (baseContext != null) this.baseContext = baseContext;
        if (connContext != null) this.connContext = connContext;
        if (_inShutdown != null) this._inShutdown = _inShutdown;
        if (_disableKeepAlives != null) this._disableKeepAlives = _disableKeepAlives;
        if (_nextProtoOnce != null) this._nextProtoOnce = _nextProtoOnce;
        if (_nextProtoErr != null) this._nextProtoErr = _nextProtoErr;
        if (_mu != null) this._mu = _mu;
        if (_listeners != null) this._listeners = _listeners;
        if (_activeConn != null) this._activeConn = _activeConn;
        if (_onShutdown != null) this._onShutdown = _onShutdown;
        if (_listenerGroup != null) this._listenerGroup = _listenerGroup;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "addr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "handler", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_handlerdothandler.__type__godot_internaldotnetdothttpdotHttp_handlerdotHandler }, optional : false },
{ name : "disableGeneralOptionsHandler", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "tLSConfig", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig }) }, optional : false },
{ name : "readTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "readHeaderTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "writeTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "idleTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "maxHeaderBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "tLSNextProto", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_handlerdothandler.__type__godot_internaldotnetdothttpdotHttp_handlerdotHandler] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }) }, optional : false },
{ name : "connState", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_connstatedotconnstate.__type__godot_internaldotnetdothttpdotHttp_connstatedotConnState] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "errorLog", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotlogdotlog_loggerdotlogger.__type__godot_internaldotlogdotLog_loggerdotLogger }) }, optional : false },
{ name : "baseContext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_listenerdotlistener.__type__godot_internaldotnetdotNet_listenerdotListener] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "connContext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_inShutdown", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false },
{ name : "_disableKeepAlives", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false },
{ name : "_nextProtoOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false },
{ name : "_nextProtoErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_listeners", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_listenerdotlistener.__type__godot_internaldotnetdotNet_listenerdotListener }) }, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_activeConn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_conndott_conn.__type__godot_internaldotnetdothttpdotHttp_t_conndotT_conn }) }, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_onShutdown", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }) }, optional : false },
{ name : "_listenerGroup", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_waitgroupdotwaitgroup.__type__godot_internaldotsyncdotSync_waitgroupdotWaitGroup }, optional : false }])));
    public function __copy__() {
        return new Server(
addr,
handler,
disableGeneralOptionsHandler,
tLSConfig,
readTimeout,
readHeaderTimeout,
writeTimeout,
idleTimeout,
maxHeaderBytes,
tLSNextProto,
connState,
errorLog,
baseContext,
connContext,
_inShutdown,
_disableKeepAlives,
_nextProtoOnce,
_nextProtoErr,
_mu,
_listeners,
_activeConn,
_onShutdown,
_listenerGroup);
    }
}

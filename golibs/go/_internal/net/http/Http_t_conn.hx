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
@:structInit @:using(go._internal.net.http.Http_t_conn_static_extension.T_conn_static_extension) @:using(go._internal.net.http.Http_t_conn_static_extension.T_conn_static_extension) class T_conn {
    public var _server : go.Ref<go._internal.net.http.Http_server.Server> = (null : go.Ref<go._internal.net.http.Http_server.Server>);
    public var _cancelCtx : go._internal.context.Context_cancelfunc.CancelFunc = (null : go._internal.context.Context_cancelfunc.CancelFunc);
    public var _rwc : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public var _remoteAddr : go.GoString = "";
    public var _tlsState : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState> = (null : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
    public var _werr : go.Error = (null : go.Error);
    public var _r : go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = (null : go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>);
    public var _bufr : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _bufw : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public var _lastMethod : go.GoString = "";
    public var _curReq : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.net.http.Http_t_response.T_response> = ({} : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.net.http.Http_t_response.T_response>);
    public var _curState : go._internal.sync.atomic_.Atomic__uint64.Uint64 = ({} : go._internal.sync.atomic_.Atomic__uint64.Uint64);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _hijackedv : Bool = false;
    public function new(?_server:go.Ref<go._internal.net.http.Http_server.Server>, ?_cancelCtx:go._internal.context.Context_cancelfunc.CancelFunc, ?_rwc:go._internal.net.Net_conn.Conn, ?_remoteAddr:go.GoString, ?_tlsState:go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>, ?_werr:go.Error, ?_r:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>, ?_bufr:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_bufw:go.Ref<go._internal.bufio.Bufio_writer.Writer>, ?_lastMethod:go.GoString, ?_curReq:go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.net.http.Http_t_response.T_response>, ?_curState:go._internal.sync.atomic_.Atomic__uint64.Uint64, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_hijackedv:Bool) {
        if (_server != null) this._server = _server;
        if (_cancelCtx != null) this._cancelCtx = _cancelCtx;
        if (_rwc != null) this._rwc = _rwc;
        if (_remoteAddr != null) this._remoteAddr = _remoteAddr;
        if (_tlsState != null) this._tlsState = _tlsState;
        if (_werr != null) this._werr = _werr;
        if (_r != null) this._r = _r;
        if (_bufr != null) this._bufr = _bufr;
        if (_bufw != null) this._bufw = _bufw;
        if (_lastMethod != null) this._lastMethod = _lastMethod;
        if (_curReq != null) this._curReq = _curReq;
        if (_curState != null) this._curState = _curState;
        if (_mu != null) this._mu = _mu;
        if (_hijackedv != null) this._hijackedv = _hijackedv;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_server", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer }) }, optional : false },
{ name : "_cancelCtx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_cancelfuncdotcancelfunc.__type__godot_internaldotcontextdotContext_cancelfuncdotCancelFunc }, optional : false },
{ name : "_rwc", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false },
{ name : "_remoteAddr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_tlsState", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState }) }, optional : false },
{ name : "_werr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connreaderdott_connreader.__type__godot_internaldotnetdothttpdotHttp_t_connreaderdotT_connReader }) }, optional : false },
{ name : "_bufr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false },
{ name : "_bufw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false },
{ name : "_lastMethod", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_curReq", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__pointer_dotpointer_.__type__godot_internaldotsyncdotatomic_dotAtomic__pointer_dotPointer_ }, optional : false },
{ name : "_curState", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__uint64dotuint64.__type__godot_internaldotsyncdotatomic_dotAtomic__uint64dotUint64 }, optional : false },
{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_hijackedv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_conn(
_server,
_cancelCtx,
_rwc,
_remoteAddr,
_tlsState,
_werr,
_r,
_bufr,
_bufw,
_lastMethod,
_curReq,
_curState,
_mu,
_hijackedv);
    }
}

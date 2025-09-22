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
@:structInit @:using(go._internal.net.http.Http_t_http2stream_static_extension.T_http2stream_static_extension) @:using(go._internal.net.http.Http_t_http2stream_static_extension.T_http2stream_static_extension) class T_http2stream {
    public var _sc : go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn> = (null : go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>);
    public var _id : go.GoUInt32 = 0;
    public var _body : go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = (null : go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>);
    public var _cw : go._internal.net.http.Http_t_http2closewaiter.T_http2closeWaiter = (null : go._internal.net.http.Http_t_http2closewaiter.T_http2closeWaiter);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _cancelCtx : () -> Void = null;
    public var _bodyBytes : go.GoInt64 = 0;
    public var _declBodyBytes : go.GoInt64 = 0;
    public var _flow : go._internal.net.http.Http_t_http2outflow.T_http2outflow = ({} : go._internal.net.http.Http_t_http2outflow.T_http2outflow);
    public var _inflow : go._internal.net.http.Http_t_http2inflow.T_http2inflow = ({} : go._internal.net.http.Http_t_http2inflow.T_http2inflow);
    public var _state : go._internal.net.http.Http_t_http2streamstate.T_http2streamState = ((0 : go.GoInt) : go._internal.net.http.Http_t_http2streamstate.T_http2streamState);
    public var _resetQueued : Bool = false;
    public var _gotTrailerHeader : Bool = false;
    public var _wroteHeaders : Bool = false;
    public var _readDeadline : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _writeDeadline : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _closeErr : go.Error = (null : go.Error);
    public var _trailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _reqTrailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public function new(?_sc:go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>, ?_id:go.GoUInt32, ?_body:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, ?_cw:go._internal.net.http.Http_t_http2closewaiter.T_http2closeWaiter, ?_ctx:go._internal.context.Context_context.Context, ?_cancelCtx:() -> Void, ?_bodyBytes:go.GoInt64, ?_declBodyBytes:go.GoInt64, ?_flow:go._internal.net.http.Http_t_http2outflow.T_http2outflow, ?_inflow:go._internal.net.http.Http_t_http2inflow.T_http2inflow, ?_state:go._internal.net.http.Http_t_http2streamstate.T_http2streamState, ?_resetQueued:Bool, ?_gotTrailerHeader:Bool, ?_wroteHeaders:Bool, ?_readDeadline:go.Ref<go._internal.time.Time_timer.Timer>, ?_writeDeadline:go.Ref<go._internal.time.Time_timer.Timer>, ?_closeErr:go.Error, ?_trailer:go._internal.net.http.Http_header.Header, ?_reqTrailer:go._internal.net.http.Http_header.Header) {
        if (_sc != null) this._sc = _sc;
        if (_id != null) this._id = _id;
        if (_body != null) this._body = _body;
        if (_cw != null) this._cw = _cw;
        if (_ctx != null) this._ctx = _ctx;
        if (_cancelCtx != null) this._cancelCtx = _cancelCtx;
        if (_bodyBytes != null) this._bodyBytes = _bodyBytes;
        if (_declBodyBytes != null) this._declBodyBytes = _declBodyBytes;
        if (_flow != null) this._flow = _flow;
        if (_inflow != null) this._inflow = _inflow;
        if (_state != null) this._state = _state;
        if (_resetQueued != null) this._resetQueued = _resetQueued;
        if (_gotTrailerHeader != null) this._gotTrailerHeader = _gotTrailerHeader;
        if (_wroteHeaders != null) this._wroteHeaders = _wroteHeaders;
        if (_readDeadline != null) this._readDeadline = _readDeadline;
        if (_writeDeadline != null) this._writeDeadline = _writeDeadline;
        if (_closeErr != null) this._closeErr = _closeErr;
        if (_trailer != null) this._trailer = _trailer;
        if (_reqTrailer != null) this._reqTrailer = _reqTrailer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_sc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverconndott_http2serverconn.__type__godot_internaldotnetdothttpdotHttp_t_http2serverconndotT_http2serverConn }) }, optional : false },
{ name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_body", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pipedott_http2pipe.__type__godot_internaldotnetdothttpdotHttp_t_http2pipedotT_http2pipe }) }, optional : false },
{ name : "_cw", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2closewaiterdott_http2closewaiter.__type__godot_internaldotnetdothttpdotHttp_t_http2closewaiterdotT_http2closeWaiter }, optional : false },
{ name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false },
{ name : "_cancelCtx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_bodyBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_declBodyBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_flow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow }, optional : false },
{ name : "_inflow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2inflowdott_http2inflow.__type__godot_internaldotnetdothttpdotHttp_t_http2inflowdotT_http2inflow }, optional : false },
{ name : "_state", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamstatedott_http2streamstate.__type__godot_internaldotnetdothttpdotHttp_t_http2streamstatedotT_http2streamState }, optional : false },
{ name : "_resetQueued", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_gotTrailerHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_wroteHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_readDeadline", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false },
{ name : "_writeDeadline", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false },
{ name : "_closeErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_trailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "_reqTrailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }])));
    public function __copy__() {
        return new T_http2stream(
_sc,
_id,
_body,
_cw,
_ctx,
_cancelCtx,
_bodyBytes,
_declBodyBytes,
_flow,
_inflow,
_state,
_resetQueued,
_gotTrailerHeader,
_wroteHeaders,
_readDeadline,
_writeDeadline,
_closeErr,
_trailer,
_reqTrailer);
    }
}

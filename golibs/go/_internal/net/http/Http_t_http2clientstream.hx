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
@:structInit @:using(go._internal.net.http.Http_t_http2clientstream_static_extension.T_http2clientStream_static_extension) @:using(go._internal.net.http.Http_t_http2clientstream_static_extension.T_http2clientStream_static_extension) class T_http2clientStream {
    public var _cc : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = (null : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _reqCancel : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _trace : go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace> = (null : go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>);
    public var iD : go.GoUInt32 = 0;
    public var _bufPipe : go._internal.net.http.Http_t_http2pipe.T_http2pipe = ({} : go._internal.net.http.Http_t_http2pipe.T_http2pipe);
    public var _requestedGzip : Bool = false;
    public var _isHead : Bool = false;
    public var _abortOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _abort : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _abortErr : go.Error = (null : go.Error);
    public var _peerClosed : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _donec : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _on100 : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _respHeaderRecv : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _res : go.Ref<go._internal.net.http.Http_response.Response> = (null : go.Ref<go._internal.net.http.Http_response.Response>);
    public var _flow : go._internal.net.http.Http_t_http2outflow.T_http2outflow = ({} : go._internal.net.http.Http_t_http2outflow.T_http2outflow);
    public var _inflow : go._internal.net.http.Http_t_http2inflow.T_http2inflow = ({} : go._internal.net.http.Http_t_http2inflow.T_http2inflow);
    public var _bytesRemain : go.GoInt64 = 0;
    public var _readErr : go.Error = (null : go.Error);
    public var _reqBody : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var _reqBodyContentLength : go.GoInt64 = 0;
    public var _reqBodyClosed : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _sentEndStream : Bool = false;
    public var _sentHeaders : Bool = false;
    public var _firstByte : Bool = false;
    public var _pastHeaders : Bool = false;
    public var _pastTrailers : Bool = false;
    public var _num1xx : go.GoUInt8 = 0;
    public var _readClosed : Bool = false;
    public var _readAborted : Bool = false;
    public var _trailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _resTrailer : go.Ref<go._internal.net.http.Http_header.Header> = (null : go.Ref<go._internal.net.http.Http_header.Header>);
    public function new(?_cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, ?_ctx:go._internal.context.Context_context.Context, ?_reqCancel:go.Chan<{ }>, ?_trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>, ?iD:go.GoUInt32, ?_bufPipe:go._internal.net.http.Http_t_http2pipe.T_http2pipe, ?_requestedGzip:Bool, ?_isHead:Bool, ?_abortOnce:go._internal.sync.Sync_once.Once, ?_abort:go.Chan<{ }>, ?_abortErr:go.Error, ?_peerClosed:go.Chan<{ }>, ?_donec:go.Chan<{ }>, ?_on100:go.Chan<{ }>, ?_respHeaderRecv:go.Chan<{ }>, ?_res:go.Ref<go._internal.net.http.Http_response.Response>, ?_flow:go._internal.net.http.Http_t_http2outflow.T_http2outflow, ?_inflow:go._internal.net.http.Http_t_http2inflow.T_http2inflow, ?_bytesRemain:go.GoInt64, ?_readErr:go.Error, ?_reqBody:go._internal.io.Io_readcloser.ReadCloser, ?_reqBodyContentLength:go.GoInt64, ?_reqBodyClosed:go.Chan<{ }>, ?_sentEndStream:Bool, ?_sentHeaders:Bool, ?_firstByte:Bool, ?_pastHeaders:Bool, ?_pastTrailers:Bool, ?_num1xx:go.GoUInt8, ?_readClosed:Bool, ?_readAborted:Bool, ?_trailer:go._internal.net.http.Http_header.Header, ?_resTrailer:go.Ref<go._internal.net.http.Http_header.Header>) {
        if (_cc != null) this._cc = _cc;
        if (_ctx != null) this._ctx = _ctx;
        if (_reqCancel != null) this._reqCancel = _reqCancel;
        if (_trace != null) this._trace = _trace;
        if (iD != null) this.iD = iD;
        if (_bufPipe != null) this._bufPipe = _bufPipe;
        if (_requestedGzip != null) this._requestedGzip = _requestedGzip;
        if (_isHead != null) this._isHead = _isHead;
        if (_abortOnce != null) this._abortOnce = _abortOnce;
        if (_abort != null) this._abort = _abort;
        if (_abortErr != null) this._abortErr = _abortErr;
        if (_peerClosed != null) this._peerClosed = _peerClosed;
        if (_donec != null) this._donec = _donec;
        if (_on100 != null) this._on100 = _on100;
        if (_respHeaderRecv != null) this._respHeaderRecv = _respHeaderRecv;
        if (_res != null) this._res = _res;
        if (_flow != null) this._flow = _flow;
        if (_inflow != null) this._inflow = _inflow;
        if (_bytesRemain != null) this._bytesRemain = _bytesRemain;
        if (_readErr != null) this._readErr = _readErr;
        if (_reqBody != null) this._reqBody = _reqBody;
        if (_reqBodyContentLength != null) this._reqBodyContentLength = _reqBodyContentLength;
        if (_reqBodyClosed != null) this._reqBodyClosed = _reqBodyClosed;
        if (_sentEndStream != null) this._sentEndStream = _sentEndStream;
        if (_sentHeaders != null) this._sentHeaders = _sentHeaders;
        if (_firstByte != null) this._firstByte = _firstByte;
        if (_pastHeaders != null) this._pastHeaders = _pastHeaders;
        if (_pastTrailers != null) this._pastTrailers = _pastTrailers;
        if (_num1xx != null) this._num1xx = _num1xx;
        if (_readClosed != null) this._readClosed = _readClosed;
        if (_readAborted != null) this._readAborted = _readAborted;
        if (_trailer != null) this._trailer = _trailer;
        if (_resTrailer != null) this._resTrailer = _resTrailer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_cc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }) }, optional : false },
{ name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false },
{ name : "_reqCancel", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_trace", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace }) }, optional : false },
{ name : "iD", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_bufPipe", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pipedott_http2pipe.__type__godot_internaldotnetdothttpdotHttp_t_http2pipedotT_http2pipe }, optional : false },
{ name : "_requestedGzip", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_isHead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_abortOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false },
{ name : "_abort", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_abortErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_peerClosed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_donec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_on100", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_respHeaderRecv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_res", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }) }, optional : false },
{ name : "_flow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow }, optional : false },
{ name : "_inflow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2inflowdott_http2inflow.__type__godot_internaldotnetdothttpdotHttp_t_http2inflowdotT_http2inflow }, optional : false },
{ name : "_bytesRemain", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_readErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_reqBody", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false },
{ name : "_reqBodyContentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_reqBodyClosed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_sentEndStream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sentHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_firstByte", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_pastHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_pastTrailers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_num1xx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false },
{ name : "_readClosed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_readAborted", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_trailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "_resTrailer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }) }, optional : false }])));
    public function __copy__() {
        return new T_http2clientStream(
_cc,
_ctx,
_reqCancel,
_trace,
iD,
_bufPipe,
_requestedGzip,
_isHead,
_abortOnce,
_abort,
_abortErr,
_peerClosed,
_donec,
_on100,
_respHeaderRecv,
_res,
_flow,
_inflow,
_bytesRemain,
_readErr,
_reqBody,
_reqBodyContentLength,
_reqBodyClosed,
_sentEndStream,
_sentHeaders,
_firstByte,
_pastHeaders,
_pastTrailers,
_num1xx,
_readClosed,
_readAborted,
_trailer,
_resTrailer);
    }
}

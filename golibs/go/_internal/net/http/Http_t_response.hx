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
@:structInit @:using(go._internal.net.http.Http_t_response_static_extension.T_response_static_extension) @:using(go._internal.net.http.Http_t_response_static_extension.T_response_static_extension) class T_response {
    public var _conn : go.Ref<go._internal.net.http.Http_t_conn.T_conn> = (null : go.Ref<go._internal.net.http.Http_t_conn.T_conn>);
    public var _req : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var _reqBody : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var _cancelCtx : go._internal.context.Context_cancelfunc.CancelFunc = (null : go._internal.context.Context_cancelfunc.CancelFunc);
    public var _wroteHeader : Bool = false;
    public var _wroteContinue : Bool = false;
    public var _wants10KeepAlive : Bool = false;
    public var _wantsClose : Bool = false;
    public var _canWriteContinue : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public var _writeContinueMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _w : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public var _cw : go._internal.net.http.Http_t_chunkwriter.T_chunkWriter = ({} : go._internal.net.http.Http_t_chunkwriter.T_chunkWriter);
    public var _handlerHeader : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _calledHeader : Bool = false;
    public var _written : go.GoInt64 = 0;
    public var _contentLength : go.GoInt64 = 0;
    public var _status : go.GoInt = 0;
    public var _closeAfterReply : Bool = false;
    public var _fullDuplex : Bool = false;
    public var _requestBodyLimitHit : Bool = false;
    public var _trailers : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _handlerDone : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public var _dateBuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(29, 29).__setNumber32__();
    public var _clenBuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(10, 10).__setNumber32__();
    public var _statusBuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(3, 3).__setNumber32__();
    public var _closeNotifyCh : go.Chan<Bool> = (null : go.Chan<Bool>);
    public var _didCloseNotify : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public function new(?_conn:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, ?_req:go.Ref<go._internal.net.http.Http_request.Request>, ?_reqBody:go._internal.io.Io_readcloser.ReadCloser, ?_cancelCtx:go._internal.context.Context_cancelfunc.CancelFunc, ?_wroteHeader:Bool, ?_wroteContinue:Bool, ?_wants10KeepAlive:Bool, ?_wantsClose:Bool, ?_canWriteContinue:go._internal.sync.atomic_.Atomic__bool_.Bool_, ?_writeContinueMu:go._internal.sync.Sync_mutex.Mutex, ?_w:go.Ref<go._internal.bufio.Bufio_writer.Writer>, ?_cw:go._internal.net.http.Http_t_chunkwriter.T_chunkWriter, ?_handlerHeader:go._internal.net.http.Http_header.Header, ?_calledHeader:Bool, ?_written:go.GoInt64, ?_contentLength:go.GoInt64, ?_status:go.GoInt, ?_closeAfterReply:Bool, ?_fullDuplex:Bool, ?_requestBodyLimitHit:Bool, ?_trailers:go.Slice<go.GoString>, ?_handlerDone:go._internal.sync.atomic_.Atomic__bool_.Bool_, ?_dateBuf:go.GoArray<go.GoUInt8>, ?_clenBuf:go.GoArray<go.GoUInt8>, ?_statusBuf:go.GoArray<go.GoUInt8>, ?_closeNotifyCh:go.Chan<Bool>, ?_didCloseNotify:go._internal.sync.atomic_.Atomic__bool_.Bool_) {
        if (_conn != null) this._conn = _conn;
        if (_req != null) this._req = _req;
        if (_reqBody != null) this._reqBody = _reqBody;
        if (_cancelCtx != null) this._cancelCtx = _cancelCtx;
        if (_wroteHeader != null) this._wroteHeader = _wroteHeader;
        if (_wroteContinue != null) this._wroteContinue = _wroteContinue;
        if (_wants10KeepAlive != null) this._wants10KeepAlive = _wants10KeepAlive;
        if (_wantsClose != null) this._wantsClose = _wantsClose;
        if (_canWriteContinue != null) this._canWriteContinue = _canWriteContinue;
        if (_writeContinueMu != null) this._writeContinueMu = _writeContinueMu;
        if (_w != null) this._w = _w;
        if (_cw != null) this._cw = _cw;
        if (_handlerHeader != null) this._handlerHeader = _handlerHeader;
        if (_calledHeader != null) this._calledHeader = _calledHeader;
        if (_written != null) this._written = _written;
        if (_contentLength != null) this._contentLength = _contentLength;
        if (_status != null) this._status = _status;
        if (_closeAfterReply != null) this._closeAfterReply = _closeAfterReply;
        if (_fullDuplex != null) this._fullDuplex = _fullDuplex;
        if (_requestBodyLimitHit != null) this._requestBodyLimitHit = _requestBodyLimitHit;
        if (_trailers != null) this._trailers = _trailers;
        if (_handlerDone != null) this._handlerDone = _handlerDone;
        if (_dateBuf != null) this._dateBuf = _dateBuf;
        if (_clenBuf != null) this._clenBuf = _clenBuf;
        if (_statusBuf != null) this._statusBuf = _statusBuf;
        if (_closeNotifyCh != null) this._closeNotifyCh = _closeNotifyCh;
        if (_didCloseNotify != null) this._didCloseNotify = _didCloseNotify;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_conn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_conndott_conn.__type__godot_internaldotnetdothttpdotHttp_t_conndotT_conn }) }, optional : false },
{ name : "_req", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false },
{ name : "_reqBody", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false },
{ name : "_cancelCtx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_cancelfuncdotcancelfunc.__type__godot_internaldotcontextdotContext_cancelfuncdotCancelFunc }, optional : false },
{ name : "_wroteHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_wroteContinue", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_wants10KeepAlive", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_wantsClose", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_canWriteContinue", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false },
{ name : "_writeContinueMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_w", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false },
{ name : "_cw", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_chunkwriterdott_chunkwriter.__type__godot_internaldotnetdothttpdotHttp_t_chunkwriterdotT_chunkWriter }, optional : false },
{ name : "_handlerHeader", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "_calledHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_written", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_contentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_status", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_closeAfterReply", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_fullDuplex", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_requestBodyLimitHit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_trailers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_handlerDone", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false },
{ name : "_dateBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 29) }, optional : false },
{ name : "_clenBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 10) }, optional : false },
{ name : "_statusBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 3) }, optional : false },
{ name : "_closeNotifyCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }) }, optional : false },
{ name : "_didCloseNotify", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false }])));
    public function __copy__() {
        return new T_response(
_conn,
_req,
_reqBody,
_cancelCtx,
_wroteHeader,
_wroteContinue,
_wants10KeepAlive,
_wantsClose,
_canWriteContinue,
_writeContinueMu,
_w,
_cw,
_handlerHeader,
_calledHeader,
_written,
_contentLength,
_status,
_closeAfterReply,
_fullDuplex,
_requestBodyLimitHit,
_trailers,
_handlerDone,
_dateBuf,
_clenBuf,
_statusBuf,
_closeNotifyCh,
_didCloseNotify);
    }
}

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
@:structInit @:using(go._internal.net.http.Http_t_http2responsewriterstate_static_extension.T_http2responseWriterState_static_extension) @:using(go._internal.net.http.Http_t_http2responsewriterstate_static_extension.T_http2responseWriterState_static_extension) class T_http2responseWriterState {
    public var _stream : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = (null : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>);
    public var _req : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var _conn : go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn> = (null : go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>);
    public var _bw : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public var _handlerHeader : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _snapHeader : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _trailers : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _status : go.GoInt = 0;
    public var _wroteHeader : Bool = false;
    public var _sentHeader : Bool = false;
    public var _handlerDone : Bool = false;
    public var _dirty : Bool = false;
    public var _sentContentLen : go.GoInt64 = 0;
    public var _wroteBytes : go.GoInt64 = 0;
    public var _closeNotifierMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _closeNotifierCh : go.Chan<Bool> = (null : go.Chan<Bool>);
    public function new(?_stream:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, ?_req:go.Ref<go._internal.net.http.Http_request.Request>, ?_conn:go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>, ?_bw:go.Ref<go._internal.bufio.Bufio_writer.Writer>, ?_handlerHeader:go._internal.net.http.Http_header.Header, ?_snapHeader:go._internal.net.http.Http_header.Header, ?_trailers:go.Slice<go.GoString>, ?_status:go.GoInt, ?_wroteHeader:Bool, ?_sentHeader:Bool, ?_handlerDone:Bool, ?_dirty:Bool, ?_sentContentLen:go.GoInt64, ?_wroteBytes:go.GoInt64, ?_closeNotifierMu:go._internal.sync.Sync_mutex.Mutex, ?_closeNotifierCh:go.Chan<Bool>) {
        if (_stream != null) this._stream = _stream;
        if (_req != null) this._req = _req;
        if (_conn != null) this._conn = _conn;
        if (_bw != null) this._bw = _bw;
        if (_handlerHeader != null) this._handlerHeader = _handlerHeader;
        if (_snapHeader != null) this._snapHeader = _snapHeader;
        if (_trailers != null) this._trailers = _trailers;
        if (_status != null) this._status = _status;
        if (_wroteHeader != null) this._wroteHeader = _wroteHeader;
        if (_sentHeader != null) this._sentHeader = _sentHeader;
        if (_handlerDone != null) this._handlerDone = _handlerDone;
        if (_dirty != null) this._dirty = _dirty;
        if (_sentContentLen != null) this._sentContentLen = _sentContentLen;
        if (_wroteBytes != null) this._wroteBytes = _wroteBytes;
        if (_closeNotifierMu != null) this._closeNotifierMu = _closeNotifierMu;
        if (_closeNotifierCh != null) this._closeNotifierCh = _closeNotifierCh;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_stream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamdott_http2stream.__type__godot_internaldotnetdothttpdotHttp_t_http2streamdotT_http2stream }) }, optional : false },
{ name : "_req", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false },
{ name : "_conn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverconndott_http2serverconn.__type__godot_internaldotnetdothttpdotHttp_t_http2serverconndotT_http2serverConn }) }, optional : false },
{ name : "_bw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false },
{ name : "_handlerHeader", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "_snapHeader", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "_trailers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_status", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_wroteHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sentHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_handlerDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_dirty", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sentContentLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_wroteBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_closeNotifierMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_closeNotifierCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_http2responseWriterState(
_stream,
_req,
_conn,
_bw,
_handlerHeader,
_snapHeader,
_trailers,
_status,
_wroteHeader,
_sentHeader,
_handlerDone,
_dirty,
_sentContentLen,
_wroteBytes,
_closeNotifierMu,
_closeNotifierCh);
    }
}

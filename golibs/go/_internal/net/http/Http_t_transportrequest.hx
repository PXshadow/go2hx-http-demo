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
@:structInit @:using(go._internal.net.http.Http_t_transportrequest_static_extension.T_transportRequest_static_extension) @:using(go._internal.net.http.Http_t_transportrequest_static_extension.T_transportRequest_static_extension) class T_transportRequest {
    @:embedded
    public var request : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var _extra : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _trace : go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace> = (null : go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>);
    public var _cancelKey : go._internal.net.http.Http_t_cancelkey.T_cancelKey = ({} : go._internal.net.http.Http_t_cancelkey.T_cancelKey);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _err : go.Error = (null : go.Error);
    public function new(?request:go.Ref<go._internal.net.http.Http_request.Request>, ?_extra:go._internal.net.http.Http_header.Header, ?_trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>, ?_cancelKey:go._internal.net.http.Http_t_cancelkey.T_cancelKey, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_err:go.Error) {
        if (request != null) this.request = request;
        if (_extra != null) this._extra = _extra;
        if (_trace != null) this._trace = _trace;
        if (_cancelKey != null) this._cancelKey = _cancelKey;
        if (_mu != null) this._mu = _mu;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "request", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false }, { name : "_extra", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "_trace", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace }) }, optional : false }, { name : "_cancelKey", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_cancelkeydott_cancelkey.__type__godot_internaldotnetdothttpdotHttp_t_cancelkeydotT_cancelKey }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public var addCookie(get, never) : go.Ref<go._internal.net.http.Http_cookie.Cookie> -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_addCookie():go.Ref<go._internal.net.http.Http_cookie.Cookie> -> Void return @:check32 this.request.addCookie;
    public var basicAuth(get, never) : () -> { var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_basicAuth():() -> { var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } return @:check32 this.request.basicAuth;
    public var clone(get, never) : go._internal.context.Context_context.Context -> go.Ref<go._internal.net.http.Http_request.Request>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_clone():go._internal.context.Context_context.Context -> go.Ref<go._internal.net.http.Http_request.Request> return @:check32 this.request.clone;
    public var context(get, never) : () -> go._internal.context.Context_context.Context;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_context():() -> go._internal.context.Context_context.Context return @:check32 this.request.context;
    public var cookie(get, never) : go.GoString -> { var _0 : go.Ref<go._internal.net.http.Http_cookie.Cookie>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_cookie():go.GoString -> { var _0 : go.Ref<go._internal.net.http.Http_cookie.Cookie>; var _1 : go.Error; } return @:check32 this.request.cookie;
    public var cookies(get, never) : () -> go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_cookies():() -> go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> return @:check32 this.request.cookies;
    public var formFile(get, never) : go.GoString -> { var _0 : go._internal.mime.multipart.Multipart_file.File; var _1 : go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_formFile():go.GoString -> { var _0 : go._internal.mime.multipart.Multipart_file.File; var _1 : go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>; var _2 : go.Error; } return @:check32 this.request.formFile;
    public var formValue(get, never) : go.GoString -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_formValue():go.GoString -> go.GoString return @:check32 this.request.formValue;
    public var multipartReader(get, never) : () -> { var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_multipartReader():() -> { var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } return @:check32 this.request.multipartReader;
    public var parseForm(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_parseForm():() -> go.Error return @:check32 this.request.parseForm;
    public var parseMultipartForm(get, never) : go.GoInt64 -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_parseMultipartForm():go.GoInt64 -> go.Error return @:check32 this.request.parseMultipartForm;
    public var postFormValue(get, never) : go.GoString -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_postFormValue():go.GoString -> go.GoString return @:check32 this.request.postFormValue;
    public var protoAtLeast(get, never) : (go.GoInt, go.GoInt) -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_protoAtLeast():(go.GoInt, go.GoInt) -> Bool return @:check32 this.request.protoAtLeast;
    public var referer(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_referer():() -> go.GoString return @:check32 this.request.referer;
    public var setBasicAuth(get, never) : (go.GoString, go.GoString) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setBasicAuth():(go.GoString, go.GoString) -> Void return @:check32 this.request.setBasicAuth;
    public var userAgent(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_userAgent():() -> go.GoString return @:check32 this.request.userAgent;
    public var withContext(get, never) : go._internal.context.Context_context.Context -> go.Ref<go._internal.net.http.Http_request.Request>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_withContext():go._internal.context.Context_context.Context -> go.Ref<go._internal.net.http.Http_request.Request> return @:check32 this.request.withContext;
    public var write(get, never) : go._internal.io.Io_writer.Writer -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go._internal.io.Io_writer.Writer -> go.Error return @:check32 this.request.write;
    public var writeProxy(get, never) : go._internal.io.Io_writer.Writer -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeProxy():go._internal.io.Io_writer.Writer -> go.Error return @:check32 this.request.writeProxy;
    public var _closeBody(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__closeBody():() -> go.Error return @:check32 this.request._closeBody;
    public var _expectsContinue(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__expectsContinue():() -> Bool return @:check32 this.request._expectsContinue;
    public var _isH2Upgrade(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__isH2Upgrade():() -> Bool return @:check32 this.request._isH2Upgrade;
    public var _isReplayable(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__isReplayable():() -> Bool return @:check32 this.request._isReplayable;
    public var _multipartReader(get, never) : Bool -> { var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__multipartReader():Bool -> { var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } return @:check32 this.request._multipartReader;
    public var _outgoingLength(get, never) : () -> go.GoInt64;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__outgoingLength():() -> go.GoInt64 return @:check32 this.request._outgoingLength;
    public var _requiresHTTP1(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__requiresHTTP1():() -> Bool return @:check32 this.request._requiresHTTP1;
    public var _wantsClose(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__wantsClose():() -> Bool return @:check32 this.request._wantsClose;
    public var _wantsHttp10KeepAlive(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__wantsHttp10KeepAlive():() -> Bool return @:check32 this.request._wantsHttp10KeepAlive;
    public var _write(get, never) : (go._internal.io.Io_writer.Writer, Bool, go._internal.net.http.Http_header.Header, () -> Bool) -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__write():(go._internal.io.Io_writer.Writer, Bool, go._internal.net.http.Http_header.Header, () -> Bool) -> go.Error return @:check32 this.request._write;
    public function __copy__() {
        return new T_transportRequest(request, _extra, _trace, _cancelKey, _mu, _err);
    }
}

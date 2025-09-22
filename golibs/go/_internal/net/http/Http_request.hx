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
@:structInit @:using(go._internal.net.http.Http_request_static_extension.Request_static_extension) @:using(go._internal.net.http.Http_request_static_extension.Request_static_extension) class Request {
    public var method : go.GoString = "";
    public var uRL : go.Ref<go._internal.net.url.Url_url.URL> = (null : go.Ref<go._internal.net.url.Url_url.URL>);
    public var proto : go.GoString = "";
    public var protoMajor : go.GoInt = 0;
    public var protoMinor : go.GoInt = 0;
    public var header : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var body : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var getBody : () -> { var _0 : go._internal.io.Io_readcloser.ReadCloser; var _1 : go.Error; } = null;
    public var contentLength : go.GoInt64 = 0;
    public var transferEncoding : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var close : Bool = false;
    public var host : go.GoString = "";
    public var form : go._internal.net.url.Url_values.Values = (null : go._internal.net.url.Url_values.Values);
    public var postForm : go._internal.net.url.Url_values.Values = (null : go._internal.net.url.Url_values.Values);
    public var multipartForm : go.Ref<go._internal.mime.multipart.Multipart_form.Form> = (null : go.Ref<go._internal.mime.multipart.Multipart_form.Form>);
    public var trailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var remoteAddr : go.GoString = "";
    public var requestURI : go.GoString = "";
    public var tLS : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState> = (null : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
    public var cancel : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var response : go.Ref<go._internal.net.http.Http_response.Response> = (null : go.Ref<go._internal.net.http.Http_response.Response>);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public function new(?method:go.GoString, ?uRL:go.Ref<go._internal.net.url.Url_url.URL>, ?proto:go.GoString, ?protoMajor:go.GoInt, ?protoMinor:go.GoInt, ?header:go._internal.net.http.Http_header.Header, ?body:go._internal.io.Io_readcloser.ReadCloser, ?getBody:() -> { var _0 : go._internal.io.Io_readcloser.ReadCloser; var _1 : go.Error; }, ?contentLength:go.GoInt64, ?transferEncoding:go.Slice<go.GoString>, ?close:Bool, ?host:go.GoString, ?form:go._internal.net.url.Url_values.Values, ?postForm:go._internal.net.url.Url_values.Values, ?multipartForm:go.Ref<go._internal.mime.multipart.Multipart_form.Form>, ?trailer:go._internal.net.http.Http_header.Header, ?remoteAddr:go.GoString, ?requestURI:go.GoString, ?tLS:go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>, ?cancel:go.Chan<{ }>, ?response:go.Ref<go._internal.net.http.Http_response.Response>, ?_ctx:go._internal.context.Context_context.Context) {
        if (method != null) this.method = method;
        if (uRL != null) this.uRL = uRL;
        if (proto != null) this.proto = proto;
        if (protoMajor != null) this.protoMajor = protoMajor;
        if (protoMinor != null) this.protoMinor = protoMinor;
        if (header != null) this.header = header;
        if (body != null) this.body = body;
        if (getBody != null) this.getBody = getBody;
        if (contentLength != null) this.contentLength = contentLength;
        if (transferEncoding != null) this.transferEncoding = transferEncoding;
        if (close != null) this.close = close;
        if (host != null) this.host = host;
        if (form != null) this.form = form;
        if (postForm != null) this.postForm = postForm;
        if (multipartForm != null) this.multipartForm = multipartForm;
        if (trailer != null) this.trailer = trailer;
        if (remoteAddr != null) this.remoteAddr = remoteAddr;
        if (requestURI != null) this.requestURI = requestURI;
        if (tLS != null) this.tLS = tLS;
        if (cancel != null) this.cancel = cancel;
        if (response != null) this.response = response;
        if (_ctx != null) this._ctx = _ctx;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "uRL", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }) }, optional : false },
{ name : "proto", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "protoMajor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "protoMinor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "body", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false },
{ name : "getBody", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "contentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "transferEncoding", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "close", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "host", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "form", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_valuesdotvalues.__type__godot_internaldotnetdoturldotUrl_valuesdotValues }, optional : false },
{ name : "postForm", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_valuesdotvalues.__type__godot_internaldotnetdoturldotUrl_valuesdotValues }, optional : false },
{ name : "multipartForm", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_formdotform.__type__godot_internaldotmimedotmultipartdotMultipart_formdotForm }) }, optional : false },
{ name : "trailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "remoteAddr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "requestURI", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "tLS", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState }) }, optional : false },
{ name : "cancel", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "response", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }) }, optional : false },
{ name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }])));
    public function __copy__() {
        return new Request(
method,
uRL,
proto,
protoMajor,
protoMinor,
header,
body,
getBody,
contentLength,
transferEncoding,
close,
host,
form,
postForm,
multipartForm,
trailer,
remoteAddr,
requestURI,
tLS,
cancel,
response,
_ctx);
    }
}

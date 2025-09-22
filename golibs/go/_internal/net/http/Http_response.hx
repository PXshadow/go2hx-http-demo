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
@:structInit @:using(go._internal.net.http.Http_response_static_extension.Response_static_extension) @:using(go._internal.net.http.Http_response_static_extension.Response_static_extension) class Response {
    public var status : go.GoString = "";
    public var statusCode : go.GoInt = 0;
    public var proto : go.GoString = "";
    public var protoMajor : go.GoInt = 0;
    public var protoMinor : go.GoInt = 0;
    public var header : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var body : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var contentLength : go.GoInt64 = 0;
    public var transferEncoding : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var close : Bool = false;
    public var uncompressed : Bool = false;
    public var trailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var request : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var tLS : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState> = (null : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
    public function new(?status:go.GoString, ?statusCode:go.GoInt, ?proto:go.GoString, ?protoMajor:go.GoInt, ?protoMinor:go.GoInt, ?header:go._internal.net.http.Http_header.Header, ?body:go._internal.io.Io_readcloser.ReadCloser, ?contentLength:go.GoInt64, ?transferEncoding:go.Slice<go.GoString>, ?close:Bool, ?uncompressed:Bool, ?trailer:go._internal.net.http.Http_header.Header, ?request:go.Ref<go._internal.net.http.Http_request.Request>, ?tLS:go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>) {
        if (status != null) this.status = status;
        if (statusCode != null) this.statusCode = statusCode;
        if (proto != null) this.proto = proto;
        if (protoMajor != null) this.protoMajor = protoMajor;
        if (protoMinor != null) this.protoMinor = protoMinor;
        if (header != null) this.header = header;
        if (body != null) this.body = body;
        if (contentLength != null) this.contentLength = contentLength;
        if (transferEncoding != null) this.transferEncoding = transferEncoding;
        if (close != null) this.close = close;
        if (uncompressed != null) this.uncompressed = uncompressed;
        if (trailer != null) this.trailer = trailer;
        if (request != null) this.request = request;
        if (tLS != null) this.tLS = tLS;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "status", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "statusCode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "proto", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "protoMajor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "protoMinor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "body", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false },
{ name : "contentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "transferEncoding", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "close", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "uncompressed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "trailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "request", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false },
{ name : "tLS", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState }) }, optional : false }])));
    public function __copy__() {
        return new Response(
status,
statusCode,
proto,
protoMajor,
protoMinor,
header,
body,
contentLength,
transferEncoding,
close,
uncompressed,
trailer,
request,
tLS);
    }
}

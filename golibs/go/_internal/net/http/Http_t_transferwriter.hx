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
@:structInit @:using(go._internal.net.http.Http_t_transferwriter_static_extension.T_transferWriter_static_extension) @:using(go._internal.net.http.Http_t_transferwriter_static_extension.T_transferWriter_static_extension) class T_transferWriter {
    public var method : go.GoString = "";
    public var body : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var bodyCloser : go._internal.io.Io_closer.Closer = (null : go._internal.io.Io_closer.Closer);
    public var responseToHEAD : Bool = false;
    public var contentLength : go.GoInt64 = 0;
    public var close : Bool = false;
    public var transferEncoding : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var header : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var trailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var isResponse : Bool = false;
    public var _bodyReadError : go.Error = (null : go.Error);
    public var flushHeaders : Bool = false;
    public var byteReadCh : go.Chan<go._internal.net.http.Http_t_readresult.T_readResult> = (null : go.Chan<go._internal.net.http.Http_t_readresult.T_readResult>);
    public function new(?method:go.GoString, ?body:go._internal.io.Io_reader.Reader, ?bodyCloser:go._internal.io.Io_closer.Closer, ?responseToHEAD:Bool, ?contentLength:go.GoInt64, ?close:Bool, ?transferEncoding:go.Slice<go.GoString>, ?header:go._internal.net.http.Http_header.Header, ?trailer:go._internal.net.http.Http_header.Header, ?isResponse:Bool, ?_bodyReadError:go.Error, ?flushHeaders:Bool, ?byteReadCh:go.Chan<go._internal.net.http.Http_t_readresult.T_readResult>) {
        if (method != null) this.method = method;
        if (body != null) this.body = body;
        if (bodyCloser != null) this.bodyCloser = bodyCloser;
        if (responseToHEAD != null) this.responseToHEAD = responseToHEAD;
        if (contentLength != null) this.contentLength = contentLength;
        if (close != null) this.close = close;
        if (transferEncoding != null) this.transferEncoding = transferEncoding;
        if (header != null) this.header = header;
        if (trailer != null) this.trailer = trailer;
        if (isResponse != null) this.isResponse = isResponse;
        if (_bodyReadError != null) this._bodyReadError = _bodyReadError;
        if (flushHeaders != null) this.flushHeaders = flushHeaders;
        if (byteReadCh != null) this.byteReadCh = byteReadCh;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "body", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false },
{ name : "bodyCloser", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_closerdotcloser.__type__godot_internaldotiodotIo_closerdotCloser }, optional : false },
{ name : "responseToHEAD", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "contentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "close", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "transferEncoding", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "trailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "isResponse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_bodyReadError", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "flushHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "byteReadCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readresultdott_readresult.__type__godot_internaldotnetdothttpdotHttp_t_readresultdotT_readResult }) }, optional : false }])));
    public function __copy__() {
        return new T_transferWriter(
method,
body,
bodyCloser,
responseToHEAD,
contentLength,
close,
transferEncoding,
header,
trailer,
isResponse,
_bodyReadError,
flushHeaders,
byteReadCh);
    }
}

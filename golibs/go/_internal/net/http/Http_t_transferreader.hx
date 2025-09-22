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
@:structInit @:using(go._internal.net.http.Http_t_transferreader_static_extension.T_transferReader_static_extension) @:using(go._internal.net.http.Http_t_transferreader_static_extension.T_transferReader_static_extension) class T_transferReader {
    public var header : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var statusCode : go.GoInt = 0;
    public var requestMethod : go.GoString = "";
    public var protoMajor : go.GoInt = 0;
    public var protoMinor : go.GoInt = 0;
    public var body : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var contentLength : go.GoInt64 = 0;
    public var chunked : Bool = false;
    public var close : Bool = false;
    public var trailer : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public function new(?header:go._internal.net.http.Http_header.Header, ?statusCode:go.GoInt, ?requestMethod:go.GoString, ?protoMajor:go.GoInt, ?protoMinor:go.GoInt, ?body:go._internal.io.Io_readcloser.ReadCloser, ?contentLength:go.GoInt64, ?chunked:Bool, ?close:Bool, ?trailer:go._internal.net.http.Http_header.Header) {
        if (header != null) this.header = header;
        if (statusCode != null) this.statusCode = statusCode;
        if (requestMethod != null) this.requestMethod = requestMethod;
        if (protoMajor != null) this.protoMajor = protoMajor;
        if (protoMinor != null) this.protoMinor = protoMinor;
        if (body != null) this.body = body;
        if (contentLength != null) this.contentLength = contentLength;
        if (chunked != null) this.chunked = chunked;
        if (close != null) this.close = close;
        if (trailer != null) this.trailer = trailer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "statusCode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "requestMethod", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "protoMajor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "protoMinor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "body", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false }, { name : "contentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "chunked", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "close", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "trailer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }])));
    public function __copy__() {
        return new T_transferReader(header, statusCode, requestMethod, protoMajor, protoMinor, body, contentLength, chunked, close, trailer);
    }
}

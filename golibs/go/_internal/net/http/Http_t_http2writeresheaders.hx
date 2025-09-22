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
@:structInit @:using(go._internal.net.http.Http_t_http2writeresheaders_static_extension.T_http2writeResHeaders_static_extension) @:using(go._internal.net.http.Http_t_http2writeresheaders_static_extension.T_http2writeResHeaders_static_extension) class T_http2writeResHeaders {
    public var _streamID : go.GoUInt32 = 0;
    public var _httpResCode : go.GoInt = 0;
    public var _h : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _trailers : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _endStream : Bool = false;
    public var _date : go.GoString = "";
    public var _contentType : go.GoString = "";
    public var _contentLength : go.GoString = "";
    public function new(?_streamID:go.GoUInt32, ?_httpResCode:go.GoInt, ?_h:go._internal.net.http.Http_header.Header, ?_trailers:go.Slice<go.GoString>, ?_endStream:Bool, ?_date:go.GoString, ?_contentType:go.GoString, ?_contentLength:go.GoString) {
        if (_streamID != null) this._streamID = _streamID;
        if (_httpResCode != null) this._httpResCode = _httpResCode;
        if (_h != null) this._h = _h;
        if (_trailers != null) this._trailers = _trailers;
        if (_endStream != null) this._endStream = _endStream;
        if (_date != null) this._date = _date;
        if (_contentType != null) this._contentType = _contentType;
        if (_contentLength != null) this._contentLength = _contentLength;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_streamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_httpResCode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_h", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "_trailers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "_endStream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_date", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_contentType", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_contentLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_http2writeResHeaders(_streamID, _httpResCode, _h, _trailers, _endStream, _date, _contentType, _contentLength);
    }
}

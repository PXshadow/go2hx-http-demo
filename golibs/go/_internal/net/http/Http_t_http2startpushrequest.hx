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
@:structInit @:using(go._internal.net.http.Http_t_http2startpushrequest_static_extension.T_http2startPushRequest_static_extension) @:using(go._internal.net.http.Http_t_http2startpushrequest_static_extension.T_http2startPushRequest_static_extension) class T_http2startPushRequest {
    public var _parent : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = (null : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>);
    public var _method : go.GoString = "";
    public var _url : go.Ref<go._internal.net.url.Url_url.URL> = (null : go.Ref<go._internal.net.url.Url_url.URL>);
    public var _header : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _done : go.Chan<go.Error> = (null : go.Chan<go.Error>);
    public function new(?_parent:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, ?_method:go.GoString, ?_url:go.Ref<go._internal.net.url.Url_url.URL>, ?_header:go._internal.net.http.Http_header.Header, ?_done:go.Chan<go.Error>) {
        if (_parent != null) this._parent = _parent;
        if (_method != null) this._method = _method;
        if (_url != null) this._url = _url;
        if (_header != null) this._header = _header;
        if (_done != null) this._done = _done;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_parent", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamdott_http2stream.__type__godot_internaldotnetdothttpdotHttp_t_http2streamdotT_http2stream }) }, optional : false }, { name : "_method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_url", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }) }, optional : false }, { name : "_header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }) }, optional : false }])));
    public function __copy__() {
        return new T_http2startPushRequest(_parent, _method, _url, _header, _done);
    }
}

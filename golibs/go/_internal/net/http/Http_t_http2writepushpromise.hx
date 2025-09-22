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
@:structInit @:using(go._internal.net.http.Http_t_http2writepushpromise_static_extension.T_http2writePushPromise_static_extension) @:using(go._internal.net.http.Http_t_http2writepushpromise_static_extension.T_http2writePushPromise_static_extension) class T_http2writePushPromise {
    public var _streamID : go.GoUInt32 = 0;
    public var _method : go.GoString = "";
    public var _url : go.Ref<go._internal.net.url.Url_url.URL> = (null : go.Ref<go._internal.net.url.Url_url.URL>);
    public var _h : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _allocatePromisedID : () -> { var _0 : go.GoUInt32; var _1 : go.Error; } = null;
    public var _promisedID : go.GoUInt32 = 0;
    public function new(?_streamID:go.GoUInt32, ?_method:go.GoString, ?_url:go.Ref<go._internal.net.url.Url_url.URL>, ?_h:go._internal.net.http.Http_header.Header, ?_allocatePromisedID:() -> { var _0 : go.GoUInt32; var _1 : go.Error; }, ?_promisedID:go.GoUInt32) {
        if (_streamID != null) this._streamID = _streamID;
        if (_method != null) this._method = _method;
        if (_url != null) this._url = _url;
        if (_h != null) this._h = _h;
        if (_allocatePromisedID != null) this._allocatePromisedID = _allocatePromisedID;
        if (_promisedID != null) this._promisedID = _promisedID;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_streamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_method", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_url", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }) }, optional : false }, { name : "_h", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "_allocatePromisedID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.basic(uint32_kind), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_promisedID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_http2writePushPromise(_streamID, _method, _url, _h, _allocatePromisedID, _promisedID);
    }
}

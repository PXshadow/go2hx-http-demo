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
@:structInit @:using(go._internal.net.http.Http_t_http2unstartedhandler_static_extension.T_http2unstartedHandler_static_extension) @:using(go._internal.net.http.Http_t_http2unstartedhandler_static_extension.T_http2unstartedHandler_static_extension) class T_http2unstartedHandler {
    public var _streamID : go.GoUInt32 = 0;
    public var _rw : go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = (null : go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>);
    public var _req : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var _handler : (go._internal.net.http.Http_responsewriter.ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void = null;
    public function new(?_streamID:go.GoUInt32, ?_rw:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, ?_req:go.Ref<go._internal.net.http.Http_request.Request>, ?_handler:(go._internal.net.http.Http_responsewriter.ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void) {
        if (_streamID != null) this._streamID = _streamID;
        if (_rw != null) this._rw = _rw;
        if (_req != null) this._req = _req;
        if (_handler != null) this._handler = _handler;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_streamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_rw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2responsewriterdott_http2responsewriter.__type__godot_internaldotnetdothttpdotHttp_t_http2responsewriterdotT_http2responseWriter }) }, optional : false }, { name : "_req", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false }, { name : "_handler", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_http2unstartedHandler(_streamID, _rw, _req, _handler);
    }
}

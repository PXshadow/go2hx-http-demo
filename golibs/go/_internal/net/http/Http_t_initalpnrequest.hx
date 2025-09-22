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
@:structInit @:using(go._internal.net.http.Http_t_initalpnrequest_static_extension.T_initALPNRequest_static_extension) @:using(go._internal.net.http.Http_t_initalpnrequest_static_extension.T_initALPNRequest_static_extension) class T_initALPNRequest {
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _c : go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>);
    public var _h : go._internal.net.http.Http_t_serverhandler.T_serverHandler = ({} : go._internal.net.http.Http_t_serverhandler.T_serverHandler);
    public function new(?_ctx:go._internal.context.Context_context.Context, ?_c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, ?_h:go._internal.net.http.Http_t_serverhandler.T_serverHandler) {
        if (_ctx != null) this._ctx = _ctx;
        if (_c != null) this._c = _c;
        if (_h != null) this._h = _h;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "_c", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn }) }, optional : false }, { name : "_h", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_serverhandlerdott_serverhandler.__type__godot_internaldotnetdothttpdotHttp_t_serverhandlerdotT_serverHandler }, optional : false }])));
    public function __copy__() {
        return new T_initALPNRequest(_ctx, _c, _h);
    }
}

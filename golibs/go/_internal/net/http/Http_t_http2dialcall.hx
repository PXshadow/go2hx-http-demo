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
@:structInit @:using(go._internal.net.http.Http_t_http2dialcall_static_extension.T_http2dialCall_static_extension) @:using(go._internal.net.http.Http_t_http2dialcall_static_extension.T_http2dialCall_static_extension) class T_http2dialCall {
    @:optional
    public var __0 : go._internal.net.http.Http_t_http2incomparable.T_http2incomparable = new go._internal.net.http.Http_t_http2incomparable.T_http2incomparable(0, 0, ...[for (i in 0 ... 0) null]);
    public var _p : go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = (null : go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>);
    public var _ctx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _done : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _res : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = (null : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>);
    public var _err : go.Error = (null : go.Error);
    public function new(?__0:go._internal.net.http.Http_t_http2incomparable.T_http2incomparable, ?_p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, ?_ctx:go._internal.context.Context_context.Context, ?_done:go.Chan<{ }>, ?_res:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, ?_err:go.Error) {
        if (__0 != null) this.__0 = __0;
        if (_p != null) this._p = _p;
        if (_ctx != null) this._ctx = _ctx;
        if (_done != null) this._done = _done;
        if (_res != null) this._res = _res;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2incomparabledott_http2incomparable.__type__godot_internaldotnetdothttpdotHttp_t_http2incomparabledotT_http2incomparable }, optional : false }, { name : "_p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2clientConnPool }) }, optional : false }, { name : "_ctx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_res", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_http2dialCall(__0, _p, _ctx, _done, _res, _err);
    }
}

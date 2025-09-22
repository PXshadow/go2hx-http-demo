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
@:structInit @:using(go._internal.net.http.Http_t_http2nodialclientconnpool_static_extension.T_http2noDialClientConnPool_static_extension) @:using(go._internal.net.http.Http_t_http2nodialclientconnpool_static_extension.T_http2noDialClientConnPool_static_extension) class T_http2noDialClientConnPool {
    @:embedded
    public var _http2clientConnPool : go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = (null : go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>);
    public function new(?_http2clientConnPool:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>) {
        if (_http2clientConnPool != null) this._http2clientConnPool = _http2clientConnPool;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_http2clientConnPool", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2clientConnPool }) }, optional : false }])));
    public var markDead(get, never) : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_markDead():go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> -> Void return @:check32 this._http2clientConnPool.markDead;
    public var _addConnIfNeeded(get, never) : (go.GoString, go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> { var _0 : Bool; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__addConnIfNeeded():(go.GoString, go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> { var _0 : Bool; var _1 : go.Error; } return @:check32 this._http2clientConnPool._addConnIfNeeded;
    public var _addConnLocked(get, never) : (go.GoString, go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__addConnLocked():(go.GoString, go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>) -> Void return @:check32 this._http2clientConnPool._addConnLocked;
    public var _closeIdleConnections(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__closeIdleConnections():() -> Void return @:check32 this._http2clientConnPool._closeIdleConnections;
    public var _getClientConn(get, never) : (go.Ref<go._internal.net.http.Http_request.Request>, go.GoString, Bool) -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__getClientConn():(go.Ref<go._internal.net.http.Http_request.Request>, go.GoString, Bool) -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:check32 this._http2clientConnPool._getClientConn;
    public var _getStartDialLocked(get, never) : (go._internal.context.Context_context.Context, go.GoString) -> go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__getStartDialLocked():(go._internal.context.Context_context.Context, go.GoString) -> go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall> return @:check32 this._http2clientConnPool._getStartDialLocked;
    public function __copy__() {
        return new T_http2noDialClientConnPool(_http2clientConnPool);
    }
}

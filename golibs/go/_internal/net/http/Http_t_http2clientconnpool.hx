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
@:interface typedef T_http2ClientConnPool = go.StructType & {
    /**
        * GetClientConn returns a specific HTTP/2 connection (usually
        * a TLS-TCP connection) to an HTTP/2 server. On success, the
        * returned ClientConn accounts for the upcoming RoundTrip
        * call, so the caller should not omit it. If the caller needs
        * to, ClientConn.RoundTrip can be called with a bogus
        * new(http.Request) to release the stream reservation.
        
        
    **/
    @:interfacetypeffun
    public dynamic function getClientConn(_req:go.Ref<go._internal.net.http.Http_request.Request>, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; };
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function markDead(_0:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void;
};
@:structInit @:using(go._internal.net.http.Http_t_http2clientconnpool_static_extension.T_http2clientConnPool_static_extension) @:using(go._internal.net.http.Http_t_http2clientconnpool_static_extension.T_http2clientConnPool_static_extension) class T_http2clientConnPool {
    public var _t : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = (null : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _conns : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>> = (null : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>>);
    public var _dialing : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>> = (null : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>>);
    public var _keys : go.GoMap<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, go.Slice<go.GoString>> = (null : go.GoMap<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, go.Slice<go.GoString>>);
    public var _addConnCalls : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>> = (null : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>>);
    public function new(?_t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_conns:go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>>, ?_dialing:go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>>, ?_keys:go.GoMap<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, go.Slice<go.GoString>>, ?_addConnCalls:go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>>) {
        if (_t != null) this._t = _t;
        if (_mu != null) this._mu = _mu;
        if (_conns != null) this._conns = _conns;
        if (_dialing != null) this._dialing = _dialing;
        if (_keys != null) this._keys = _keys;
        if (_addConnCalls != null) this._addConnCalls = _addConnCalls;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_t", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportdott_http2transport.__type__godot_internaldotnetdothttpdotHttp_t_http2transportdotT_http2Transport }) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_conns", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }) }) }) }, optional : false }, { name : "_dialing", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2dialcalldott_http2dialcall.__type__godot_internaldotnetdothttpdotHttp_t_http2dialcalldotT_http2dialCall }) }) }, optional : false }, { name : "_keys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }) }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }) }, optional : false }, { name : "_addConnCalls", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2addconncalldott_http2addconncall.__type__godot_internaldotnetdothttpdotHttp_t_http2addconncalldotT_http2addConnCall }) }) }, optional : false }])));
    public function __copy__() {
        return new T_http2clientConnPool(_t, _mu, _conns, _dialing, _keys, _addConnCalls);
    }
}

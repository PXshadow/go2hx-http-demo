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
class Server_asInterface {
    @:keep
    public dynamic function _onceSetNextProtoDefaults():Void @:_0 __self__.value._onceSetNextProtoDefaults();
    @:keep
    public dynamic function _onceSetNextProtoDefaults_Serve():Void @:_0 __self__.value._onceSetNextProtoDefaults_Serve();
    @:keep
    public dynamic function _setupHTTP2_Serve():go.Error return @:_0 __self__.value._setupHTTP2_Serve();
    @:keep
    public dynamic function _setupHTTP2_ServeTLS():go.Error return @:_0 __self__.value._setupHTTP2_ServeTLS();
    @:keep
    public dynamic function listenAndServeTLS(_certFile:go.GoString, _keyFile:go.GoString):go.Error return @:_0 __self__.value.listenAndServeTLS(_certFile, _keyFile);
    @:keep
    public dynamic function _logf(_format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._logf(_format, ..._args);
    @:keep
    public dynamic function setKeepAlivesEnabled(_v:Bool):Void @:_0 __self__.value.setKeepAlivesEnabled(_v);
    @:keep
    public dynamic function _shuttingDown():Bool return @:_0 __self__.value._shuttingDown();
    @:keep
    public dynamic function _doKeepAlives():Bool return @:_0 __self__.value._doKeepAlives();
    @:keep
    public dynamic function _readHeaderTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._readHeaderTimeout();
    @:keep
    public dynamic function _idleTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._idleTimeout();
    @:keep
    public dynamic function _trackConn(_c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, _add:Bool):Void @:_0 __self__.value._trackConn(_c, _add);
    @:keep
    public dynamic function _trackListener(_ln:go.Ref<go._internal.net.Net_listener.Listener>, _add:Bool):Bool return @:_0 __self__.value._trackListener(_ln, _add);
    @:keep
    public dynamic function serveTLS(_l:go._internal.net.Net_listener.Listener, _certFile:go.GoString, _keyFile:go.GoString):go.Error return @:_0 __self__.value.serveTLS(_l, _certFile, _keyFile);
    @:keep
    public dynamic function serve(_l:go._internal.net.Net_listener.Listener):go.Error return @:_0 __self__.value.serve(_l);
    @:keep
    public dynamic function _shouldConfigureHTTP2ForServe():Bool return @:_0 __self__.value._shouldConfigureHTTP2ForServe();
    @:keep
    public dynamic function listenAndServe():go.Error return @:_0 __self__.value.listenAndServe();
    @:keep
    public dynamic function _closeListenersLocked():go.Error return @:_0 __self__.value._closeListenersLocked();
    @:keep
    public dynamic function _closeIdleConns():Bool return @:_0 __self__.value._closeIdleConns();
    @:keep
    public dynamic function registerOnShutdown(_f:() -> Void):Void @:_0 __self__.value.registerOnShutdown(_f);
    @:keep
    public dynamic function shutdown(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value.shutdown(_ctx);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function _tlsHandshakeTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._tlsHandshakeTimeout();
    @:keep
    public dynamic function _initialReadLimitSize():go.GoInt64 return @:_0 __self__.value._initialReadLimitSize();
    @:keep
    public dynamic function _maxHeaderBytes():go.GoInt return @:_0 __self__.value._maxHeaderBytes();
    @:keep
    public dynamic function _newConn(_rwc:go._internal.net.Net_conn.Conn):go.Ref<go._internal.net.http.Http_t_conn.T_conn> return @:_0 __self__.value._newConn(_rwc);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_serverpointer.ServerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

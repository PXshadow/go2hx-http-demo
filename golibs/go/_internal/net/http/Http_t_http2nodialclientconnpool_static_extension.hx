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
@:keep @:allow(go._internal.net.http.Http.T_http2noDialClientConnPool_asInterface) class T_http2noDialClientConnPool_static_extension {
    @:keep
    @:tdfield
    static public function getClientConn( _p:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool, _req:go.Ref<go._internal.net.http.Http_request.Request>, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } {
        @:recv var _p:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool = _p?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1006"
        return _p._getClientConn(_req, _addr?.__copy__(), false);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _getStartDialLocked( __self__:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool, _0:go._internal.context.Context_context.Context, _1:go.GoString):go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall> return @:_5 __self__._getStartDialLocked(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _getClientConn( __self__:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool, _0:go.Ref<go._internal.net.http.Http_request.Request>, _1:go.GoString, _2:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_5 __self__._getClientConn(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _closeIdleConnections( __self__:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool):Void return @:_5 __self__._closeIdleConnections();
    @:embedded
    @:embeddededffieldsffun
    public static function _addConnLocked( __self__:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool, _0:go.GoString, _1:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void return @:_5 __self__._addConnLocked(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _addConnIfNeeded( __self__:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool, _0:go.GoString, _1:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _2:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : Bool; var _1 : go.Error; } return @:_5 __self__._addConnIfNeeded(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function markDead( __self__:go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool, _0:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void return @:_5 __self__.markDead(_0);
}

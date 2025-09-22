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
class T_http2noDialClientConnPool_asInterface {
    @:keep
    public dynamic function getClientConn(_req:go.Ref<go._internal.net.http.Http_request.Request>, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_0 __self__.value.getClientConn(_req, _addr);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _getStartDialLocked(_0:go._internal.context.Context_context.Context, _1:go.GoString):go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall> return @:_0 __self__.value._getStartDialLocked(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _getClientConn(_0:go.Ref<go._internal.net.http.Http_request.Request>, _1:go.GoString, _2:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_0 __self__.value._getClientConn(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _closeIdleConnections():Void @:_0 __self__.value._closeIdleConnections();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _addConnLocked(_0:go.GoString, _1:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void @:_0 __self__.value._addConnLocked(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _addConnIfNeeded(_0:go.GoString, _1:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _2:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : Bool; var _1 : go.Error; } return @:_0 __self__.value._addConnIfNeeded(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function markDead(_0:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void @:_0 __self__.value.markDead(_0);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2nodialclientconnpoolpointer.T_http2noDialClientConnPoolPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

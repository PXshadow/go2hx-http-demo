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
class T_http2noDialH2RoundTripper_asInterface {
    @:keep
    public dynamic function roundTrip(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.roundTrip(_req);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _vlogf(_0:go.GoString, _1:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._vlogf(_0, ..._1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _pingTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._pingTimeout();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _newTLSConfig(_0:go.GoString):go.Ref<go._internal.crypto.tls.Tls_config.Config> return @:_0 __self__.value._newTLSConfig(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _newClientConn(_0:go._internal.net.Net_conn.Conn, _1:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_0 __self__.value._newClientConn(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _maxHeaderListSize():go.GoUInt32 return @:_0 __self__.value._maxHeaderListSize();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _maxFrameReadSize():go.GoUInt32 return @:_0 __self__.value._maxFrameReadSize();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _maxEncoderHeaderTableSize():go.GoUInt32 return @:_0 __self__.value._maxEncoderHeaderTableSize();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _maxDecoderHeaderTableSize():go.GoUInt32 return @:_0 __self__.value._maxDecoderHeaderTableSize();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _logf(_0:go.GoString, _1:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._logf(_0, ..._1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _initConnPool():Void @:_0 __self__.value._initConnPool();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _idleConnTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._idleConnTimeout();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _expectContinueTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._expectContinueTimeout();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _disableKeepAlives():Bool return @:_0 __self__.value._disableKeepAlives();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _disableCompression():Bool return @:_0 __self__.value._disableCompression();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _dialTLSWithContext(_0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString, _3:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } return @:_0 __self__.value._dialTLSWithContext(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _dialTLS(_0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString, _3:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value._dialTLS(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _dialClientConn(_0:go._internal.context.Context_context.Context, _1:go.GoString, _2:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_0 __self__.value._dialClientConn(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _connPool():go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool return @:_0 __self__.value._connPool();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function roundTripOpt(_0:go.Ref<go._internal.net.http.Http_request.Request>, _1:go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.roundTripOpt(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function newClientConn(_0:go._internal.net.Net_conn.Conn):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_0 __self__.value.newClientConn(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function closeIdleConnections():Void @:_0 __self__.value.closeIdleConnections();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2nodialh2roundtripperpointer.T_http2noDialH2RoundTripperPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

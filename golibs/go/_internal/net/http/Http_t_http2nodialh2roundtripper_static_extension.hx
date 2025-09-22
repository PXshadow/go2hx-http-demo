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
@:keep @:allow(go._internal.net.http.Http.T_http2noDialH2RoundTripper_asInterface) class T_http2noDialH2RoundTripper_static_extension {
    @:keep
    @:tdfield
    static public function roundTrip( _rt:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _rt:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper = _rt?.__copy__();
        var __tmp__ = _rt._http2Transport.roundTrip(_req), _res:go.Ref<go._internal.net.http.Http_response.Response> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10203"
        if (go._internal.net.http.Http__http2isnocachedconnerror._http2isNoCachedConnError(_err)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10204"
            return { _0 : null, _1 : go._internal.net.http.Http_errskipaltprotocol.errSkipAltProtocol };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10206"
        return { _0 : _res, _1 : _err };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _vlogf( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go.GoString, _1:haxe.Rest<go.AnyInterface>):Void return @:_5 __self__._vlogf(_0, ...[for (i in _1) i]);
    @:embedded
    @:embeddededffieldsffun
    public static function _pingTimeout( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go._internal.time.Time_duration.Duration return @:_5 __self__._pingTimeout();
    @:embedded
    @:embeddededffieldsffun
    public static function _newTLSConfig( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go.GoString):go.Ref<go._internal.crypto.tls.Tls_config.Config> return @:_5 __self__._newTLSConfig(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _newClientConn( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go._internal.net.Net_conn.Conn, _1:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_5 __self__._newClientConn(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _maxHeaderListSize( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go.GoUInt32 return @:_5 __self__._maxHeaderListSize();
    @:embedded
    @:embeddededffieldsffun
    public static function _maxFrameReadSize( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go.GoUInt32 return @:_5 __self__._maxFrameReadSize();
    @:embedded
    @:embeddededffieldsffun
    public static function _maxEncoderHeaderTableSize( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go.GoUInt32 return @:_5 __self__._maxEncoderHeaderTableSize();
    @:embedded
    @:embeddededffieldsffun
    public static function _maxDecoderHeaderTableSize( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go.GoUInt32 return @:_5 __self__._maxDecoderHeaderTableSize();
    @:embedded
    @:embeddededffieldsffun
    public static function _logf( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go.GoString, _1:haxe.Rest<go.AnyInterface>):Void return @:_5 __self__._logf(_0, ...[for (i in _1) i]);
    @:embedded
    @:embeddededffieldsffun
    public static function _initConnPool( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):Void return @:_5 __self__._initConnPool();
    @:embedded
    @:embeddededffieldsffun
    public static function _idleConnTimeout( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go._internal.time.Time_duration.Duration return @:_5 __self__._idleConnTimeout();
    @:embedded
    @:embeddededffieldsffun
    public static function _expectContinueTimeout( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go._internal.time.Time_duration.Duration return @:_5 __self__._expectContinueTimeout();
    @:embedded
    @:embeddededffieldsffun
    public static function _disableKeepAlives( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):Bool return @:_5 __self__._disableKeepAlives();
    @:embedded
    @:embeddededffieldsffun
    public static function _disableCompression( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):Bool return @:_5 __self__._disableCompression();
    @:embedded
    @:embeddededffieldsffun
    public static function _dialTLSWithContext( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString, _3:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } return @:_5 __self__._dialTLSWithContext(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public static function _dialTLS( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString, _3:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_5 __self__._dialTLS(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public static function _dialClientConn( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go._internal.context.Context_context.Context, _1:go.GoString, _2:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_5 __self__._dialClientConn(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _connPool( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool return @:_5 __self__._connPool();
    @:embedded
    @:embeddededffieldsffun
    public static function roundTripOpt( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go.Ref<go._internal.net.http.Http_request.Request>, _1:go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_5 __self__.roundTripOpt(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function newClientConn( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper, _0:go._internal.net.Net_conn.Conn):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:_5 __self__.newClientConn(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function closeIdleConnections( __self__:go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper):Void return @:_5 __self__.closeIdleConnections();
}

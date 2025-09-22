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
@:structInit @:using(go._internal.net.http.Http_t_http2nodialh2roundtripper_static_extension.T_http2noDialH2RoundTripper_static_extension) @:using(go._internal.net.http.Http_t_http2nodialh2roundtripper_static_extension.T_http2noDialH2RoundTripper_static_extension) class T_http2noDialH2RoundTripper {
    @:embedded
    public var _http2Transport : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = (null : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>);
    public function new(?_http2Transport:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>) {
        if (_http2Transport != null) this._http2Transport = _http2Transport;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_http2Transport", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportdott_http2transport.__type__godot_internaldotnetdothttpdotHttp_t_http2transportdotT_http2Transport }) }, optional : false }])));
    public var closeIdleConnections(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_closeIdleConnections():() -> Void return @:check32 this._http2Transport.closeIdleConnections;
    public var newClientConn(get, never) : go._internal.net.Net_conn.Conn -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_newClientConn():go._internal.net.Net_conn.Conn -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:check32 this._http2Transport.newClientConn;
    public var roundTripOpt(get, never) : (go.Ref<go._internal.net.http.Http_request.Request>, go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt) -> { var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_roundTripOpt():(go.Ref<go._internal.net.http.Http_request.Request>, go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt) -> { var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:check32 this._http2Transport.roundTripOpt;
    public var _connPool(get, never) : () -> go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__connPool():() -> go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool return @:check32 this._http2Transport._connPool;
    public var _dialClientConn(get, never) : (go._internal.context.Context_context.Context, go.GoString, Bool) -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__dialClientConn():(go._internal.context.Context_context.Context, go.GoString, Bool) -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:check32 this._http2Transport._dialClientConn;
    public var _dialTLS(get, never) : (go._internal.context.Context_context.Context, go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__dialTLS():(go._internal.context.Context_context.Context, go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:check32 this._http2Transport._dialTLS;
    public var _dialTLSWithContext(get, never) : (go._internal.context.Context_context.Context, go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__dialTLSWithContext():(go._internal.context.Context_context.Context, go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } return @:check32 this._http2Transport._dialTLSWithContext;
    public var _disableCompression(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__disableCompression():() -> Bool return @:check32 this._http2Transport._disableCompression;
    public var _disableKeepAlives(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__disableKeepAlives():() -> Bool return @:check32 this._http2Transport._disableKeepAlives;
    public var _expectContinueTimeout(get, never) : () -> go._internal.time.Time_duration.Duration;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__expectContinueTimeout():() -> go._internal.time.Time_duration.Duration return @:check32 this._http2Transport._expectContinueTimeout;
    public var _idleConnTimeout(get, never) : () -> go._internal.time.Time_duration.Duration;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__idleConnTimeout():() -> go._internal.time.Time_duration.Duration return @:check32 this._http2Transport._idleConnTimeout;
    public var _initConnPool(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__initConnPool():() -> Void return @:check32 this._http2Transport._initConnPool;
    public var _logf(get, never) : (go.GoString, haxe.Rest<go.AnyInterface>) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__logf():(go.GoString, haxe.Rest<go.AnyInterface>) -> Void return @:check32 this._http2Transport._logf;
    public var _maxDecoderHeaderTableSize(get, never) : () -> go.GoUInt32;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__maxDecoderHeaderTableSize():() -> go.GoUInt32 return @:check32 this._http2Transport._maxDecoderHeaderTableSize;
    public var _maxEncoderHeaderTableSize(get, never) : () -> go.GoUInt32;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__maxEncoderHeaderTableSize():() -> go.GoUInt32 return @:check32 this._http2Transport._maxEncoderHeaderTableSize;
    public var _maxFrameReadSize(get, never) : () -> go.GoUInt32;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__maxFrameReadSize():() -> go.GoUInt32 return @:check32 this._http2Transport._maxFrameReadSize;
    public var _maxHeaderListSize(get, never) : () -> go.GoUInt32;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__maxHeaderListSize():() -> go.GoUInt32 return @:check32 this._http2Transport._maxHeaderListSize;
    public var _newClientConn(get, never) : (go._internal.net.Net_conn.Conn, Bool) -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__newClientConn():(go._internal.net.Net_conn.Conn, Bool) -> { var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return @:check32 this._http2Transport._newClientConn;
    public var _newTLSConfig(get, never) : go.GoString -> go.Ref<go._internal.crypto.tls.Tls_config.Config>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__newTLSConfig():go.GoString -> go.Ref<go._internal.crypto.tls.Tls_config.Config> return @:check32 this._http2Transport._newTLSConfig;
    public var _pingTimeout(get, never) : () -> go._internal.time.Time_duration.Duration;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pingTimeout():() -> go._internal.time.Time_duration.Duration return @:check32 this._http2Transport._pingTimeout;
    public var _vlogf(get, never) : (go.GoString, haxe.Rest<go.AnyInterface>) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__vlogf():(go.GoString, haxe.Rest<go.AnyInterface>) -> Void return @:check32 this._http2Transport._vlogf;
    public function __copy__() {
        return new T_http2noDialH2RoundTripper(_http2Transport);
    }
}

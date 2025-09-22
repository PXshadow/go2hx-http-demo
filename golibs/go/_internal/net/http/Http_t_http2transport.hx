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
@:structInit @:using(go._internal.net.http.Http_t_http2transport_static_extension.T_http2Transport_static_extension) @:using(go._internal.net.http.Http_t_http2transport_static_extension.T_http2Transport_static_extension) class T_http2Transport {
    public var dialTLSContext : (go._internal.context.Context_context.Context, go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var dialTLS : (go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var tLSClientConfig : go.Ref<go._internal.crypto.tls.Tls_config.Config> = (null : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
    public var connPool : go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool = (null : go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool);
    public var disableCompression : Bool = false;
    public var allowHTTP : Bool = false;
    public var maxHeaderListSize : go.GoUInt32 = 0;
    public var maxReadFrameSize : go.GoUInt32 = 0;
    public var maxDecoderHeaderTableSize : go.GoUInt32 = 0;
    public var maxEncoderHeaderTableSize : go.GoUInt32 = 0;
    public var strictMaxConcurrentStreams : Bool = false;
    public var readIdleTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var pingTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var writeByteTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var countError : go.GoString -> Void = null;
    public var _t1 : go.Ref<go._internal.net.http.Http_transport.Transport> = (null : go.Ref<go._internal.net.http.Http_transport.Transport>);
    public var _connPoolOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _connPoolOrDef : go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool = (null : go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool);
    public function new(?dialTLSContext:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?dialTLS:(go.GoString, go.GoString, go.Ref<go._internal.crypto.tls.Tls_config.Config>) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?tLSClientConfig:go.Ref<go._internal.crypto.tls.Tls_config.Config>, ?connPool:go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool, ?disableCompression:Bool, ?allowHTTP:Bool, ?maxHeaderListSize:go.GoUInt32, ?maxReadFrameSize:go.GoUInt32, ?maxDecoderHeaderTableSize:go.GoUInt32, ?maxEncoderHeaderTableSize:go.GoUInt32, ?strictMaxConcurrentStreams:Bool, ?readIdleTimeout:go._internal.time.Time_duration.Duration, ?pingTimeout:go._internal.time.Time_duration.Duration, ?writeByteTimeout:go._internal.time.Time_duration.Duration, ?countError:go.GoString -> Void, ?_t1:go.Ref<go._internal.net.http.Http_transport.Transport>, ?_connPoolOnce:go._internal.sync.Sync_once.Once, ?_connPoolOrDef:go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool) {
        if (dialTLSContext != null) this.dialTLSContext = dialTLSContext;
        if (dialTLS != null) this.dialTLS = dialTLS;
        if (tLSClientConfig != null) this.tLSClientConfig = tLSClientConfig;
        if (connPool != null) this.connPool = connPool;
        if (disableCompression != null) this.disableCompression = disableCompression;
        if (allowHTTP != null) this.allowHTTP = allowHTTP;
        if (maxHeaderListSize != null) this.maxHeaderListSize = maxHeaderListSize;
        if (maxReadFrameSize != null) this.maxReadFrameSize = maxReadFrameSize;
        if (maxDecoderHeaderTableSize != null) this.maxDecoderHeaderTableSize = maxDecoderHeaderTableSize;
        if (maxEncoderHeaderTableSize != null) this.maxEncoderHeaderTableSize = maxEncoderHeaderTableSize;
        if (strictMaxConcurrentStreams != null) this.strictMaxConcurrentStreams = strictMaxConcurrentStreams;
        if (readIdleTimeout != null) this.readIdleTimeout = readIdleTimeout;
        if (pingTimeout != null) this.pingTimeout = pingTimeout;
        if (writeByteTimeout != null) this.writeByteTimeout = writeByteTimeout;
        if (countError != null) this.countError = countError;
        if (_t1 != null) this._t1 = _t1;
        if (_connPoolOnce != null) this._connPoolOnce = _connPoolOnce;
        if (_connPoolOrDef != null) this._connPoolOrDef = _connPoolOrDef;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "dialTLSContext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dialTLS", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "tLSClientConfig", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig }) }, optional : false },
{ name : "connPool", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2ClientConnPool }, optional : false },
{ name : "disableCompression", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "allowHTTP", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "maxHeaderListSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "maxReadFrameSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "maxDecoderHeaderTableSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "maxEncoderHeaderTableSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "strictMaxConcurrentStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "readIdleTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "pingTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "writeByteTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "countError", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_t1", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_transportdottransport.__type__godot_internaldotnetdothttpdotHttp_transportdotTransport }) }, optional : false },
{ name : "_connPoolOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false },
{ name : "_connPoolOrDef", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2ClientConnPool }, optional : false }])));
    public function __copy__() {
        return new T_http2Transport(
dialTLSContext,
dialTLS,
tLSClientConfig,
connPool,
disableCompression,
allowHTTP,
maxHeaderListSize,
maxReadFrameSize,
maxDecoderHeaderTableSize,
maxEncoderHeaderTableSize,
strictMaxConcurrentStreams,
readIdleTimeout,
pingTimeout,
writeByteTimeout,
countError,
_t1,
_connPoolOnce,
_connPoolOrDef);
    }
}

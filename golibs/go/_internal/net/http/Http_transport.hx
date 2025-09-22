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
@:structInit @:using(go._internal.net.http.Http_transport_static_extension.Transport_static_extension) @:using(go._internal.net.http.Http_transport_static_extension.Transport_static_extension) class Transport {
    public var _idleMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _closeIdle : Bool = false;
    public var _idleConn : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>> = (({
        final x:go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>> = null;
        cast x;
    } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>>));
    public var _idleConnWait : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = (({
        final x:go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = null;
        cast x;
    } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>));
    public var _idleLRU : go._internal.net.http.Http_t_connlru.T_connLRU = ({} : go._internal.net.http.Http_t_connlru.T_connLRU);
    public var _reqMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _reqCanceler : go.GoMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void> = (({
        final x:go.GoMap.GoObjectMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void> = null;
        cast x;
    } : go.GoMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void>));
    public var _altMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _altProto : go._internal.sync.atomic_.Atomic__value.Value = ({} : go._internal.sync.atomic_.Atomic__value.Value);
    public var _connsPerHostMu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _connsPerHost : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt> = (({
        final x:go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt> = null;
        cast x;
    } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt>));
    public var _connsPerHostWait : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = (({
        final x:go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = null;
        cast x;
    } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>));
    public var proxy : go.Ref<go._internal.net.http.Http_request.Request> -> { var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } = null;
    public var onProxyConnectResponse : (go._internal.context.Context_context.Context, go.Ref<go._internal.net.url.Url_url.URL>, go.Ref<go._internal.net.http.Http_request.Request>, go.Ref<go._internal.net.http.Http_response.Response>) -> go.Error = null;
    public var dialContext : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var dial : (go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var dialTLSContext : (go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var dialTLS : (go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } = null;
    public var tLSClientConfig : go.Ref<go._internal.crypto.tls.Tls_config.Config> = (null : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
    public var tLSHandshakeTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var disableKeepAlives : Bool = false;
    public var disableCompression : Bool = false;
    public var maxIdleConns : go.GoInt = 0;
    public var maxIdleConnsPerHost : go.GoInt = 0;
    public var maxConnsPerHost : go.GoInt = 0;
    public var idleConnTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var responseHeaderTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var expectContinueTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var tLSNextProto : go.GoMap<go.GoString, (go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper> = (null : go.GoMap<go.GoString, (go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper>);
    public var proxyConnectHeader : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var getProxyConnectHeader : (go._internal.context.Context_context.Context, go.Ref<go._internal.net.url.Url_url.URL>, go.GoString) -> { var _0 : go._internal.net.http.Http_header.Header; var _1 : go.Error; } = null;
    public var maxResponseHeaderBytes : go.GoInt64 = 0;
    public var writeBufferSize : go.GoInt = 0;
    public var readBufferSize : go.GoInt = 0;
    public var _nextProtoOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _h2transport : go._internal.net.http.Http_t_h2transport.T_h2Transport = (null : go._internal.net.http.Http_t_h2transport.T_h2Transport);
    public var _tlsNextProtoWasNil : Bool = false;
    public var forceAttemptHTTP2 : Bool = false;
    public function new(?_idleMu:go._internal.sync.Sync_mutex.Mutex, ?_closeIdle:Bool, ?_idleConn:go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>>, ?_idleConnWait:go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>, ?_idleLRU:go._internal.net.http.Http_t_connlru.T_connLRU, ?_reqMu:go._internal.sync.Sync_mutex.Mutex, ?_reqCanceler:go.GoMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void>, ?_altMu:go._internal.sync.Sync_mutex.Mutex, ?_altProto:go._internal.sync.atomic_.Atomic__value.Value, ?_connsPerHostMu:go._internal.sync.Sync_mutex.Mutex, ?_connsPerHost:go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt>, ?_connsPerHostWait:go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>, ?proxy:go.Ref<go._internal.net.http.Http_request.Request> -> { var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; }, ?onProxyConnectResponse:(go._internal.context.Context_context.Context, go.Ref<go._internal.net.url.Url_url.URL>, go.Ref<go._internal.net.http.Http_request.Request>, go.Ref<go._internal.net.http.Http_response.Response>) -> go.Error, ?dialContext:(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?dial:(go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?dialTLSContext:(go._internal.context.Context_context.Context, go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?dialTLS:(go.GoString, go.GoString) -> { var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; }, ?tLSClientConfig:go.Ref<go._internal.crypto.tls.Tls_config.Config>, ?tLSHandshakeTimeout:go._internal.time.Time_duration.Duration, ?disableKeepAlives:Bool, ?disableCompression:Bool, ?maxIdleConns:go.GoInt, ?maxIdleConnsPerHost:go.GoInt, ?maxConnsPerHost:go.GoInt, ?idleConnTimeout:go._internal.time.Time_duration.Duration, ?responseHeaderTimeout:go._internal.time.Time_duration.Duration, ?expectContinueTimeout:go._internal.time.Time_duration.Duration, ?tLSNextProto:go.GoMap<go.GoString, (go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper>, ?proxyConnectHeader:go._internal.net.http.Http_header.Header, ?getProxyConnectHeader:(go._internal.context.Context_context.Context, go.Ref<go._internal.net.url.Url_url.URL>, go.GoString) -> { var _0 : go._internal.net.http.Http_header.Header; var _1 : go.Error; }, ?maxResponseHeaderBytes:go.GoInt64, ?writeBufferSize:go.GoInt, ?readBufferSize:go.GoInt, ?_nextProtoOnce:go._internal.sync.Sync_once.Once, ?_h2transport:go._internal.net.http.Http_t_h2transport.T_h2Transport, ?_tlsNextProtoWasNil:Bool, ?forceAttemptHTTP2:Bool) {
        if (_idleMu != null) this._idleMu = _idleMu;
        if (_closeIdle != null) this._closeIdle = _closeIdle;
        if (_idleConn != null) this._idleConn = _idleConn;
        if (_idleConnWait != null) this._idleConnWait = _idleConnWait;
        if (_idleLRU != null) this._idleLRU = _idleLRU;
        if (_reqMu != null) this._reqMu = _reqMu;
        if (_reqCanceler != null) this._reqCanceler = _reqCanceler;
        if (_altMu != null) this._altMu = _altMu;
        if (_altProto != null) this._altProto = _altProto;
        if (_connsPerHostMu != null) this._connsPerHostMu = _connsPerHostMu;
        if (_connsPerHost != null) this._connsPerHost = _connsPerHost;
        if (_connsPerHostWait != null) this._connsPerHostWait = _connsPerHostWait;
        if (proxy != null) this.proxy = proxy;
        if (onProxyConnectResponse != null) this.onProxyConnectResponse = onProxyConnectResponse;
        if (dialContext != null) this.dialContext = dialContext;
        if (dial != null) this.dial = dial;
        if (dialTLSContext != null) this.dialTLSContext = dialTLSContext;
        if (dialTLS != null) this.dialTLS = dialTLS;
        if (tLSClientConfig != null) this.tLSClientConfig = tLSClientConfig;
        if (tLSHandshakeTimeout != null) this.tLSHandshakeTimeout = tLSHandshakeTimeout;
        if (disableKeepAlives != null) this.disableKeepAlives = disableKeepAlives;
        if (disableCompression != null) this.disableCompression = disableCompression;
        if (maxIdleConns != null) this.maxIdleConns = maxIdleConns;
        if (maxIdleConnsPerHost != null) this.maxIdleConnsPerHost = maxIdleConnsPerHost;
        if (maxConnsPerHost != null) this.maxConnsPerHost = maxConnsPerHost;
        if (idleConnTimeout != null) this.idleConnTimeout = idleConnTimeout;
        if (responseHeaderTimeout != null) this.responseHeaderTimeout = responseHeaderTimeout;
        if (expectContinueTimeout != null) this.expectContinueTimeout = expectContinueTimeout;
        if (tLSNextProto != null) this.tLSNextProto = tLSNextProto;
        if (proxyConnectHeader != null) this.proxyConnectHeader = proxyConnectHeader;
        if (getProxyConnectHeader != null) this.getProxyConnectHeader = getProxyConnectHeader;
        if (maxResponseHeaderBytes != null) this.maxResponseHeaderBytes = maxResponseHeaderBytes;
        if (writeBufferSize != null) this.writeBufferSize = writeBufferSize;
        if (readBufferSize != null) this.readBufferSize = readBufferSize;
        if (_nextProtoOnce != null) this._nextProtoOnce = _nextProtoOnce;
        if (_h2transport != null) this._h2transport = _h2transport;
        if (_tlsNextProtoWasNil != null) this._tlsNextProtoWasNil = _tlsNextProtoWasNil;
        if (forceAttemptHTTP2 != null) this.forceAttemptHTTP2 = forceAttemptHTTP2;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_idleMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_closeIdle", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_idleConn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey }, { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn }) }) }) }, optional : false },
{ name : "_idleConnWait", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey }, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_wantconnqueuedott_wantconnqueue.__type__godot_internaldotnetdothttpdotHttp_t_wantconnqueuedotT_wantConnQueue }) }, optional : false },
{ name : "_idleLRU", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connlrudott_connlru.__type__godot_internaldotnetdothttpdotHttp_t_connlrudotT_connLRU }, optional : false },
{ name : "_reqMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_reqCanceler", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_cancelkeydott_cancelkey.__type__godot_internaldotnetdothttpdotHttp_t_cancelkeydotT_cancelKey }, { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }) }, optional : false },
{ name : "_altMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_altProto", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__valuedotvalue.__type__godot_internaldotsyncdotatomic_dotAtomic__valuedotValue }, optional : false },
{ name : "_connsPerHostMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_connsPerHost", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey }, { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false },
{ name : "_connsPerHostWait", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey }, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_wantconnqueuedott_wantconnqueue.__type__godot_internaldotnetdothttpdotHttp_t_wantconnqueuedotT_wantConnQueue }) }, optional : false },
{ name : "proxy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })] }, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "onProxyConnectResponse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse })] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dialContext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dial", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dialTLSContext", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "dialTLS", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "tLSClientConfig", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig }) }, optional : false },
{ name : "tLSHandshakeTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "disableKeepAlives", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "disableCompression", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "maxIdleConns", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "maxIdleConnsPerHost", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "maxConnsPerHost", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "idleConnTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "responseHeaderTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "expectContinueTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "tLSNextProto", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }) }, optional : false },
{ name : "proxyConnectHeader", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false },
{ name : "getProxyConnectHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL }), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader, _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "maxResponseHeaderBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "writeBufferSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "readBufferSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_nextProtoOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false },
{ name : "_h2transport", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_h2transportdott_h2transport.__type__godot_internaldotnetdothttpdotHttp_t_h2transportdotT_h2Transport }, optional : false },
{ name : "_tlsNextProtoWasNil", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "forceAttemptHTTP2", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Transport(
_idleMu,
_closeIdle,
_idleConn,
_idleConnWait,
_idleLRU,
_reqMu,
_reqCanceler,
_altMu,
_altProto,
_connsPerHostMu,
_connsPerHost,
_connsPerHostWait,
proxy,
onProxyConnectResponse,
dialContext,
dial,
dialTLSContext,
dialTLS,
tLSClientConfig,
tLSHandshakeTimeout,
disableKeepAlives,
disableCompression,
maxIdleConns,
maxIdleConnsPerHost,
maxConnsPerHost,
idleConnTimeout,
responseHeaderTimeout,
expectContinueTimeout,
tLSNextProto,
proxyConnectHeader,
getProxyConnectHeader,
maxResponseHeaderBytes,
writeBufferSize,
readBufferSize,
_nextProtoOnce,
_h2transport,
_tlsNextProtoWasNil,
forceAttemptHTTP2);
    }
}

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
@:structInit @:using(go._internal.net.http.Http_t_http2server_static_extension.T_http2Server_static_extension) @:using(go._internal.net.http.Http_t_http2server_static_extension.T_http2Server_static_extension) class T_http2Server {
    public var maxHandlers : go.GoInt = 0;
    public var maxConcurrentStreams : go.GoUInt32 = 0;
    public var maxDecoderHeaderTableSize : go.GoUInt32 = 0;
    public var maxEncoderHeaderTableSize : go.GoUInt32 = 0;
    public var maxReadFrameSize : go.GoUInt32 = 0;
    public var permitProhibitedCipherSuites : Bool = false;
    public var idleTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var maxUploadBufferPerConnection : go.GoInt32 = 0;
    public var maxUploadBufferPerStream : go.GoInt32 = 0;
    public var newWriteScheduler : () -> go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler = null;
    public var countError : go.GoString -> Void = null;
    public var _state : go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState> = (null : go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState>);
    public function new(?maxHandlers:go.GoInt, ?maxConcurrentStreams:go.GoUInt32, ?maxDecoderHeaderTableSize:go.GoUInt32, ?maxEncoderHeaderTableSize:go.GoUInt32, ?maxReadFrameSize:go.GoUInt32, ?permitProhibitedCipherSuites:Bool, ?idleTimeout:go._internal.time.Time_duration.Duration, ?maxUploadBufferPerConnection:go.GoInt32, ?maxUploadBufferPerStream:go.GoInt32, ?newWriteScheduler:() -> go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler, ?countError:go.GoString -> Void, ?_state:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState>) {
        if (maxHandlers != null) this.maxHandlers = maxHandlers;
        if (maxConcurrentStreams != null) this.maxConcurrentStreams = maxConcurrentStreams;
        if (maxDecoderHeaderTableSize != null) this.maxDecoderHeaderTableSize = maxDecoderHeaderTableSize;
        if (maxEncoderHeaderTableSize != null) this.maxEncoderHeaderTableSize = maxEncoderHeaderTableSize;
        if (maxReadFrameSize != null) this.maxReadFrameSize = maxReadFrameSize;
        if (permitProhibitedCipherSuites != null) this.permitProhibitedCipherSuites = permitProhibitedCipherSuites;
        if (idleTimeout != null) this.idleTimeout = idleTimeout;
        if (maxUploadBufferPerConnection != null) this.maxUploadBufferPerConnection = maxUploadBufferPerConnection;
        if (maxUploadBufferPerStream != null) this.maxUploadBufferPerStream = maxUploadBufferPerStream;
        if (newWriteScheduler != null) this.newWriteScheduler = newWriteScheduler;
        if (countError != null) this.countError = countError;
        if (_state != null) this._state = _state;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "maxHandlers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "maxConcurrentStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "maxDecoderHeaderTableSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "maxEncoderHeaderTableSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "maxReadFrameSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "permitProhibitedCipherSuites", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "idleTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "maxUploadBufferPerConnection", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "maxUploadBufferPerStream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "newWriteScheduler", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeschedulerdott_http2writescheduler.__type__godot_internaldotnetdothttpdotHttp_t_http2writeschedulerdotT_http2WriteScheduler] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "countError", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_state", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverinternalstatedott_http2serverinternalstate.__type__godot_internaldotnetdothttpdotHttp_t_http2serverinternalstatedotT_http2serverInternalState }) }, optional : false }])));
    public function __copy__() {
        return new T_http2Server(
maxHandlers,
maxConcurrentStreams,
maxDecoderHeaderTableSize,
maxEncoderHeaderTableSize,
maxReadFrameSize,
permitProhibitedCipherSuites,
idleTimeout,
maxUploadBufferPerConnection,
maxUploadBufferPerStream,
newWriteScheduler,
countError,
_state);
    }
}

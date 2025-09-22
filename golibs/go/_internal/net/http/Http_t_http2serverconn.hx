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
@:structInit @:using(go._internal.net.http.Http_t_http2serverconn_static_extension.T_http2serverConn_static_extension) @:using(go._internal.net.http.Http_t_http2serverconn_static_extension.T_http2serverConn_static_extension) class T_http2serverConn {
    public var _srv : go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = (null : go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>);
    public var _hs : go.Ref<go._internal.net.http.Http_server.Server> = (null : go.Ref<go._internal.net.http.Http_server.Server>);
    public var _conn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public var _bw : go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter> = (null : go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter>);
    public var _handler : go._internal.net.http.Http_handler.Handler = (null : go._internal.net.http.Http_handler.Handler);
    public var _baseCtx : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var _framer : go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = (null : go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>);
    public var _doneServing : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _readFrameCh : go.Chan<go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult> = (null : go.Chan<go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult>);
    public var _wantWriteFrameCh : go.Chan<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest> = (null : go.Chan<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>);
    public var _wroteFrameCh : go.Chan<go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult> = (null : go.Chan<go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult>);
    public var _bodyReadCh : go.Chan<go._internal.net.http.Http_t_http2bodyreadmsg.T_http2bodyReadMsg> = (null : go.Chan<go._internal.net.http.Http_t_http2bodyreadmsg.T_http2bodyReadMsg>);
    public var _serveMsgCh : go.Chan<go.AnyInterface> = (null : go.Chan<go.AnyInterface>);
    public var _flow : go._internal.net.http.Http_t_http2outflow.T_http2outflow = ({} : go._internal.net.http.Http_t_http2outflow.T_http2outflow);
    public var _inflow : go._internal.net.http.Http_t_http2inflow.T_http2inflow = ({} : go._internal.net.http.Http_t_http2inflow.T_http2inflow);
    public var _tlsState : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState> = (null : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
    public var _remoteAddrStr : go.GoString = "";
    public var _writeSched : go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler = (null : go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler);
    public var _serveG : go._internal.net.http.Http_t_http2goroutinelock.T_http2goroutineLock = ((0 : go.GoUInt64) : go._internal.net.http.Http_t_http2goroutinelock.T_http2goroutineLock);
    public var _pushEnabled : Bool = false;
    public var _sawClientPreface : Bool = false;
    public var _sawFirstSettings : Bool = false;
    public var _needToSendSettingsAck : Bool = false;
    public var _unackedSettings : go.GoInt = 0;
    public var _queuedControlFrames : go.GoInt = 0;
    public var _clientMaxStreams : go.GoUInt32 = 0;
    public var _advMaxStreams : go.GoUInt32 = 0;
    public var _curClientStreams : go.GoUInt32 = 0;
    public var _curPushedStreams : go.GoUInt32 = 0;
    public var _curHandlers : go.GoUInt32 = 0;
    public var _maxClientStreamID : go.GoUInt32 = 0;
    public var _maxPushPromiseID : go.GoUInt32 = 0;
    public var _streams : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>> = (null : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>>);
    public var _unstartedHandlers : go.Slice<go._internal.net.http.Http_t_http2unstartedhandler.T_http2unstartedHandler> = (null : go.Slice<go._internal.net.http.Http_t_http2unstartedhandler.T_http2unstartedHandler>);
    public var _initialStreamSendWindowSize : go.GoInt32 = 0;
    public var _maxFrameSize : go.GoInt32 = 0;
    public var _peerMaxHeaderListSize : go.GoUInt32 = 0;
    public var _canonHeader : go.GoMap<go.GoString, go.GoString> = (null : go.GoMap<go.GoString, go.GoString>);
    public var _canonHeaderKeysSize : go.GoInt = 0;
    public var _writingFrame : Bool = false;
    public var _writingFrameAsync : Bool = false;
    public var _needsFrameFlush : Bool = false;
    public var _inGoAway : Bool = false;
    public var _inFrameScheduleLoop : Bool = false;
    public var _needToSendGoAway : Bool = false;
    public var _goAwayCode : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode = ((0 : go.GoUInt32) : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode);
    public var _shutdownTimer : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _idleTimer : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _headerWriteBuf : go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
    public var _hpackEncoder : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder> = (null : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>);
    public var _shutdownOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public function new(?_srv:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>, ?_hs:go.Ref<go._internal.net.http.Http_server.Server>, ?_conn:go._internal.net.Net_conn.Conn, ?_bw:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter>, ?_handler:go._internal.net.http.Http_handler.Handler, ?_baseCtx:go._internal.context.Context_context.Context, ?_framer:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, ?_doneServing:go.Chan<{ }>, ?_readFrameCh:go.Chan<go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult>, ?_wantWriteFrameCh:go.Chan<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>, ?_wroteFrameCh:go.Chan<go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult>, ?_bodyReadCh:go.Chan<go._internal.net.http.Http_t_http2bodyreadmsg.T_http2bodyReadMsg>, ?_serveMsgCh:go.Chan<go.AnyInterface>, ?_flow:go._internal.net.http.Http_t_http2outflow.T_http2outflow, ?_inflow:go._internal.net.http.Http_t_http2inflow.T_http2inflow, ?_tlsState:go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>, ?_remoteAddrStr:go.GoString, ?_writeSched:go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler, ?_serveG:go._internal.net.http.Http_t_http2goroutinelock.T_http2goroutineLock, ?_pushEnabled:Bool, ?_sawClientPreface:Bool, ?_sawFirstSettings:Bool, ?_needToSendSettingsAck:Bool, ?_unackedSettings:go.GoInt, ?_queuedControlFrames:go.GoInt, ?_clientMaxStreams:go.GoUInt32, ?_advMaxStreams:go.GoUInt32, ?_curClientStreams:go.GoUInt32, ?_curPushedStreams:go.GoUInt32, ?_curHandlers:go.GoUInt32, ?_maxClientStreamID:go.GoUInt32, ?_maxPushPromiseID:go.GoUInt32, ?_streams:go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>>, ?_unstartedHandlers:go.Slice<go._internal.net.http.Http_t_http2unstartedhandler.T_http2unstartedHandler>, ?_initialStreamSendWindowSize:go.GoInt32, ?_maxFrameSize:go.GoInt32, ?_peerMaxHeaderListSize:go.GoUInt32, ?_canonHeader:go.GoMap<go.GoString, go.GoString>, ?_canonHeaderKeysSize:go.GoInt, ?_writingFrame:Bool, ?_writingFrameAsync:Bool, ?_needsFrameFlush:Bool, ?_inGoAway:Bool, ?_inFrameScheduleLoop:Bool, ?_needToSendGoAway:Bool, ?_goAwayCode:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, ?_shutdownTimer:go.Ref<go._internal.time.Time_timer.Timer>, ?_idleTimer:go.Ref<go._internal.time.Time_timer.Timer>, ?_headerWriteBuf:go._internal.bytes.Bytes_buffer.Buffer, ?_hpackEncoder:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>, ?_shutdownOnce:go._internal.sync.Sync_once.Once) {
        if (_srv != null) this._srv = _srv;
        if (_hs != null) this._hs = _hs;
        if (_conn != null) this._conn = _conn;
        if (_bw != null) this._bw = _bw;
        if (_handler != null) this._handler = _handler;
        if (_baseCtx != null) this._baseCtx = _baseCtx;
        if (_framer != null) this._framer = _framer;
        if (_doneServing != null) this._doneServing = _doneServing;
        if (_readFrameCh != null) this._readFrameCh = _readFrameCh;
        if (_wantWriteFrameCh != null) this._wantWriteFrameCh = _wantWriteFrameCh;
        if (_wroteFrameCh != null) this._wroteFrameCh = _wroteFrameCh;
        if (_bodyReadCh != null) this._bodyReadCh = _bodyReadCh;
        if (_serveMsgCh != null) this._serveMsgCh = _serveMsgCh;
        if (_flow != null) this._flow = _flow;
        if (_inflow != null) this._inflow = _inflow;
        if (_tlsState != null) this._tlsState = _tlsState;
        if (_remoteAddrStr != null) this._remoteAddrStr = _remoteAddrStr;
        if (_writeSched != null) this._writeSched = _writeSched;
        if (_serveG != null) this._serveG = _serveG;
        if (_pushEnabled != null) this._pushEnabled = _pushEnabled;
        if (_sawClientPreface != null) this._sawClientPreface = _sawClientPreface;
        if (_sawFirstSettings != null) this._sawFirstSettings = _sawFirstSettings;
        if (_needToSendSettingsAck != null) this._needToSendSettingsAck = _needToSendSettingsAck;
        if (_unackedSettings != null) this._unackedSettings = _unackedSettings;
        if (_queuedControlFrames != null) this._queuedControlFrames = _queuedControlFrames;
        if (_clientMaxStreams != null) this._clientMaxStreams = _clientMaxStreams;
        if (_advMaxStreams != null) this._advMaxStreams = _advMaxStreams;
        if (_curClientStreams != null) this._curClientStreams = _curClientStreams;
        if (_curPushedStreams != null) this._curPushedStreams = _curPushedStreams;
        if (_curHandlers != null) this._curHandlers = _curHandlers;
        if (_maxClientStreamID != null) this._maxClientStreamID = _maxClientStreamID;
        if (_maxPushPromiseID != null) this._maxPushPromiseID = _maxPushPromiseID;
        if (_streams != null) this._streams = _streams;
        if (_unstartedHandlers != null) this._unstartedHandlers = _unstartedHandlers;
        if (_initialStreamSendWindowSize != null) this._initialStreamSendWindowSize = _initialStreamSendWindowSize;
        if (_maxFrameSize != null) this._maxFrameSize = _maxFrameSize;
        if (_peerMaxHeaderListSize != null) this._peerMaxHeaderListSize = _peerMaxHeaderListSize;
        if (_canonHeader != null) this._canonHeader = _canonHeader;
        if (_canonHeaderKeysSize != null) this._canonHeaderKeysSize = _canonHeaderKeysSize;
        if (_writingFrame != null) this._writingFrame = _writingFrame;
        if (_writingFrameAsync != null) this._writingFrameAsync = _writingFrameAsync;
        if (_needsFrameFlush != null) this._needsFrameFlush = _needsFrameFlush;
        if (_inGoAway != null) this._inGoAway = _inGoAway;
        if (_inFrameScheduleLoop != null) this._inFrameScheduleLoop = _inFrameScheduleLoop;
        if (_needToSendGoAway != null) this._needToSendGoAway = _needToSendGoAway;
        if (_goAwayCode != null) this._goAwayCode = _goAwayCode;
        if (_shutdownTimer != null) this._shutdownTimer = _shutdownTimer;
        if (_idleTimer != null) this._idleTimer = _idleTimer;
        if (_headerWriteBuf != null) this._headerWriteBuf = _headerWriteBuf;
        if (_hpackEncoder != null) this._hpackEncoder = _hpackEncoder;
        if (_shutdownOnce != null) this._shutdownOnce = _shutdownOnce;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_srv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverdott_http2server.__type__godot_internaldotnetdothttpdotHttp_t_http2serverdotT_http2Server }) }, optional : false },
{ name : "_hs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer }) }, optional : false },
{ name : "_conn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false },
{ name : "_bw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2bufferedwriterdott_http2bufferedwriter.__type__godot_internaldotnetdothttpdotHttp_t_http2bufferedwriterdotT_http2bufferedWriter }) }, optional : false },
{ name : "_handler", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_handlerdothandler.__type__godot_internaldotnetdothttpdotHttp_handlerdotHandler }, optional : false },
{ name : "_baseCtx", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false },
{ name : "_framer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer }) }, optional : false },
{ name : "_doneServing", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_readFrameCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2readframeresultdott_http2readframeresult.__type__godot_internaldotnetdothttpdotHttp_t_http2readframeresultdotT_http2readFrameResult }) }, optional : false },
{ name : "_wantWriteFrameCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framewriterequestdott_http2framewriterequest.__type__godot_internaldotnetdothttpdotHttp_t_http2framewriterequestdotT_http2FrameWriteRequest }) }, optional : false },
{ name : "_wroteFrameCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framewriteresultdott_http2framewriteresult.__type__godot_internaldotnetdothttpdotHttp_t_http2framewriteresultdotT_http2frameWriteResult }) }, optional : false },
{ name : "_bodyReadCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2bodyreadmsgdott_http2bodyreadmsg.__type__godot_internaldotnetdothttpdotHttp_t_http2bodyreadmsgdotT_http2bodyReadMsg }) }, optional : false },
{ name : "_serveMsgCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }) }, optional : false },
{ name : "_flow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow }, optional : false },
{ name : "_inflow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2inflowdott_http2inflow.__type__godot_internaldotnetdothttpdotHttp_t_http2inflowdotT_http2inflow }, optional : false },
{ name : "_tlsState", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState }) }, optional : false },
{ name : "_remoteAddrStr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_writeSched", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeschedulerdott_http2writescheduler.__type__godot_internaldotnetdothttpdotHttp_t_http2writeschedulerdotT_http2WriteScheduler }, optional : false },
{ name : "_serveG", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2goroutinelockdott_http2goroutinelock.__type__godot_internaldotnetdothttpdotHttp_t_http2goroutinelockdotT_http2goroutineLock }, optional : false },
{ name : "_pushEnabled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sawClientPreface", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sawFirstSettings", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_needToSendSettingsAck", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_unackedSettings", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_queuedControlFrames", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_clientMaxStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_advMaxStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_curClientStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_curPushedStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_curHandlers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_maxClientStreamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_maxPushPromiseID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_streams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamdott_http2stream.__type__godot_internaldotnetdothttpdotHttp_t_http2streamdotT_http2stream }) }) }, optional : false },
{ name : "_unstartedHandlers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2unstartedhandlerdott_http2unstartedhandler.__type__godot_internaldotnetdothttpdotHttp_t_http2unstartedhandlerdotT_http2unstartedHandler }) }, optional : false },
{ name : "_initialStreamSendWindowSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "_maxFrameSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "_peerMaxHeaderListSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_canonHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false },
{ name : "_canonHeaderKeysSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_writingFrame", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_writingFrameAsync", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_needsFrameFlush", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_inGoAway", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_inFrameScheduleLoop", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_needToSendGoAway", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_goAwayCode", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode }, optional : false },
{ name : "_shutdownTimer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false },
{ name : "_idleTimer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false },
{ name : "_headerWriteBuf", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }, optional : false },
{ name : "_hpackEncoder", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_encoderdotencoder.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_encoderdotEncoder }) }, optional : false },
{ name : "_shutdownOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }])));
    public function __copy__() {
        return new T_http2serverConn(
_srv,
_hs,
_conn,
_bw,
_handler,
_baseCtx,
_framer,
_doneServing,
_readFrameCh,
_wantWriteFrameCh,
_wroteFrameCh,
_bodyReadCh,
_serveMsgCh,
_flow,
_inflow,
_tlsState,
_remoteAddrStr,
_writeSched,
_serveG,
_pushEnabled,
_sawClientPreface,
_sawFirstSettings,
_needToSendSettingsAck,
_unackedSettings,
_queuedControlFrames,
_clientMaxStreams,
_advMaxStreams,
_curClientStreams,
_curPushedStreams,
_curHandlers,
_maxClientStreamID,
_maxPushPromiseID,
_streams,
_unstartedHandlers,
_initialStreamSendWindowSize,
_maxFrameSize,
_peerMaxHeaderListSize,
_canonHeader,
_canonHeaderKeysSize,
_writingFrame,
_writingFrameAsync,
_needsFrameFlush,
_inGoAway,
_inFrameScheduleLoop,
_needToSendGoAway,
_goAwayCode,
_shutdownTimer,
_idleTimer,
_headerWriteBuf,
_hpackEncoder,
_shutdownOnce);
    }
}

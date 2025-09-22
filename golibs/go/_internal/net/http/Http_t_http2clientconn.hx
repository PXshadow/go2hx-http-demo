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
@:structInit @:using(go._internal.net.http.Http_t_http2clientconn_static_extension.T_http2ClientConn_static_extension) @:using(go._internal.net.http.Http_t_http2clientconn_static_extension.T_http2ClientConn_static_extension) class T_http2ClientConn {
    public var _t : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = (null : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>);
    public var _tconn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public var _tconnClosed : Bool = false;
    public var _tlsState : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState> = (null : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
    public var _reused : go.GoUInt32 = 0;
    public var _singleUse : Bool = false;
    public var _getConnCalled : Bool = false;
    public var _readerDone : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _readerErr : go.Error = (null : go.Error);
    public var _idleTimeout : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public var _idleTimer : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _cond : go.Ref<go._internal.sync.Sync_cond.Cond> = (null : go.Ref<go._internal.sync.Sync_cond.Cond>);
    public var _flow : go._internal.net.http.Http_t_http2outflow.T_http2outflow = ({} : go._internal.net.http.Http_t_http2outflow.T_http2outflow);
    public var _inflow : go._internal.net.http.Http_t_http2inflow.T_http2inflow = ({} : go._internal.net.http.Http_t_http2inflow.T_http2inflow);
    public var _doNotReuse : Bool = false;
    public var _closing : Bool = false;
    public var _closed : Bool = false;
    public var _seenSettings : Bool = false;
    public var _wantSettingsAck : Bool = false;
    public var _goAway : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame> = (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>);
    public var _goAwayDebug : go.GoString = "";
    public var _streams : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>> = (null : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>>);
    public var _streamsReserved : go.GoInt = 0;
    public var _nextStreamID : go.GoUInt32 = 0;
    public var _pendingRequests : go.GoInt = 0;
    public var _pings : go.GoMap<go.GoArray<go.GoUInt8>, go.Chan<{ }>> = (null : go.GoMap<go.GoArray<go.GoUInt8>, go.Chan<{ }>>);
    public var _br : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _lastActive : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _lastIdle : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _maxFrameSize : go.GoUInt32 = 0;
    public var _maxConcurrentStreams : go.GoUInt32 = 0;
    public var _peerMaxHeaderListSize : go.GoUInt64 = 0;
    public var _peerMaxHeaderTableSize : go.GoUInt32 = 0;
    public var _initialWindowSize : go.GoUInt32 = 0;
    public var _reqHeaderMu : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _wmu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _bw : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public var _fr : go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = (null : go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>);
    public var _werr : go.Error = (null : go.Error);
    public var _hbuf : go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
    public var _henc : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder> = (null : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>);
    public function new(?_t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, ?_tconn:go._internal.net.Net_conn.Conn, ?_tconnClosed:Bool, ?_tlsState:go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>, ?_reused:go.GoUInt32, ?_singleUse:Bool, ?_getConnCalled:Bool, ?_readerDone:go.Chan<{ }>, ?_readerErr:go.Error, ?_idleTimeout:go._internal.time.Time_duration.Duration, ?_idleTimer:go.Ref<go._internal.time.Time_timer.Timer>, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_cond:go.Ref<go._internal.sync.Sync_cond.Cond>, ?_flow:go._internal.net.http.Http_t_http2outflow.T_http2outflow, ?_inflow:go._internal.net.http.Http_t_http2inflow.T_http2inflow, ?_doNotReuse:Bool, ?_closing:Bool, ?_closed:Bool, ?_seenSettings:Bool, ?_wantSettingsAck:Bool, ?_goAway:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>, ?_goAwayDebug:go.GoString, ?_streams:go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>>, ?_streamsReserved:go.GoInt, ?_nextStreamID:go.GoUInt32, ?_pendingRequests:go.GoInt, ?_pings:go.GoMap<go.GoArray<go.GoUInt8>, go.Chan<{ }>>, ?_br:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_lastActive:go._internal.time.Time_time.Time, ?_lastIdle:go._internal.time.Time_time.Time, ?_maxFrameSize:go.GoUInt32, ?_maxConcurrentStreams:go.GoUInt32, ?_peerMaxHeaderListSize:go.GoUInt64, ?_peerMaxHeaderTableSize:go.GoUInt32, ?_initialWindowSize:go.GoUInt32, ?_reqHeaderMu:go.Chan<{ }>, ?_wmu:go._internal.sync.Sync_mutex.Mutex, ?_bw:go.Ref<go._internal.bufio.Bufio_writer.Writer>, ?_fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, ?_werr:go.Error, ?_hbuf:go._internal.bytes.Bytes_buffer.Buffer, ?_henc:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>) {
        if (_t != null) this._t = _t;
        if (_tconn != null) this._tconn = _tconn;
        if (_tconnClosed != null) this._tconnClosed = _tconnClosed;
        if (_tlsState != null) this._tlsState = _tlsState;
        if (_reused != null) this._reused = _reused;
        if (_singleUse != null) this._singleUse = _singleUse;
        if (_getConnCalled != null) this._getConnCalled = _getConnCalled;
        if (_readerDone != null) this._readerDone = _readerDone;
        if (_readerErr != null) this._readerErr = _readerErr;
        if (_idleTimeout != null) this._idleTimeout = _idleTimeout;
        if (_idleTimer != null) this._idleTimer = _idleTimer;
        if (_mu != null) this._mu = _mu;
        if (_cond != null) this._cond = _cond;
        if (_flow != null) this._flow = _flow;
        if (_inflow != null) this._inflow = _inflow;
        if (_doNotReuse != null) this._doNotReuse = _doNotReuse;
        if (_closing != null) this._closing = _closing;
        if (_closed != null) this._closed = _closed;
        if (_seenSettings != null) this._seenSettings = _seenSettings;
        if (_wantSettingsAck != null) this._wantSettingsAck = _wantSettingsAck;
        if (_goAway != null) this._goAway = _goAway;
        if (_goAwayDebug != null) this._goAwayDebug = _goAwayDebug;
        if (_streams != null) this._streams = _streams;
        if (_streamsReserved != null) this._streamsReserved = _streamsReserved;
        if (_nextStreamID != null) this._nextStreamID = _nextStreamID;
        if (_pendingRequests != null) this._pendingRequests = _pendingRequests;
        if (_pings != null) this._pings = _pings;
        if (_br != null) this._br = _br;
        if (_lastActive != null) this._lastActive = _lastActive;
        if (_lastIdle != null) this._lastIdle = _lastIdle;
        if (_maxFrameSize != null) this._maxFrameSize = _maxFrameSize;
        if (_maxConcurrentStreams != null) this._maxConcurrentStreams = _maxConcurrentStreams;
        if (_peerMaxHeaderListSize != null) this._peerMaxHeaderListSize = _peerMaxHeaderListSize;
        if (_peerMaxHeaderTableSize != null) this._peerMaxHeaderTableSize = _peerMaxHeaderTableSize;
        if (_initialWindowSize != null) this._initialWindowSize = _initialWindowSize;
        if (_reqHeaderMu != null) this._reqHeaderMu = _reqHeaderMu;
        if (_wmu != null) this._wmu = _wmu;
        if (_bw != null) this._bw = _bw;
        if (_fr != null) this._fr = _fr;
        if (_werr != null) this._werr = _werr;
        if (_hbuf != null) this._hbuf = _hbuf;
        if (_henc != null) this._henc = _henc;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_t", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportdott_http2transport.__type__godot_internaldotnetdothttpdotHttp_t_http2transportdotT_http2Transport }) }, optional : false },
{ name : "_tconn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false },
{ name : "_tconnClosed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_tlsState", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState }) }, optional : false },
{ name : "_reused", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_singleUse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_getConnCalled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_readerDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_readerErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_idleTimeout", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false },
{ name : "_idleTimer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false },
{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_cond", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_conddotcond.__type__godot_internaldotsyncdotSync_conddotCond }) }, optional : false },
{ name : "_flow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow }, optional : false },
{ name : "_inflow", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2inflowdott_http2inflow.__type__godot_internaldotnetdothttpdotHttp_t_http2inflowdotT_http2inflow }, optional : false },
{ name : "_doNotReuse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_closing", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_seenSettings", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_wantSettingsAck", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_goAway", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2goawayframedott_http2goawayframe.__type__godot_internaldotnetdothttpdotHttp_t_http2goawayframedotT_http2GoAwayFrame }) }, optional : false },
{ name : "_goAwayDebug", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "_streams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientstreamdott_http2clientstream.__type__godot_internaldotnetdothttpdotHttp_t_http2clientstreamdotT_http2clientStream }) }) }, optional : false },
{ name : "_streamsReserved", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_nextStreamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_pendingRequests", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_pings", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 8) }, { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }) }, optional : false },
{ name : "_br", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false },
{ name : "_lastActive", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "_lastIdle", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "_maxFrameSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_maxConcurrentStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_peerMaxHeaderListSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "_peerMaxHeaderTableSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_initialWindowSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_reqHeaderMu", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_wmu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_bw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false },
{ name : "_fr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer }) }, optional : false },
{ name : "_werr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_hbuf", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }, optional : false },
{ name : "_henc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_encoderdotencoder.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_encoderdotEncoder }) }, optional : false }])));
    public function __copy__() {
        return new T_http2ClientConn(
_t,
_tconn,
_tconnClosed,
_tlsState,
_reused,
_singleUse,
_getConnCalled,
_readerDone,
_readerErr,
_idleTimeout,
_idleTimer,
_mu,
_cond,
_flow,
_inflow,
_doNotReuse,
_closing,
_closed,
_seenSettings,
_wantSettingsAck,
_goAway,
_goAwayDebug,
_streams,
_streamsReserved,
_nextStreamID,
_pendingRequests,
_pings,
_br,
_lastActive,
_lastIdle,
_maxFrameSize,
_maxConcurrentStreams,
_peerMaxHeaderListSize,
_peerMaxHeaderTableSize,
_initialWindowSize,
_reqHeaderMu,
_wmu,
_bw,
_fr,
_werr,
_hbuf,
_henc);
    }
}

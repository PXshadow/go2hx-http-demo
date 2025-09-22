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
@:structInit @:using(go._internal.net.http.Http_t_persistconn_static_extension.T_persistConn_static_extension) @:using(go._internal.net.http.Http_t_persistconn_static_extension.T_persistConn_static_extension) class T_persistConn {
    public var _alt : go._internal.net.http.Http_roundtripper.RoundTripper = (null : go._internal.net.http.Http_roundtripper.RoundTripper);
    public var _t : go.Ref<go._internal.net.http.Http_transport.Transport> = (null : go.Ref<go._internal.net.http.Http_transport.Transport>);
    public var _cacheKey : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey = ({} : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey);
    public var _conn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public var _tlsState : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState> = (null : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
    public var _br : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _bw : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public var _nwrite : go.GoInt64 = 0;
    public var _reqch : go.Chan<go._internal.net.http.Http_t_requestandchan.T_requestAndChan> = (null : go.Chan<go._internal.net.http.Http_t_requestandchan.T_requestAndChan>);
    public var _writech : go.Chan<go._internal.net.http.Http_t_writerequest.T_writeRequest> = (null : go.Chan<go._internal.net.http.Http_t_writerequest.T_writeRequest>);
    public var _closech : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _isProxy : Bool = false;
    public var _sawEOF : Bool = false;
    public var _readLimit : go.GoInt64 = 0;
    public var _writeErrCh : go.Chan<go.Error> = (null : go.Chan<go.Error>);
    public var _writeLoopDone : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _idleAt : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _idleTimer : go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _numExpectedResponses : go.GoInt = 0;
    public var _closed : go.Error = (null : go.Error);
    public var _canceledErr : go.Error = (null : go.Error);
    public var _broken : Bool = false;
    public var _reused : Bool = false;
    public var _mutateHeaderFunc : go._internal.net.http.Http_header.Header -> Void = null;
    public function new(?_alt:go._internal.net.http.Http_roundtripper.RoundTripper, ?_t:go.Ref<go._internal.net.http.Http_transport.Transport>, ?_cacheKey:go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, ?_conn:go._internal.net.Net_conn.Conn, ?_tlsState:go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>, ?_br:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_bw:go.Ref<go._internal.bufio.Bufio_writer.Writer>, ?_nwrite:go.GoInt64, ?_reqch:go.Chan<go._internal.net.http.Http_t_requestandchan.T_requestAndChan>, ?_writech:go.Chan<go._internal.net.http.Http_t_writerequest.T_writeRequest>, ?_closech:go.Chan<{ }>, ?_isProxy:Bool, ?_sawEOF:Bool, ?_readLimit:go.GoInt64, ?_writeErrCh:go.Chan<go.Error>, ?_writeLoopDone:go.Chan<{ }>, ?_idleAt:go._internal.time.Time_time.Time, ?_idleTimer:go.Ref<go._internal.time.Time_timer.Timer>, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_numExpectedResponses:go.GoInt, ?_closed:go.Error, ?_canceledErr:go.Error, ?_broken:Bool, ?_reused:Bool, ?_mutateHeaderFunc:go._internal.net.http.Http_header.Header -> Void) {
        if (_alt != null) this._alt = _alt;
        if (_t != null) this._t = _t;
        if (_cacheKey != null) this._cacheKey = _cacheKey;
        if (_conn != null) this._conn = _conn;
        if (_tlsState != null) this._tlsState = _tlsState;
        if (_br != null) this._br = _br;
        if (_bw != null) this._bw = _bw;
        if (_nwrite != null) this._nwrite = _nwrite;
        if (_reqch != null) this._reqch = _reqch;
        if (_writech != null) this._writech = _writech;
        if (_closech != null) this._closech = _closech;
        if (_isProxy != null) this._isProxy = _isProxy;
        if (_sawEOF != null) this._sawEOF = _sawEOF;
        if (_readLimit != null) this._readLimit = _readLimit;
        if (_writeErrCh != null) this._writeErrCh = _writeErrCh;
        if (_writeLoopDone != null) this._writeLoopDone = _writeLoopDone;
        if (_idleAt != null) this._idleAt = _idleAt;
        if (_idleTimer != null) this._idleTimer = _idleTimer;
        if (_mu != null) this._mu = _mu;
        if (_numExpectedResponses != null) this._numExpectedResponses = _numExpectedResponses;
        if (_closed != null) this._closed = _closed;
        if (_canceledErr != null) this._canceledErr = _canceledErr;
        if (_broken != null) this._broken = _broken;
        if (_reused != null) this._reused = _reused;
        if (_mutateHeaderFunc != null) this._mutateHeaderFunc = _mutateHeaderFunc;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_alt", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper }, optional : false },
{ name : "_t", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_transportdottransport.__type__godot_internaldotnetdothttpdotHttp_transportdotTransport }) }, optional : false },
{ name : "_cacheKey", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey }, optional : false },
{ name : "_conn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false },
{ name : "_tlsState", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState }) }, optional : false },
{ name : "_br", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false },
{ name : "_bw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false },
{ name : "_nwrite", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_reqch", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_requestandchandott_requestandchan.__type__godot_internaldotnetdothttpdotHttp_t_requestandchandotT_requestAndChan }) }, optional : false },
{ name : "_writech", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_writerequestdott_writerequest.__type__godot_internaldotnetdothttpdotHttp_t_writerequestdotT_writeRequest }) }, optional : false },
{ name : "_closech", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_isProxy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_sawEOF", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_readLimit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_writeErrCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }) }, optional : false },
{ name : "_writeLoopDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false },
{ name : "_idleAt", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "_idleTimer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer }) }, optional : false },
{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false },
{ name : "_numExpectedResponses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_closed", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_canceledErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_broken", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_reused", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_mutateHeaderFunc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_persistConn(
_alt,
_t,
_cacheKey,
_conn,
_tlsState,
_br,
_bw,
_nwrite,
_reqch,
_writech,
_closech,
_isProxy,
_sawEOF,
_readLimit,
_writeErrCh,
_writeLoopDone,
_idleAt,
_idleTimer,
_mu,
_numExpectedResponses,
_closed,
_canceledErr,
_broken,
_reused,
_mutateHeaderFunc);
    }
}

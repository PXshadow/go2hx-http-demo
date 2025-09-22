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
class T_http2ClientConn_asInterface {
    @:keep
    public dynamic function _vlogf(_format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._vlogf(_format, ..._args);
    @:keep
    public dynamic function _logf(_format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._logf(_format, ..._args);
    @:keep
    public dynamic function _writeStreamReset(_streamID:go.GoUInt32, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _err:go.Error):Void @:_0 __self__.value._writeStreamReset(_streamID, _code, _err);
    @:keep
    public dynamic function ping(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value.ping(_ctx);
    @:keep
    public dynamic function _countReadFrameError(_err:go.Error):Void @:_0 __self__.value._countReadFrameError(_err);
    @:keep
    public dynamic function _readLoop():Void @:_0 __self__.value._readLoop();
    @:keep
    public dynamic function _forgetStreamID(_id:go.GoUInt32):Void @:_0 __self__.value._forgetStreamID(_id);
    @:keep
    public dynamic function _addStreamLocked(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void @:_0 __self__.value._addStreamLocked(_cs);
    @:keep
    public dynamic function _writeHeader(_name:go.GoString, _value:go.GoString):Void @:_0 __self__.value._writeHeader(_name, _value);
    @:keep
    public dynamic function _encodeTrailers(_trailer:go._internal.net.http.Http_header.Header):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._encodeTrailers(_trailer);
    @:keep
    public dynamic function _encodeHeaders(_req:go.Ref<go._internal.net.http.Http_request.Request>, _addGzipHeader:Bool, _trailers:go.GoString, _contentLength:go.GoInt64):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._encodeHeaders(_req, _addGzipHeader, _trailers, _contentLength);
    @:keep
    public dynamic function _writeHeaders(_streamID:go.GoUInt32, _endStream:Bool, _maxFrameSize:go.GoInt, _hdrs:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._writeHeaders(_streamID, _endStream, _maxFrameSize, _hdrs);
    @:keep
    public dynamic function _awaitOpenSlotForStreamLocked(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):go.Error return @:_0 __self__.value._awaitOpenSlotForStreamLocked(_cs);
    @:keep
    public dynamic function roundTrip(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.roundTrip(_req);
    @:keep
    public dynamic function _decrStreamReservationsLocked():Void @:_0 __self__.value._decrStreamReservationsLocked();
    @:keep
    public dynamic function _decrStreamReservations():Void @:_0 __self__.value._decrStreamReservations();
    @:keep
    public dynamic function _responseHeaderTimeout():go._internal.time.Time_duration.Duration return @:_0 __self__.value._responseHeaderTimeout();
    @:keep
    public dynamic function _closeForLostPing():Void @:_0 __self__.value._closeForLostPing();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function _closeForError(_err:go.Error):Void @:_0 __self__.value._closeForError(_err);
    @:keep
    public dynamic function _sendGoAway():go.Error return @:_0 __self__.value._sendGoAway();
    @:keep
    public dynamic function shutdown(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value.shutdown(_ctx);
    @:keep
    public dynamic function _isDoNotReuseAndIdle():Bool return @:_0 __self__.value._isDoNotReuseAndIdle();
    @:keep
    public dynamic function _closeIfIdle():Void @:_0 __self__.value._closeIfIdle();
    @:keep
    public dynamic function _forceCloseConn():Void @:_0 __self__.value._forceCloseConn();
    @:keep
    public dynamic function _closeConn():Void @:_0 __self__.value._closeConn();
    @:keep
    public dynamic function _onIdleTimeout():Void @:_0 __self__.value._onIdleTimeout();
    @:keep
    public dynamic function _tooIdleLocked():Bool return @:_0 __self__.value._tooIdleLocked();
    @:keep
    public dynamic function _canTakeNewRequestLocked():Bool return @:_0 __self__.value._canTakeNewRequestLocked();
    @:keep
    public dynamic function _idleStateLocked():go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState return @:_0 __self__.value._idleStateLocked();
    @:keep
    public dynamic function _idleState():go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState return @:_0 __self__.value._idleState();
    @:keep
    public dynamic function state():go._internal.net.http.Http_t_http2clientconnstate.T_http2ClientConnState return @:_0 __self__.value.state();
    @:keep
    public dynamic function reserveNewRequest():Bool return @:_0 __self__.value.reserveNewRequest();
    @:keep
    public dynamic function canTakeNewRequest():Bool return @:_0 __self__.value.canTakeNewRequest();
    @:keep
    public dynamic function _setGoAway(_f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>):Void @:_0 __self__.value._setGoAway(_f);
    @:keep
    public dynamic function setDoNotReuse():Void @:_0 __self__.value.setDoNotReuse();
    @:keep
    public dynamic function _healthCheck():Void @:_0 __self__.value._healthCheck();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2clientconnpointer.T_http2ClientConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

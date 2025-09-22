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
class T_persistConn_asInterface {
    @:keep
    public dynamic function _closeLocked(_err:go.Error):Void @:_0 __self__.value._closeLocked(_err);
    @:keep
    public dynamic function _close(_err:go.Error):Void @:_0 __self__.value._close(_err);
    @:keep
    public dynamic function _markReused():Void @:_0 __self__.value._markReused();
    @:keep
    public dynamic function _roundTrip(_req:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value._roundTrip(_req);
    @:keep
    public dynamic function _wroteRequest():Bool return @:_0 __self__.value._wroteRequest();
    @:keep
    public dynamic function _writeLoop():Void @:_0 __self__.value._writeLoop();
    @:keep
    public dynamic function _waitForContinue(_continueCh:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>):() -> Bool return @:_0 __self__.value._waitForContinue(_continueCh);
    @:keep
    public dynamic function _readResponse(_rc:go._internal.net.http.Http_t_requestandchan.T_requestAndChan, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value._readResponse(_rc, _trace);
    @:keep
    public dynamic function _readLoopPeekFailLocked(_peekErr:go.Error):Void @:_0 __self__.value._readLoopPeekFailLocked(_peekErr);
    @:keep
    public dynamic function _readLoop():Void @:_0 __self__.value._readLoop();
    @:keep
    public dynamic function _mapRoundTripError(_req:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, _startBytesWritten:go.GoInt64, _err:go.Error):go.Error return @:_0 __self__.value._mapRoundTripError(_req, _startBytesWritten, _err);
    @:keep
    public dynamic function _closeConnIfStillIdle():Void @:_0 __self__.value._closeConnIfStillIdle();
    @:keep
    public dynamic function _cancelRequest(_err:go.Error):Void @:_0 __self__.value._cancelRequest(_err);
    @:keep
    public dynamic function _gotIdleConnTrace(_idleAt:go._internal.time.Time_time.Time):go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo return @:_0 __self__.value._gotIdleConnTrace(_idleAt);
    @:keep
    public dynamic function _isReused():Bool return @:_0 __self__.value._isReused();
    @:keep
    public dynamic function _canceled():go.Error return @:_0 __self__.value._canceled();
    @:keep
    public dynamic function _isBroken():Bool return @:_0 __self__.value._isBroken();
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function _maxHeaderResponseSize():go.GoInt64 return @:_0 __self__.value._maxHeaderResponseSize();
    @:keep
    public dynamic function _addTLS(_ctx:go._internal.context.Context_context.Context, _name:go.GoString, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error return @:_0 __self__.value._addTLS(_ctx, _name, _trace);
    @:keep
    public dynamic function _shouldRetryRequest(_req:go.Ref<go._internal.net.http.Http_request.Request>, _err:go.Error):Bool return @:_0 __self__.value._shouldRetryRequest(_req, _err);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_persistconnpointer.T_persistConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

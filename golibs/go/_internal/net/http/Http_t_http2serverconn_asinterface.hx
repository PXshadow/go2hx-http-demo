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
class T_http2serverConn_asInterface {
    @:keep
    public dynamic function _countError(_name:go.GoString, _err:go.Error):go.Error return @:_0 __self__.value._countError(_name, _err);
    @:keep
    public dynamic function _startPush(_msg:go.Ref<go._internal.net.http.Http_t_http2startpushrequest.T_http2startPushRequest>):Void @:_0 __self__.value._startPush(_msg);
    @:keep
    public dynamic function _sendWindowUpdate(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _n:go.GoInt):Void @:_0 __self__.value._sendWindowUpdate(_st, _n);
    @:keep
    public dynamic function _sendWindowUpdate32(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _n:go.GoInt32):Void @:_0 __self__.value._sendWindowUpdate32(_st, _n);
    @:keep
    public dynamic function _noteBodyRead(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _n:go.GoInt):Void @:_0 __self__.value._noteBodyRead(_st, _n);
    @:keep
    public dynamic function _noteBodyReadFromHandler(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _n:go.GoInt, _err:go.Error):Void @:_0 __self__.value._noteBodyReadFromHandler(_st, _n, _err);
    @:keep
    public dynamic function _write100ContinueHeaders(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>):Void @:_0 __self__.value._write100ContinueHeaders(_st);
    @:keep
    public dynamic function _writeHeaders(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _headerData:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>):go.Error return @:_0 __self__.value._writeHeaders(_st, _headerData);
    @:keep
    public dynamic function _runHandler(_rw:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _handler:(go._internal.net.http.Http_responsewriter.ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void):Void @:_0 __self__.value._runHandler(_rw, _req, _handler);
    @:keep
    public dynamic function _handlerDone():Void @:_0 __self__.value._handlerDone();
    @:keep
    public dynamic function _scheduleHandler(_streamID:go.GoUInt32, _rw:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _handler:(go._internal.net.http.Http_responsewriter.ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void):go.Error return @:_0 __self__.value._scheduleHandler(_streamID, _rw, _req, _handler);
    @:keep
    public dynamic function _newResponseWriter(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _req:go.Ref<go._internal.net.http.Http_request.Request>):go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> return @:_0 __self__.value._newResponseWriter(_st, _req);
    @:keep
    public dynamic function _newWriterAndRequestNoBody(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _rp:go._internal.net.http.Http_t_http2requestparam.T_http2requestParam):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>; var _1 : go.Ref<go._internal.net.http.Http_request.Request>; var _2 : go.Error; } return @:_0 __self__.value._newWriterAndRequestNoBody(_st, _rp);
    @:keep
    public dynamic function _newWriterAndRequest(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>; var _1 : go.Ref<go._internal.net.http.Http_request.Request>; var _2 : go.Error; } return @:_0 __self__.value._newWriterAndRequest(_st, _f);
    @:keep
    public dynamic function _newStream(_id:go.GoUInt32, _pusherID:go.GoUInt32, _state:go._internal.net.http.Http_t_http2streamstate.T_http2streamState):go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> return @:_0 __self__.value._newStream(_id, _pusherID, _state);
    @:keep
    public dynamic function _processPriority(_f:go.Ref<go._internal.net.http.Http_t_http2priorityframe.T_http2PriorityFrame>):go.Error return @:_0 __self__.value._processPriority(_f);
    @:keep
    public dynamic function _checkPriority(_streamID:go.GoUInt32, _p:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):go.Error return @:_0 __self__.value._checkPriority(_streamID, _p);
    @:keep
    public dynamic function _upgradeRequest(_req:go.Ref<go._internal.net.http.Http_request.Request>):Void @:_0 __self__.value._upgradeRequest(_req);
    @:keep
    public dynamic function _processHeaders(_f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error return @:_0 __self__.value._processHeaders(_f);
    @:keep
    public dynamic function _processGoAway(_f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>):go.Error return @:_0 __self__.value._processGoAway(_f);
    @:keep
    public dynamic function _processData(_f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>):go.Error return @:_0 __self__.value._processData(_f);
    @:keep
    public dynamic function _processSettingInitialWindowSize(_val:go.GoUInt32):go.Error return @:_0 __self__.value._processSettingInitialWindowSize(_val);
    @:keep
    public dynamic function _processSetting(_s:go._internal.net.http.Http_t_http2setting.T_http2Setting):go.Error return @:_0 __self__.value._processSetting(_s);
    @:keep
    public dynamic function _processSettings(_f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):go.Error return @:_0 __self__.value._processSettings(_f);
    @:keep
    public dynamic function _closeStream(_st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _err:go.Error):Void @:_0 __self__.value._closeStream(_st, _err);
    @:keep
    public dynamic function _processResetStream(_f:go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>):go.Error return @:_0 __self__.value._processResetStream(_f);
    @:keep
    public dynamic function _processWindowUpdate(_f:go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>):go.Error return @:_0 __self__.value._processWindowUpdate(_f);
    @:keep
    public dynamic function _processPing(_f:go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>):go.Error return @:_0 __self__.value._processPing(_f);
    @:keep
    public dynamic function _processFrame(_f:go._internal.net.http.Http_t_http2frame.T_http2Frame):go.Error return @:_0 __self__.value._processFrame(_f);
    @:keep
    public dynamic function _processFrameFromReader(_res:go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult):Bool return @:_0 __self__.value._processFrameFromReader(_res);
    @:keep
    public dynamic function _resetStream(_se:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError):Void @:_0 __self__.value._resetStream(_se);
    @:keep
    public dynamic function _shutDownIn(_d:go._internal.time.Time_duration.Duration):Void @:_0 __self__.value._shutDownIn(_d);
    @:keep
    public dynamic function _goAway(_code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode):Void @:_0 __self__.value._goAway(_code);
    @:keep
    public dynamic function _startGracefulShutdownInternal():Void @:_0 __self__.value._startGracefulShutdownInternal();
    @:keep
    public dynamic function _startGracefulShutdown():Void @:_0 __self__.value._startGracefulShutdown();
    @:keep
    public dynamic function _scheduleFrameWrite():Void @:_0 __self__.value._scheduleFrameWrite();
    @:keep
    public dynamic function _wroteFrame(_res:go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult):Void @:_0 __self__.value._wroteFrame(_res);
    @:keep
    public dynamic function _startFrameWrite(_wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void @:_0 __self__.value._startFrameWrite(_wr);
    @:keep
    public dynamic function _writeFrame(_wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void @:_0 __self__.value._writeFrame(_wr);
    @:keep
    public dynamic function _writeFrameFromHandler(_wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):go.Error return @:_0 __self__.value._writeFrameFromHandler(_wr);
    @:keep
    public dynamic function _writeDataFromHandler(_stream:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _data:go.Slice<go.GoUInt8>, _endStream:Bool):go.Error return @:_0 __self__.value._writeDataFromHandler(_stream, _data, _endStream);
    @:keep
    public dynamic function _readPreface():go.Error return @:_0 __self__.value._readPreface();
    @:keep
    public dynamic function _sendServeMsg(_msg:go.AnyInterface):Void @:_0 __self__.value._sendServeMsg(_msg);
    @:keep
    public dynamic function _onShutdownTimer():Void @:_0 __self__.value._onShutdownTimer();
    @:keep
    public dynamic function _onIdleTimer():Void @:_0 __self__.value._onIdleTimer();
    @:keep
    public dynamic function _onSettingsTimer():Void @:_0 __self__.value._onSettingsTimer();
    @:keep
    public dynamic function _awaitGracefulShutdown(_sharedCh:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>, _privateCh:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>):Void @:_0 __self__.value._awaitGracefulShutdown(_sharedCh, _privateCh);
    @:keep
    public dynamic function _serve():Void @:_0 __self__.value._serve();
    @:keep
    public dynamic function _notePanic():Void @:_0 __self__.value._notePanic();
    @:keep
    public dynamic function _stopShutdownTimer():Void @:_0 __self__.value._stopShutdownTimer();
    @:keep
    public dynamic function _closeAllStreamsOnConnClose():Void @:_0 __self__.value._closeAllStreamsOnConnClose();
    @:keep
    public dynamic function _writeFrameAsync(_wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest, _wd:go.Ref<go._internal.net.http.Http_t_http2writedata.T_http2writeData>):Void @:_0 __self__.value._writeFrameAsync(_wr, _wd);
    @:keep
    public dynamic function _readFrames():Void @:_0 __self__.value._readFrames();
    @:keep
    public dynamic function _canonicalHeader(_v:go.GoString):go.GoString return @:_0 __self__.value._canonicalHeader(_v);
    @:keep
    public dynamic function _condlogf(_err:go.Error, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._condlogf(_err, _format, ..._args);
    @:keep
    public dynamic function _logf(_format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._logf(_format, ..._args);
    @:keep
    public dynamic function _vlogf(_format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value._vlogf(_format, ..._args);
    @:keep
    public dynamic function _setConnState(_state:go._internal.net.http.Http_connstate.ConnState):Void @:_0 __self__.value._setConnState(_state);
    @:keep
    public dynamic function _state(_streamID:go.GoUInt32):{ var _0 : go._internal.net.http.Http_t_http2streamstate.T_http2streamState; var _1 : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>; } return @:_0 __self__.value._state(_streamID);
    @:keep
    public dynamic function headerEncoder():{ var _0 : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>; var _1 : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>; } return @:_0 __self__.value.headerEncoder();
    @:keep
    public dynamic function flush():go.Error return @:_0 __self__.value.flush();
    @:keep
    public dynamic function closeConn():go.Error return @:_0 __self__.value.closeConn();
    @:keep
    public dynamic function framer():go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> return @:_0 __self__.value.framer();
    @:keep
    public dynamic function _curOpenStreams():go.GoUInt32 return @:_0 __self__.value._curOpenStreams();
    @:keep
    public dynamic function _maxHeaderListSize():go.GoUInt32 return @:_0 __self__.value._maxHeaderListSize();
    @:keep
    public dynamic function _rejectConn(_err:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _debug:go.GoString):Void @:_0 __self__.value._rejectConn(_err, _debug);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2serverconnpointer.T_http2serverConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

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
class T_http2Framer_asInterface {
    @:keep
    public dynamic function _readMetaFrame(_hf:go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame>):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } return @:_0 __self__.value._readMetaFrame(_hf);
    @:keep
    public dynamic function _maxHeaderStringLen():go.GoInt return @:_0 __self__.value._maxHeaderStringLen();
    @:keep
    public dynamic function writeRawFrame(_t:go._internal.net.http.Http_t_http2frametype.T_http2FrameType, _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags, _streamID:go.GoUInt32, _payload:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.writeRawFrame(_t, _flags, _streamID, _payload);
    @:keep
    public dynamic function writePushPromise(_p:go._internal.net.http.Http_t_http2pushpromiseparam.T_http2PushPromiseParam):go.Error return @:_0 __self__.value.writePushPromise(_p);
    @:keep
    public dynamic function writeContinuation(_streamID:go.GoUInt32, _endHeaders:Bool, _headerBlockFragment:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.writeContinuation(_streamID, _endHeaders, _headerBlockFragment);
    @:keep
    public dynamic function writeRSTStream(_streamID:go.GoUInt32, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode):go.Error return @:_0 __self__.value.writeRSTStream(_streamID, _code);
    @:keep
    public dynamic function writePriority(_streamID:go.GoUInt32, _p:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):go.Error return @:_0 __self__.value.writePriority(_streamID, _p);
    @:keep
    public dynamic function writeHeaders(_p:go._internal.net.http.Http_t_http2headersframeparam.T_http2HeadersFrameParam):go.Error return @:_0 __self__.value.writeHeaders(_p);
    @:keep
    public dynamic function writeWindowUpdate(_streamID:go.GoUInt32, _incr:go.GoUInt32):go.Error return @:_0 __self__.value.writeWindowUpdate(_streamID, _incr);
    @:keep
    public dynamic function writeGoAway(_maxStreamID:go.GoUInt32, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _debugData:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.writeGoAway(_maxStreamID, _code, _debugData);
    @:keep
    public dynamic function writePing(_ack:Bool, _data:go.GoArray<go.GoUInt8>):go.Error return @:_0 __self__.value.writePing(_ack, _data);
    @:keep
    public dynamic function writeSettingsAck():go.Error return @:_0 __self__.value.writeSettingsAck();
    @:keep
    public dynamic function writeSettings(_settings:haxe.Rest<go._internal.net.http.Http_t_http2setting.T_http2Setting>):go.Error return @:_0 __self__.value.writeSettings(..._settings);
    @:keep
    public dynamic function _startWriteDataPadded(_streamID:go.GoUInt32, _endStream:Bool, _data:go.Slice<go.GoUInt8>, _pad:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._startWriteDataPadded(_streamID, _endStream, _data, _pad);
    @:keep
    public dynamic function writeDataPadded(_streamID:go.GoUInt32, _endStream:Bool, _data:go.Slice<go.GoUInt8>, _pad:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.writeDataPadded(_streamID, _endStream, _data, _pad);
    @:keep
    public dynamic function writeData(_streamID:go.GoUInt32, _endStream:Bool, _data:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.writeData(_streamID, _endStream, _data);
    @:keep
    public dynamic function _checkFrameOrder(_f:go._internal.net.http.Http_t_http2frame.T_http2Frame):go.Error return @:_0 __self__.value._checkFrameOrder(_f);
    @:keep
    public dynamic function _connError(_code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _reason:go.GoString):go.Error return @:_0 __self__.value._connError(_code, _reason);
    @:keep
    public dynamic function readFrame():{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } return @:_0 __self__.value.readFrame();
    @:keep
    public dynamic function errorDetail():go.Error return @:_0 __self__.value.errorDetail();
    @:keep
    public dynamic function setMaxReadFrameSize(_v:go.GoUInt32):Void @:_0 __self__.value.setMaxReadFrameSize(_v);
    @:keep
    public dynamic function setReuseFrames():Void @:_0 __self__.value.setReuseFrames();
    @:keep
    public dynamic function _writeUint32(_v:go.GoUInt32):Void @:_0 __self__.value._writeUint32(_v);
    @:keep
    public dynamic function _writeUint16(_v:go.GoUInt16):Void @:_0 __self__.value._writeUint16(_v);
    @:keep
    public dynamic function _writeBytes(_v:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._writeBytes(_v);
    @:keep
    public dynamic function _writeByte(_v:go.GoUInt8):Void @:_0 __self__.value._writeByte(_v);
    @:keep
    public dynamic function _logWrite():Void @:_0 __self__.value._logWrite();
    @:keep
    public dynamic function _endWrite():go.Error return @:_0 __self__.value._endWrite();
    @:keep
    public dynamic function _startWrite(_ftype:go._internal.net.http.Http_t_http2frametype.T_http2FrameType, _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags, _streamID:go.GoUInt32):Void @:_0 __self__.value._startWrite(_ftype, _flags, _streamID);
    @:keep
    public dynamic function _maxHeaderListSize():go.GoUInt32 return @:_0 __self__.value._maxHeaderListSize();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2framerpointer.T_http2FramerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

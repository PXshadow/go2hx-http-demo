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
class T_response_asInterface {
    @:keep
    public dynamic function closeNotify():go.Chan<Bool> return @:_0 __self__.value.closeNotify();
    @:keep
    public dynamic function hijack():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } return @:_0 __self__.value.hijack();
    @:keep
    public dynamic function _sendExpectationFailed():Void @:_0 __self__.value._sendExpectationFailed();
    @:keep
    public dynamic function flushError():go.Error return @:_0 __self__.value.flushError();
    @:keep
    public dynamic function flush():Void @:_0 __self__.value.flush();
    @:keep
    public dynamic function _closedRequestBodyEarly():Bool return @:_0 __self__.value._closedRequestBodyEarly();
    @:keep
    public dynamic function _shouldReuseConnection():Bool return @:_0 __self__.value._shouldReuseConnection();
    @:keep
    public dynamic function _finishRequest():Void @:_0 __self__.value._finishRequest();
    @:keep
    public dynamic function _write(_lenData:go.GoInt, _dataB:go.Slice<go.GoUInt8>, _dataS:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._write(_lenData, _dataB, _dataS);
    @:keep
    public dynamic function writeString(_data:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_data);
    @:keep
    public dynamic function write(_data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_data);
    @:keep
    public dynamic function _bodyAllowed():Bool return @:_0 __self__.value._bodyAllowed();
    @:keep
    public dynamic function writeHeader(_code:go.GoInt):Void @:_0 __self__.value.writeHeader(_code);
    @:keep
    public dynamic function header():go._internal.net.http.Http_header.Header return @:_0 __self__.value.header();
    @:keep
    public dynamic function readFrom(_src:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.readFrom(_src);
    @:keep
    public dynamic function _requestTooLarge():Void @:_0 __self__.value._requestTooLarge();
    @:keep
    public dynamic function _declareTrailer(_k:go.GoString):Void @:_0 __self__.value._declareTrailer(_k);
    @:keep
    public dynamic function _finalTrailers():go._internal.net.http.Http_header.Header return @:_0 __self__.value._finalTrailers();
    @:keep
    public dynamic function enableFullDuplex():go.Error return @:_0 __self__.value.enableFullDuplex();
    @:keep
    public dynamic function setWriteDeadline(_deadline:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_deadline);
    @:keep
    public dynamic function setReadDeadline(_deadline:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_deadline);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_responsepointer.T_responsePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

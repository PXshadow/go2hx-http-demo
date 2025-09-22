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
class T_http2clientStream_asInterface {
    @:keep
    public dynamic function _copyTrailers():Void @:_0 __self__.value._copyTrailers();
    @:keep
    public dynamic function _awaitFlowControl(_maxBytes:go.GoInt):{ var _0 : go.GoInt32; var _1 : go.Error; } return @:_0 __self__.value._awaitFlowControl(_maxBytes);
    @:keep
    public dynamic function _writeRequestBody(_req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error return @:_0 __self__.value._writeRequestBody(_req);
    @:keep
    public dynamic function _frameScratchBufferLen(_maxFrameSize:go.GoInt):go.GoInt return @:_0 __self__.value._frameScratchBufferLen(_maxFrameSize);
    @:keep
    public dynamic function _cleanupWriteRequest(_err:go.Error):Void @:_0 __self__.value._cleanupWriteRequest(_err);
    @:keep
    public dynamic function _encodeAndWriteHeaders(_req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error return @:_0 __self__.value._encodeAndWriteHeaders(_req);
    @:keep
    public dynamic function _writeRequest(_req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error return @:_0 __self__.value._writeRequest(_req);
    @:keep
    public dynamic function _doRequest(_req:go.Ref<go._internal.net.http.Http_request.Request>):Void @:_0 __self__.value._doRequest(_req);
    @:keep
    public dynamic function _closeReqBodyLocked():Void @:_0 __self__.value._closeReqBodyLocked();
    @:keep
    public dynamic function _abortRequestBodyWrite():Void @:_0 __self__.value._abortRequestBodyWrite();
    @:keep
    public dynamic function _abortStreamLocked(_err:go.Error):Void @:_0 __self__.value._abortStreamLocked(_err);
    @:keep
    public dynamic function _abortStream(_err:go.Error):Void @:_0 __self__.value._abortStream(_err);
    @:keep
    public dynamic function _get1xxTraceFunc():(go.GoInt, go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) -> go.Error return @:_0 __self__.value._get1xxTraceFunc();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2clientstreampointer.T_http2clientStreamPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

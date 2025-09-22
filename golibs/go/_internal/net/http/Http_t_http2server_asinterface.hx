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
class T_http2Server_asInterface {
    @:keep
    public dynamic function serveConn(_c:go._internal.net.Net_conn.Conn, _opts:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>):Void @:_0 __self__.value.serveConn(_c, _opts);
    @:keep
    public dynamic function _maxQueuedControlFrames():go.GoInt return @:_0 __self__.value._maxQueuedControlFrames();
    @:keep
    public dynamic function _maxEncoderHeaderTableSize():go.GoUInt32 return @:_0 __self__.value._maxEncoderHeaderTableSize();
    @:keep
    public dynamic function _maxDecoderHeaderTableSize():go.GoUInt32 return @:_0 __self__.value._maxDecoderHeaderTableSize();
    @:keep
    public dynamic function _maxConcurrentStreams():go.GoUInt32 return @:_0 __self__.value._maxConcurrentStreams();
    @:keep
    public dynamic function _maxReadFrameSize():go.GoUInt32 return @:_0 __self__.value._maxReadFrameSize();
    @:keep
    public dynamic function _initialStreamRecvWindowSize():go.GoInt32 return @:_0 __self__.value._initialStreamRecvWindowSize();
    @:keep
    public dynamic function _initialConnRecvWindowSize():go.GoInt32 return @:_0 __self__.value._initialConnRecvWindowSize();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2serverpointer.T_http2ServerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

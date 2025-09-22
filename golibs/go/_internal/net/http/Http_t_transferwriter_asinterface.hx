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
class T_transferWriter_asInterface {
    @:keep
    public dynamic function _unwrapBody():go._internal.io.Io_reader.Reader return @:_0 __self__.value._unwrapBody();
    @:keep
    public dynamic function _doBodyCopy(_dst:go._internal.io.Io_writer.Writer, _src:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value._doBodyCopy(_dst, _src);
    @:keep
    public dynamic function _writeBody(_w:go._internal.io.Io_writer.Writer):go.Error return @:_0 __self__.value._writeBody(_w);
    @:keep
    public dynamic function _writeHeader(_w:go._internal.io.Io_writer.Writer, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error return @:_0 __self__.value._writeHeader(_w, _trace);
    @:keep
    public dynamic function _shouldSendContentLength():Bool return @:_0 __self__.value._shouldSendContentLength();
    @:keep
    public dynamic function _probeRequestBody():Void @:_0 __self__.value._probeRequestBody();
    @:keep
    public dynamic function _shouldSendChunkedRequestBody():Bool return @:_0 __self__.value._shouldSendChunkedRequestBody();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_transferwriterpointer.T_transferWriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

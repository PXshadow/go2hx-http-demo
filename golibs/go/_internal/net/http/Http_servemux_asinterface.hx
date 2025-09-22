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
class ServeMux_asInterface {
    @:keep
    public dynamic function handleFunc(_pattern:go.GoString, _handler:(go._internal.net.http.Http_responsewriter.ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void):Void @:_0 __self__.value.handleFunc(_pattern, _handler);
    @:keep
    public dynamic function handle(_pattern:go.GoString, _handler:go._internal.net.http.Http_handler.Handler):Void @:_0 __self__.value.handle(_pattern, _handler);
    @:keep
    public dynamic function serveHTTP(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>):Void @:_0 __self__.value.serveHTTP(_w, _r);
    @:keep
    public dynamic function _handler(_host:go.GoString, _path:go.GoString):{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } return @:_0 __self__.value._handler(_host, _path);
    @:keep
    public dynamic function handler(_r:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } return @:_0 __self__.value.handler(_r);
    @:keep
    public dynamic function _shouldRedirectRLocked(_host:go.GoString, _path:go.GoString):Bool return @:_0 __self__.value._shouldRedirectRLocked(_host, _path);
    @:keep
    public dynamic function _redirectToPathSlash(_host:go.GoString, _path:go.GoString, _u:go.Ref<go._internal.net.url.Url_url.URL>):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : Bool; } return @:_0 __self__.value._redirectToPathSlash(_host, _path, _u);
    @:keep
    public dynamic function _match(_path:go.GoString):{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } return @:_0 __self__.value._match(_path);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_servemuxpointer.ServeMuxPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

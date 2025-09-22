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
class Client_asInterface {
    @:keep
    public dynamic function closeIdleConnections():Void @:_0 __self__.value.closeIdleConnections();
    @:keep
    public dynamic function head(_url:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.head(_url);
    @:keep
    public dynamic function postForm(_url:go.GoString, _data:go._internal.net.url.Url_values.Values):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.postForm(_url, _data);
    @:keep
    public dynamic function post(_url:go.GoString, _contentType:go.GoString, _body:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.post(_url, _contentType, _body);
    @:keep
    public dynamic function _makeHeadersCopier(_ireq:go.Ref<go._internal.net.http.Http_request.Request>):go.Ref<go._internal.net.http.Http_request.Request> -> Void return @:_0 __self__.value._makeHeadersCopier(_ireq);
    @:keep
    public dynamic function _do(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value._do(_req);
    @:keep
    public dynamic function do_(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.do_(_req);
    @:keep
    public dynamic function _checkRedirect(_req:go.Ref<go._internal.net.http.Http_request.Request>, _via:go.Slice<go.Ref<go._internal.net.http.Http_request.Request>>):go.Error return @:_0 __self__.value._checkRedirect(_req, _via);
    @:keep
    public dynamic function get(_url:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.get(_url);
    @:keep
    public dynamic function _transport():go._internal.net.http.Http_roundtripper.RoundTripper return @:_0 __self__.value._transport();
    @:keep
    public dynamic function _deadline():go._internal.time.Time_time.Time return @:_0 __self__.value._deadline();
    @:keep
    public dynamic function _send(_req:go.Ref<go._internal.net.http.Http_request.Request>, _deadline:go._internal.time.Time_time.Time):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } return @:_0 __self__.value._send(_req, _deadline);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_clientpointer.ClientPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

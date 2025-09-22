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
class Request_asInterface {
    @:keep
    public dynamic function _requiresHTTP1():Bool return @:_0 __self__.value._requiresHTTP1();
    @:keep
    public dynamic function _outgoingLength():go.GoInt64 return @:_0 __self__.value._outgoingLength();
    @:keep
    public dynamic function _isReplayable():Bool return @:_0 __self__.value._isReplayable();
    @:keep
    public dynamic function _closeBody():go.Error return @:_0 __self__.value._closeBody();
    @:keep
    public dynamic function _wantsClose():Bool return @:_0 __self__.value._wantsClose();
    @:keep
    public dynamic function _wantsHttp10KeepAlive():Bool return @:_0 __self__.value._wantsHttp10KeepAlive();
    @:keep
    public dynamic function _expectsContinue():Bool return @:_0 __self__.value._expectsContinue();
    @:keep
    public dynamic function formFile(_key:go.GoString):{ var _0 : go._internal.mime.multipart.Multipart_file.File; var _1 : go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>; var _2 : go.Error; } return @:_0 __self__.value.formFile(_key);
    @:keep
    public dynamic function postFormValue(_key:go.GoString):go.GoString return @:_0 __self__.value.postFormValue(_key);
    @:keep
    public dynamic function formValue(_key:go.GoString):go.GoString return @:_0 __self__.value.formValue(_key);
    @:keep
    public dynamic function parseMultipartForm(_maxMemory:go.GoInt64):go.Error return @:_0 __self__.value.parseMultipartForm(_maxMemory);
    @:keep
    public dynamic function parseForm():go.Error return @:_0 __self__.value.parseForm();
    @:keep
    public dynamic function setBasicAuth(_username:go.GoString, _password:go.GoString):Void @:_0 __self__.value.setBasicAuth(_username, _password);
    @:keep
    public dynamic function basicAuth():{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } return @:_0 __self__.value.basicAuth();
    @:keep
    public dynamic function _write(_w:go._internal.io.Io_writer.Writer, _usingProxy:Bool, _extraHeaders:go._internal.net.http.Http_header.Header, _waitForContinue:() -> Bool):go.Error return @:_0 __self__.value._write(_w, _usingProxy, _extraHeaders, _waitForContinue);
    @:keep
    public dynamic function writeProxy(_w:go._internal.io.Io_writer.Writer):go.Error return @:_0 __self__.value.writeProxy(_w);
    @:keep
    public dynamic function write(_w:go._internal.io.Io_writer.Writer):go.Error return @:_0 __self__.value.write(_w);
    @:keep
    public dynamic function _isH2Upgrade():Bool return @:_0 __self__.value._isH2Upgrade();
    @:keep
    public dynamic function _multipartReader(_allowMixed:Bool):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } return @:_0 __self__.value._multipartReader(_allowMixed);
    @:keep
    public dynamic function multipartReader():{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } return @:_0 __self__.value.multipartReader();
    @:keep
    public dynamic function referer():go.GoString return @:_0 __self__.value.referer();
    @:keep
    public dynamic function addCookie(_c:go.Ref<go._internal.net.http.Http_cookie.Cookie>):Void @:_0 __self__.value.addCookie(_c);
    @:keep
    public dynamic function cookie(_name:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_cookie.Cookie>; var _1 : go.Error; } return @:_0 __self__.value.cookie(_name);
    @:keep
    public dynamic function cookies():go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> return @:_0 __self__.value.cookies();
    @:keep
    public dynamic function userAgent():go.GoString return @:_0 __self__.value.userAgent();
    @:keep
    public dynamic function protoAtLeast(_major:go.GoInt, _minor:go.GoInt):Bool return @:_0 __self__.value.protoAtLeast(_major, _minor);
    @:keep
    public dynamic function clone(_ctx:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.Http_request.Request> return @:_0 __self__.value.clone(_ctx);
    @:keep
    public dynamic function withContext(_ctx:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.Http_request.Request> return @:_0 __self__.value.withContext(_ctx);
    @:keep
    public dynamic function context():go._internal.context.Context_context.Context return @:_0 __self__.value.context();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_requestpointer.RequestPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

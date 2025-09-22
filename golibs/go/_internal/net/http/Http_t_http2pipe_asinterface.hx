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
class T_http2pipe_asInterface {
    @:keep
    public dynamic function done():go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> return @:_0 __self__.value.done();
    @:keep
    public dynamic function err():go.Error return @:_0 __self__.value.err();
    @:keep
    public dynamic function _closeDoneLocked():Void @:_0 __self__.value._closeDoneLocked();
    @:keep
    public dynamic function _closeWithError(_dst:go.Ref<go.Error>, _err:go.Error, _fn:() -> Void):Void @:_0 __self__.value._closeWithError(_dst, _err, _fn);
    @:keep
    public dynamic function _closeWithErrorAndCode(_err:go.Error, _fn:() -> Void):Void @:_0 __self__.value._closeWithErrorAndCode(_err, _fn);
    @:keep
    public dynamic function breakWithError(_err:go.Error):Void @:_0 __self__.value.breakWithError(_err);
    @:keep
    public dynamic function closeWithError(_err:go.Error):Void @:_0 __self__.value.closeWithError(_err);
    @:keep
    public dynamic function write(_d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_d);
    @:keep
    public dynamic function read(_d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_d);
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function _setBuffer(_b:go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer):Void @:_0 __self__.value._setBuffer(_b);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2pipepointer.T_http2pipePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

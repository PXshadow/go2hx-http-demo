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
class T_connReader_asInterface {
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function _closeNotify():Void @:_0 __self__.value._closeNotify();
    @:keep
    public dynamic function _handleReadError(__12:go.Error):Void @:_0 __self__.value._handleReadError(__12);
    @:keep
    public dynamic function _hitReadLimit():Bool return @:_0 __self__.value._hitReadLimit();
    @:keep
    public dynamic function _setInfiniteReadLimit():Void @:_0 __self__.value._setInfiniteReadLimit();
    @:keep
    public dynamic function _setReadLimit(_remain:go.GoInt64):Void @:_0 __self__.value._setReadLimit(_remain);
    @:keep
    public dynamic function _abortPendingRead():Void @:_0 __self__.value._abortPendingRead();
    @:keep
    public dynamic function _backgroundRead():Void @:_0 __self__.value._backgroundRead();
    @:keep
    public dynamic function _startBackgroundRead():Void @:_0 __self__.value._startBackgroundRead();
    @:keep
    public dynamic function _unlock():Void @:_0 __self__.value._unlock();
    @:keep
    public dynamic function _lock():Void @:_0 __self__.value._lock();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_connreaderpointer.T_connReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

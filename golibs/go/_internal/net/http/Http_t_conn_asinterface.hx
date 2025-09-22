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
class T_conn_asInterface {
    @:keep
    public dynamic function _serve(_ctx:go._internal.context.Context_context.Context):Void @:_0 __self__.value._serve(_ctx);
    @:keep
    public dynamic function _getState():{ var _0 : go._internal.net.http.Http_connstate.ConnState; var _1 : go.GoInt64; } return @:_0 __self__.value._getState();
    @:keep
    public dynamic function _setState(_nc:go._internal.net.Net_conn.Conn, _state:go._internal.net.http.Http_connstate.ConnState, _runHook:Bool):Void @:_0 __self__.value._setState(_nc, _state, _runHook);
    @:keep
    public dynamic function _closeWriteAndWait():Void @:_0 __self__.value._closeWriteAndWait();
    @:keep
    public dynamic function _close():Void @:_0 __self__.value._close();
    @:keep
    public dynamic function _finalFlush():Void @:_0 __self__.value._finalFlush();
    @:keep
    public dynamic function _readRequest(_ctx:go._internal.context.Context_context.Context):{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } return @:_0 __self__.value._readRequest(_ctx);
    @:keep
    public dynamic function _hijackLocked():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } return @:_0 __self__.value._hijackLocked();
    @:keep
    public dynamic function _hijacked():Bool return @:_0 __self__.value._hijacked();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_connpointer.T_connPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

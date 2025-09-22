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
class T_http2MetaHeadersFrame_asInterface {
    @:keep
    public dynamic function _checkPseudos():go.Error return @:_0 __self__.value._checkPseudos();
    @:keep
    public dynamic function pseudoFields():go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> return @:_0 __self__.value.pseudoFields();
    @:keep
    public dynamic function regularFields():go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> return @:_0 __self__.value.regularFields();
    @:keep
    public dynamic function pseudoValue(_pseudo:go.GoString):go.GoString return @:_0 __self__.value.pseudoValue(_pseudo);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeDebug(_0:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Void @:_0 __self__.value._writeDebug(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _invalidate():Void @:_0 __self__.value._invalidate();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _checkValid():Void @:_0 __self__.value._checkValid();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function streamEnded():Bool return @:_0 __self__.value.streamEnded();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function headersEnded():Bool return @:_0 __self__.value.headersEnded();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function headerBlockFragment():go.Slice<go.GoUInt8> return @:_0 __self__.value.headerBlockFragment();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function header():go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader return @:_0 __self__.value.header();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function hasPriority():Bool return @:_0 __self__.value.hasPriority();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2metaheadersframepointer.T_http2MetaHeadersFramePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}

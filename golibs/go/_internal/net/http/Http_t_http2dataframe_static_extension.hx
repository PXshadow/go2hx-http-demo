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
@:keep @:allow(go._internal.net.http.Http.T_http2DataFrame_asInterface) class T_http2DataFrame_static_extension {
    @:keep
    @:tdfield
    static public function data( _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>):go.Slice<go.GoUInt8> {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1994"
        _f._checkValid();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1995"
        return (@:checkr _f ?? throw "null pointer dereference")._data;
    }
    @:keep
    @:tdfield
    static public function streamEnded( _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>):Bool {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1986"
        return (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.flags.has((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags));
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _writeDebug( __self__:go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame, _0:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Void return @:_5 __self__._writeDebug(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _invalidate( __self__:go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame):Void return @:_5 __self__._invalidate();
    @:embedded
    @:embeddededffieldsffun
    public static function _checkValid( __self__:go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame):Void return @:_5 __self__._checkValid();
    @:embedded
    @:embeddededffieldsffun
    public static function string( __self__:go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame):go.GoString return @:_5 __self__.string();
    @:embedded
    @:embeddededffieldsffun
    public static function header( __self__:go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame):go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader return @:_5 __self__.header();
}

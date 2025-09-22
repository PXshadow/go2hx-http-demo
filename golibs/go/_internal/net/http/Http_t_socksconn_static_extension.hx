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
@:keep @:allow(go._internal.net.http.Http.T_socksConn_asInterface) class T_socksConn_static_extension {
    @:keep
    @:tdfield
    static public function boundAddr( _c:go.Ref<go._internal.net.http.Http_t_socksconn.T_socksConn>):go._internal.net.Net_addr.Addr {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_socksconn.T_socksConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L270"
        if (({
            final value = _c;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L271"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L273"
        return (@:checkr _c ?? throw "null pointer dereference")._boundAddr;
    }
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.http.Http_t_socksconn.T_socksConn):go.Error return @:_5 __self__.close();
}

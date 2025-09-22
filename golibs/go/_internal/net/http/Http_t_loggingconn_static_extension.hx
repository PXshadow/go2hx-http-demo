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
@:keep @:allow(go._internal.net.http.Http.T_loggingConn_asInterface) class T_loggingConn_static_extension {
    @:keep
    @:tdfield
    static public function close( _c:go.Ref<go._internal.net.http.Http_t_loggingconn.T_loggingConn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_loggingconn.T_loggingConn> = _c;
        var _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3585"
        go._internal.log.Log_printf.printf(("%s.Close() = ..." : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        _err = (@:checkr _c ?? throw "null pointer dereference").conn.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3587"
        go._internal.log.Log_printf.printf(("%s.Close() = %v" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3588"
        return _err;
    }
    @:keep
    @:tdfield
    static public function read( _c:go.Ref<go._internal.net.http.Http_t_loggingconn.T_loggingConn>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_loggingconn.T_loggingConn> = _c;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3578"
        go._internal.log.Log_printf.printf(("%s.Read(%d) = ...." : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((_p.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference").conn.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3580"
        go._internal.log.Log_printf.printf(("%s.Read(%d) = %d, %v" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((_p.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3581"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function write( _c:go.Ref<go._internal.net.http.Http_t_loggingconn.T_loggingConn>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_loggingconn.T_loggingConn> = _c;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3571"
        go._internal.log.Log_printf.printf(("%s.Write(%d) = ...." : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((_p.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference").conn.write(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3573"
        go._internal.log.Log_printf.printf(("%s.Write(%d) = %d, %v" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((_p.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3574"
        return { _0 : _n, _1 : _err };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.http.Http_t_loggingconn.T_loggingConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.http.Http_t_loggingconn.T_loggingConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.http.Http_t_loggingconn.T_loggingConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.http.Http_t_loggingconn.T_loggingConn):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.http.Http_t_loggingconn.T_loggingConn):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
}

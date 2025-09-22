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
@:keep @:allow(go._internal.net.http.Http.T_http2outflow_asInterface) class T_http2outflow_static_extension {
    @:keep
    @:tdfield
    static public function _add( _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>, _n:go.GoInt32):Bool {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow> = _f;
        var _sum = ((@:checkr _f ?? throw "null pointer dereference")._n + _n : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1412"
        if (((_sum > _n : Bool)) == (((@:checkr _f ?? throw "null pointer dereference")._n > (0 : go.GoInt32) : Bool))) {
            (@:checkr _f ?? throw "null pointer dereference")._n = _sum;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1414"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1416"
        return false;
    }
    @:keep
    @:tdfield
    static public function _take( _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>, _n:go.GoInt32):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1399"
        if ((_n > _f._available() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1400"
            throw new go.AnyInterface(("internal error: took too much" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _f ?? throw "null pointer dereference")._n = ((@:checkr _f ?? throw "null pointer dereference")._n - (_n) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1403"
        if (({
            final value = (@:checkr _f ?? throw "null pointer dereference")._conn;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            (@:checkr (@:checkr _f ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._n = ((@:checkr (@:checkr _f ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._n - (_n) : go.GoInt32);
        };
    }
    @:keep
    @:tdfield
    static public function _available( _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>):go.GoInt32 {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow> = _f;
        var _n = ((@:checkr _f ?? throw "null pointer dereference")._n : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1392"
        if ((({
            final value = (@:checkr _f ?? throw "null pointer dereference")._conn;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr (@:checkr _f ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._n < _n : Bool) : Bool)) {
            _n = (@:checkr (@:checkr _f ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._n;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1395"
        return _n;
    }
    @:keep
    @:tdfield
    static public function _setConnFlow( _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>, _cf:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._conn = _cf;
    }
}

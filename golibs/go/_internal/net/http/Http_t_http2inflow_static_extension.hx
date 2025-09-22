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
@:keep @:allow(go._internal.net.http.Http.T_http2inflow_asInterface) class T_http2inflow_static_extension {
    @:keep
    @:tdfield
    static public function _take( _f:go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow>, _n:go.GoUInt32):Bool {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1355"
        if ((_n > ((@:checkr _f ?? throw "null pointer dereference")._avail : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1356"
            return false;
        };
        (@:checkr _f ?? throw "null pointer dereference")._avail = ((@:checkr _f ?? throw "null pointer dereference")._avail - ((_n : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1359"
        return true;
    }
    @:keep
    @:tdfield
    static public function _add( _f:go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow>, _n:go.GoInt):go.GoInt32 {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow> = _f;
        var _connAdd = (0 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1331"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1332"
            throw new go.AnyInterface(("negative update" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _unsent = (((@:checkr _f ?? throw "null pointer dereference")._unsent : go.GoInt64) + (_n : go.GoInt64) : go.GoInt64);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1338"
        if (((_unsent + ((@:checkr _f ?? throw "null pointer dereference")._avail : go.GoInt64) : go.GoInt64) > (2147483647i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1339"
            throw new go.AnyInterface(("flow control update exceeds maximum window size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _f ?? throw "null pointer dereference")._unsent = (_unsent : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1342"
        if ((((@:checkr _f ?? throw "null pointer dereference")._unsent < (4096 : go.GoInt32) : Bool) && ((@:checkr _f ?? throw "null pointer dereference")._unsent < (@:checkr _f ?? throw "null pointer dereference")._avail : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1345"
            return _connAdd = (0 : go.GoInt32);
        };
        (@:checkr _f ?? throw "null pointer dereference")._avail = ((@:checkr _f ?? throw "null pointer dereference")._avail + ((@:checkr _f ?? throw "null pointer dereference")._unsent) : go.GoInt32);
        (@:checkr _f ?? throw "null pointer dereference")._unsent = (0 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1349"
        return _connAdd = (_unsent : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function _init( _f:go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow>, _n:go.GoInt32):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._avail = _n;
    }
}

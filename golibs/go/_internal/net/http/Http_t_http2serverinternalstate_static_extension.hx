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
@:keep @:allow(go._internal.net.http.Http.T_http2serverInternalState_asInterface) class T_http2serverInternalState_static_extension {
    @:keep
    @:tdfield
    static public function _startGracefulShutdown( _s:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState>):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4045"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4046"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4048"
        (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4049"
        if ((@:checkr _s ?? throw "null pointer dereference")._activeConns != null) for (_sc => _ in (@:checkr _s ?? throw "null pointer dereference")._activeConns) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4050"
            _sc._startGracefulShutdown();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4052"
        (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function _unregisterConn( _s:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState>, _sc:go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4036"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4037"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4039"
        (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4040"
        if ((@:checkr _s ?? throw "null pointer dereference")._activeConns != null) (@:checkr _s ?? throw "null pointer dereference")._activeConns.__remove__(_sc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4041"
        (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function _registerConn( _s:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState>, _sc:go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4027"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4028"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4030"
        (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
        (@:checkr _s ?? throw "null pointer dereference")._activeConns[_sc] = ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4032"
        (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
    }
}

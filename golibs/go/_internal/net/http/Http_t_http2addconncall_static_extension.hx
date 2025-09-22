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
@:keep @:allow(go._internal.net.http.Http.T_http2addConnCall_asInterface) class T_http2addConnCall_static_extension {
    @:keep
    @:tdfield
    static public function _run( _c:go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>, _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _key:go.GoString, _tc:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall> = _c;
        var __tmp__ = _t.newClientConn(go.Go.asInterface(_tc, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn }))), _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        var _p = (@:checkr _c ?? throw "null pointer dereference")._p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L922"
        (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L923"
        if (_err != null) {
            (@:checkr _c ?? throw "null pointer dereference")._err = _err;
        } else {
            (@:checkr _cc ?? throw "null pointer dereference")._getConnCalled = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L927"
            _p._addConnLocked(_key?.__copy__(), _cc);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L929"
        if ((@:checkr _p ?? throw "null pointer dereference")._addConnCalls != null) (@:checkr _p ?? throw "null pointer dereference")._addConnCalls.__remove__(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L930"
        (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L931"
        if ((@:checkr _c ?? throw "null pointer dereference")._done != null) (@:checkr _c ?? throw "null pointer dereference")._done.__close__();
    }
}

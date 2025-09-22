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
@:keep @:allow(go._internal.net.http.Http.T_http2dialCall_asInterface) class T_http2dialCall_static_extension {
    @:keep
    @:tdfield
    static public function _dial( _c:go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>, _ctx:go._internal.context.Context_context.Context, _addr:go.GoString):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall> = _c;
        {};
        {
            var __tmp__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._t._dialClientConn(_ctx, _addr?.__copy__(), false);
            (@:checkr _c ?? throw "null pointer dereference")._res = @:tmpset0 __tmp__._0;
            (@:checkr _c ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L864"
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L865"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._dialing != null) (@:checkr (@:checkr _c ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._dialing.__remove__(_addr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L866"
        if ((@:checkr _c ?? throw "null pointer dereference")._err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L867"
            (@:checkr _c ?? throw "null pointer dereference")._p._addConnLocked(_addr?.__copy__(), (@:checkr _c ?? throw "null pointer dereference")._res);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L869"
        (@:checkr (@:checkr _c ?? throw "null pointer dereference")._p ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L871"
        if ((@:checkr _c ?? throw "null pointer dereference")._done != null) (@:checkr _c ?? throw "null pointer dereference")._done.__close__();
    }
}

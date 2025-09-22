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
function _http2traceGotConn(_req:go.Ref<go._internal.net.http.Http_request.Request>, _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _reused:Bool):Void {
        var _trace = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_req.context());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10226"
        if ((({
            final value = _trace;
            (value == null || (value : Dynamic).__nil__);
        }) || ((@:checkr _trace ?? throw "null pointer dereference").gotConn == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10227"
            return;
        };
        var _ci = ({ conn : (@:checkr _cc ?? throw "null pointer dereference")._tconn } : go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo);
        _ci.reused = _reused;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10231"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
        _ci.wasIdle = (((@:checkr _cc ?? throw "null pointer dereference")._streams.length == (0 : go.GoInt)) && _reused : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10233"
        if ((_ci.wasIdle && !(@:checkr _cc ?? throw "null pointer dereference")._lastActive.isZero() : Bool)) {
            _ci.idleTime = go._internal.time.Time_since.since((@:checkr _cc ?? throw "null pointer dereference")._lastActive?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10236"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10238"
        (@:checkr _trace ?? throw "null pointer dereference").gotConn(_ci?.__copy__());
    }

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
function _checkIfNoneMatch(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>):go._internal.net.http.Http_t_condresult.T_condResult {
        var _inm = ((@:checkr _r ?? throw "null pointer dereference").header._get(("If-None-Match" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L458"
        if (_inm == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L459"
            return (0 : go._internal.net.http.Http_t_condresult.T_condResult);
        };
        var _buf = (_inm?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L462"
        while (true) {
            _buf = go._internal.net.textproto.Textproto_trimstring.trimString(_buf?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L464"
            if ((_buf.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L465"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L467"
            if (_buf[(0 : go.GoInt)] == ((44 : go.GoUInt8))) {
                _buf = (_buf.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L469"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L471"
            if (_buf[(0 : go.GoInt)] == ((42 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L472"
                return (2 : go._internal.net.http.Http_t_condresult.T_condResult);
            };
            var __tmp__ = go._internal.net.http.Http__scanetag._scanETag(_buf?.__copy__()), _etag:go.GoString = __tmp__._0, _remain:go.GoString = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L475"
            if (_etag == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L476"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L478"
            if (go._internal.net.http.Http__etagweakmatch._etagWeakMatch(_etag?.__copy__(), _w.header()._get(("Etag" : go.GoString))?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L479"
                return (2 : go._internal.net.http.Http_t_condresult.T_condResult);
            };
            _buf = _remain?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L483"
        return (1 : go._internal.net.http.Http_t_condresult.T_condResult);
    }

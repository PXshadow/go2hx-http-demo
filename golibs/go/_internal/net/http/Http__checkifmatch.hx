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
function _checkIfMatch(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>):go._internal.net.http.Http_t_condresult.T_condResult {
        var _im = ((@:checkr _r ?? throw "null pointer dereference").header.get(("If-Match" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L409"
        if (_im == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L410"
            return (0 : go._internal.net.http.Http_t_condresult.T_condResult);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L412"
        while (true) {
            _im = go._internal.net.textproto.Textproto_trimstring.trimString(_im?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L414"
            if ((_im.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L415"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L417"
            if (_im[(0 : go.GoInt)] == ((44 : go.GoUInt8))) {
                _im = (_im.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L419"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L421"
            if (_im[(0 : go.GoInt)] == ((42 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L422"
                return (1 : go._internal.net.http.Http_t_condresult.T_condResult);
            };
            var __tmp__ = go._internal.net.http.Http__scanetag._scanETag(_im?.__copy__()), _etag:go.GoString = __tmp__._0, _remain:go.GoString = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L425"
            if (_etag == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L426"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L428"
            if (go._internal.net.http.Http__etagstrongmatch._etagStrongMatch(_etag?.__copy__(), _w.header()._get(("Etag" : go.GoString))?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L429"
                return (1 : go._internal.net.http.Http_t_condresult.T_condResult);
            };
            _im = _remain?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L434"
        return (2 : go._internal.net.http.Http_t_condresult.T_condResult);
    }

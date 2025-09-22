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
function _checkIfModifiedSince(_r:go.Ref<go._internal.net.http.Http_request.Request>, _modtime:go._internal.time.Time_time.Time):go._internal.net.http.Http_t_condresult.T_condResult {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L487"
        if ((((@:checkr _r ?? throw "null pointer dereference").method != ("GET" : go.GoString)) && ((@:checkr _r ?? throw "null pointer dereference").method != ("HEAD" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L488"
            return (0 : go._internal.net.http.Http_t_condresult.T_condResult);
        };
        var _ims = ((@:checkr _r ?? throw "null pointer dereference").header.get(("If-Modified-Since" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L491"
        if (((_ims == (go.Go.str() : go.GoString)) || go._internal.net.http.Http__iszerotime._isZeroTime(_modtime?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L492"
            return (0 : go._internal.net.http.Http_t_condresult.T_condResult);
        };
        var __tmp__ = go._internal.net.http.Http_parsetime.parseTime(_ims?.__copy__()), _t:go._internal.time.Time_time.Time = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L495"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L496"
            return (0 : go._internal.net.http.Http_t_condresult.T_condResult);
        };
        _modtime = _modtime.truncate((1000000000i64 : go._internal.time.Time_duration.Duration))?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L501"
        {
            var _ret = (_modtime.compare(_t?.__copy__()) : go.GoInt);
            if ((_ret <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L502"
                return (2 : go._internal.net.http.Http_t_condresult.T_condResult);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L504"
        return (1 : go._internal.net.http.Http_t_condresult.T_condResult);
    }

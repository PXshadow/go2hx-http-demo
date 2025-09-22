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
function _checkPreconditions(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _modtime:go._internal.time.Time_time.Time):{ var _0 : Bool; var _1 : go.GoString; } {
        var _done = false, _rangeHeader = ("" : go.GoString);
        var _ch = (go._internal.net.http.Http__checkifmatch._checkIfMatch(_w, _r) : go._internal.net.http.Http_t_condresult.T_condResult);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L572"
        if (_ch == ((0 : go._internal.net.http.Http_t_condresult.T_condResult))) {
            _ch = go._internal.net.http.Http__checkifunmodifiedsince._checkIfUnmodifiedSince(_r, _modtime?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L575"
        if (_ch == ((2 : go._internal.net.http.Http_t_condresult.T_condResult))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L576"
            _w.writeHeader((412 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L577"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; } = { _0 : true, _1 : (go.Go.str() : go.GoString)?.__copy__() };
                _done = __tmp__._0;
                _rangeHeader = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L579"
        {
            final __value__ = go._internal.net.http.Http__checkifnonematch._checkIfNoneMatch(_w, _r);
            if (__value__ == ((2 : go._internal.net.http.Http_t_condresult.T_condResult))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L581"
                if ((((@:checkr _r ?? throw "null pointer dereference").method == ("GET" : go.GoString)) || ((@:checkr _r ?? throw "null pointer dereference").method == ("HEAD" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L582"
                    go._internal.net.http.Http__writenotmodified._writeNotModified(_w);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L583"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; } = { _0 : true, _1 : (go.Go.str() : go.GoString)?.__copy__() };
                        _done = __tmp__._0;
                        _rangeHeader = __tmp__._1;
                        __tmp__;
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L585"
                    _w.writeHeader((412 : go.GoInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L586"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; } = { _0 : true, _1 : (go.Go.str() : go.GoString)?.__copy__() };
                        _done = __tmp__._0;
                        _rangeHeader = __tmp__._1;
                        __tmp__;
                    };
                };
            } else if (__value__ == ((0 : go._internal.net.http.Http_t_condresult.T_condResult))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L589"
                if (go._internal.net.http.Http__checkifmodifiedsince._checkIfModifiedSince(_r, _modtime?.__copy__()) == ((2 : go._internal.net.http.Http_t_condresult.T_condResult))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L590"
                    go._internal.net.http.Http__writenotmodified._writeNotModified(_w);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L591"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; } = { _0 : true, _1 : (go.Go.str() : go.GoString)?.__copy__() };
                        _done = __tmp__._0;
                        _rangeHeader = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        _rangeHeader = (@:checkr _r ?? throw "null pointer dereference").header._get(("Range" : go.GoString))?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L596"
        if (((_rangeHeader != (go.Go.str() : go.GoString)) && (go._internal.net.http.Http__checkifrange._checkIfRange(_w, _r, _modtime?.__copy__()) == (2 : go._internal.net.http.Http_t_condresult.T_condResult)) : Bool)) {
            _rangeHeader = (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L599"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.GoString; } = { _0 : false, _1 : _rangeHeader?.__copy__() };
            _done = __tmp__._0;
            _rangeHeader = __tmp__._1;
            __tmp__;
        };
    }

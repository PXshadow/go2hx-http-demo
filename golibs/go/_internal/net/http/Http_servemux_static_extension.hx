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
@:keep @:allow(go._internal.net.http.Http.ServeMux_asInterface) class ServeMux_static_extension {
    @:keep
    @:tdfield
    static public function handleFunc( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _pattern:go.GoString, _handler:(go._internal.net.http.Http_responsewriter.ResponseWriter, go.Ref<go._internal.net.http.Http_request.Request>) -> Void):Void {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2564"
        if (_handler == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2565"
            throw new go.AnyInterface(("http: nil handler" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2567"
        _mux.handle(_pattern?.__copy__(), go.Go.asInterface((_handler : go._internal.net.http.Http_handlerfunc.HandlerFunc), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_handlerfuncdothandlerfunc.__type__godot_internaldotnetdothttpdotHttp_handlerfuncdotHandlerFunc));
    }
    @:keep
    @:tdfield
    static public function handle( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _pattern:go.GoString, _handler:go._internal.net.http.Http_handler.Handler):Void {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2520"
            (@:checkr _mux ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _mux ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2523"
            if (_pattern == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2524"
                throw new go.AnyInterface(("http: invalid pattern" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2526"
            if (_handler == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2527"
                throw new go.AnyInterface(("http: nil handler" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2529"
            {
                var __tmp__ = ((@:checkr _mux ?? throw "null pointer dereference")._m != null && (@:checkr _mux ?? throw "null pointer dereference")._m.__exists__(_pattern?.__copy__()) ? { _0 : (@:checkr _mux ?? throw "null pointer dereference")._m[_pattern?.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.http.Http_t_muxentry.T_muxEntry), _1 : false }), __12:go._internal.net.http.Http_t_muxentry.T_muxEntry = __tmp__._0, _exist:Bool = __tmp__._1;
                if (_exist) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2530"
                    throw new go.AnyInterface((("http: multiple registrations for " : go.GoString) + _pattern?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2533"
            if ((@:checkr _mux ?? throw "null pointer dereference")._m == null) {
                (@:checkr _mux ?? throw "null pointer dereference")._m = (({
                    final x = new go.GoMap.GoStringMap<go._internal.net.http.Http_t_muxentry.T_muxEntry>();
                    x.__defaultValue__ = () -> ({} : go._internal.net.http.Http_t_muxentry.T_muxEntry);
                    {};
                    x;
                } : go.GoMap<go.GoString, go._internal.net.http.Http_t_muxentry.T_muxEntry>) : go.GoMap<go.GoString, go._internal.net.http.Http_t_muxentry.T_muxEntry>);
            };
            var _e = ({ _h : _handler, _pattern : _pattern?.__copy__() } : go._internal.net.http.Http_t_muxentry.T_muxEntry);
            (@:checkr _mux ?? throw "null pointer dereference")._m[_pattern] = _e?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2538"
            if (_pattern[((_pattern.length) - (1 : go.GoInt) : go.GoInt)] == ((47 : go.GoUInt8))) {
                (@:checkr _mux ?? throw "null pointer dereference")._es = go._internal.net.http.Http__appendsorted._appendSorted((@:checkr _mux ?? throw "null pointer dereference")._es, _e?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2542"
            if (_pattern[(0 : go.GoInt)] != ((47 : go.GoUInt8))) {
                (@:checkr _mux ?? throw "null pointer dereference")._hosts = true;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return;
            };
        };
    }
    @:keep
    @:tdfield
    static public function serveHTTP( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>):Void {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2506"
        if ((@:checkr _r ?? throw "null pointer dereference").requestURI == (("*" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2507"
            if (_r.protoAtLeast((1 : go.GoInt), (1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2508"
                _w.header().set(("Connection" : go.GoString), ("close" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2510"
            _w.writeHeader((400 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2511"
            return;
        };
        var __tmp__ = _mux.handler(_r), _h:go._internal.net.http.Http_handler.Handler = __tmp__._0, __12:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2514"
        _h.serveHTTP(_w, _r);
    }
    @:keep
    @:tdfield
    static public function _handler( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _host:go.GoString, _path:go.GoString):{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _h = (null : go._internal.net.http.Http_handler.Handler), _pattern = ("" : go.GoString);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2487"
            (@:checkr _mux ?? throw "null pointer dereference")._mu.rLock();
            {
                final __f__ = (@:checkr _mux ?? throw "null pointer dereference")._mu.rUnlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2491"
            if ((@:checkr _mux ?? throw "null pointer dereference")._hosts) {
                {
                    var __tmp__ = _mux._match((_host + _path?.__copy__() : go.GoString)?.__copy__());
                    _h = @:tmpset0 __tmp__._0;
                    _pattern = @:tmpset0 __tmp__._1?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2494"
            if (_h == null) {
                {
                    var __tmp__ = _mux._match(_path?.__copy__());
                    _h = @:tmpset0 __tmp__._0;
                    _pattern = @:tmpset0 __tmp__._1?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2497"
            if (_h == null) {
                {
                    final __tmp__0 = go._internal.net.http.Http_notfoundhandler.notFoundHandler();
                    final __tmp__1 = (go.Go.str() : go.GoString)?.__copy__();
                    _h = @:binopAssign __tmp__0;
                    _pattern = @:binopAssign __tmp__1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2500"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return { _0 : _h, _1 : _pattern };
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : _h, _1 : _pattern };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : _h, _1 : _pattern };
            };
        };
    }
    @:keep
    @:tdfield
    static public function handler( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _r:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        var _h = (null : go._internal.net.http.Http_handler.Handler), _pattern = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2453"
        if ((@:checkr _r ?? throw "null pointer dereference").method == (("CONNECT" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2457"
            {
                var __tmp__ = _mux._redirectToPathSlash((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host?.__copy__(), (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__(), (@:checkr _r ?? throw "null pointer dereference").uRL), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2458"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } = { _0 : go._internal.net.http.Http_redirecthandler.redirectHandler((_u.string() : go.GoString)?.__copy__(), (301 : go.GoInt)), _1 : (@:checkr _u ?? throw "null pointer dereference").path?.__copy__() };
                        _h = __tmp__._0;
                        _pattern = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2461"
            return _mux._handler((@:checkr _r ?? throw "null pointer dereference").host?.__copy__(), (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__());
        };
        var _host = (go._internal.net.http.Http__striphostport._stripHostPort((@:checkr _r ?? throw "null pointer dereference").host?.__copy__())?.__copy__() : go.GoString);
        var _path = (go._internal.net.http.Http__cleanpath._cleanPath((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2471"
        {
            var __tmp__ = _mux._redirectToPathSlash(_host?.__copy__(), _path?.__copy__(), (@:checkr _r ?? throw "null pointer dereference").uRL), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2472"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } = { _0 : go._internal.net.http.Http_redirecthandler.redirectHandler((_u.string() : go.GoString)?.__copy__(), (301 : go.GoInt)), _1 : (@:checkr _u ?? throw "null pointer dereference").path?.__copy__() };
                    _h = __tmp__._0;
                    _pattern = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2475"
        if (_path != ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path)) {
            {
                var __tmp__ = _mux._handler(_host?.__copy__(), _path?.__copy__());
                _pattern = @:tmpset0 __tmp__._1?.__copy__();
            };
            var _u = (go.Go.setRef(({ path : _path?.__copy__(), rawQuery : (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").rawQuery?.__copy__() } : go._internal.net.url.Url_url.URL), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2478"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } = { _0 : go._internal.net.http.Http_redirecthandler.redirectHandler((_u.string() : go.GoString)?.__copy__(), (301 : go.GoInt)), _1 : _pattern?.__copy__() };
                _h = __tmp__._0;
                _pattern = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2481"
        return _mux._handler(_host?.__copy__(), (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _shouldRedirectRLocked( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _host:go.GoString, _path:go.GoString):Bool {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        var _p = (new go.Slice<go.GoString>(2, 2, ...[_path?.__copy__(), (_host + _path?.__copy__() : go.GoString)?.__copy__()]).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2416"
        if (_p != null) for (__12 => _c in _p) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2417"
            {
                var __tmp__ = ((@:checkr _mux ?? throw "null pointer dereference")._m != null && (@:checkr _mux ?? throw "null pointer dereference")._m.__exists__(_c?.__copy__()) ? { _0 : (@:checkr _mux ?? throw "null pointer dereference")._m[_c?.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.http.Http_t_muxentry.T_muxEntry), _1 : false }), __13:go._internal.net.http.Http_t_muxentry.T_muxEntry = __tmp__._0, _exist:Bool = __tmp__._1;
                if (_exist) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2418"
                    return false;
                };
            };
        };
        var _n = (_path.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2423"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2424"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2426"
        if (_p != null) for (__13 => _c in _p) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2427"
            {
                var __tmp__ = ((@:checkr _mux ?? throw "null pointer dereference")._m != null && (@:checkr _mux ?? throw "null pointer dereference")._m.__exists__((_c + ("/" : go.GoString)?.__copy__() : go.GoString)?.__copy__()) ? { _0 : (@:checkr _mux ?? throw "null pointer dereference")._m[(_c + ("/" : go.GoString)?.__copy__() : go.GoString)?.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.http.Http_t_muxentry.T_muxEntry), _1 : false }), __14:go._internal.net.http.Http_t_muxentry.T_muxEntry = __tmp__._0, _exist:Bool = __tmp__._1;
                if (_exist) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2428"
                    return _path[(_n - (1 : go.GoInt) : go.GoInt)] != ((47 : go.GoUInt8));
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2432"
        return false;
    }
    @:keep
    @:tdfield
    static public function _redirectToPathSlash( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _host:go.GoString, _path:go.GoString, _u:go.Ref<go._internal.net.url.Url_url.URL>):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : Bool; } {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2399"
        (@:checkr _mux ?? throw "null pointer dereference")._mu.rLock();
        var _shouldRedirect = (_mux._shouldRedirectRLocked(_host?.__copy__(), _path?.__copy__()) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2401"
        (@:checkr _mux ?? throw "null pointer dereference")._mu.rUnlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2402"
        if (!_shouldRedirect) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2403"
            return { _0 : _u, _1 : false };
        };
        _path = (_path + ("/" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        _u = (go.Go.setRef(({ path : _path?.__copy__(), rawQuery : (@:checkr _u ?? throw "null pointer dereference").rawQuery?.__copy__() } : go._internal.net.url.Url_url.URL), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2407"
        return { _0 : _u, _1 : true };
    }
    @:keep
    @:tdfield
    static public function _match( _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux>, _path:go.GoString):{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } {
        @:recv var _mux:go.Ref<go._internal.net.http.Http_servemux.ServeMux> = _mux;
        var _h = (null : go._internal.net.http.Http_handler.Handler), _pattern = ("" : go.GoString);
        var __tmp__ = ((@:checkr _mux ?? throw "null pointer dereference")._m != null && (@:checkr _mux ?? throw "null pointer dereference")._m.__exists__(_path?.__copy__()) ? { _0 : (@:checkr _mux ?? throw "null pointer dereference")._m[_path?.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.http.Http_t_muxentry.T_muxEntry), _1 : false }), _v:go._internal.net.http.Http_t_muxentry.T_muxEntry = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2380"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2381"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } = { _0 : _v._h, _1 : _v._pattern?.__copy__() };
                _h = __tmp__._0;
                _pattern = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2386"
        if ((@:checkr _mux ?? throw "null pointer dereference")._es != null) for (__12 => _e in (@:checkr _mux ?? throw "null pointer dereference")._es) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2387"
            if (go._internal.strings.Strings_hasprefix.hasPrefix(_path?.__copy__(), _e._pattern?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2388"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } = { _0 : _e._h, _1 : _e._pattern?.__copy__() };
                    _h = __tmp__._0;
                    _pattern = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2391"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_handler.Handler; var _1 : go.GoString; } = { _0 : (null : go._internal.net.http.Http_handler.Handler), _1 : (go.Go.str() : go.GoString)?.__copy__() };
            _h = __tmp__._0;
            _pattern = __tmp__._1;
            __tmp__;
        };
    }
}

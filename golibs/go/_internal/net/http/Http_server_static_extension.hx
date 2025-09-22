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
@:keep @:allow(go._internal.net.http.Http.Server_asInterface) class Server_static_extension {
    @:keep
    @:tdfield
    static public function _onceSetNextProtoDefaults( _srv:go.Ref<go._internal.net.http.Http_server.Server>):Void {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3319"
        if (go._internal.net.http.Http__omitbundledhttp2._omitBundledHTTP2) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3320"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3322"
        if (go._internal.net.http.Http__http2server._http2server.value() == (("0" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3323"
            go._internal.net.http.Http__http2server._http2server.incNonDefault();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3324"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3328"
        if ((@:checkr _srv ?? throw "null pointer dereference").tLSNextProto == null) {
            var _conf = (go.Go.setRef(({ newWriteScheduler : function():go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3330"
                return go._internal.net.http.Http__http2newprioritywritescheduler._http2NewPriorityWriteScheduler(null);
            } } : go._internal.net.http.Http_t_http2server.T_http2Server), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverdott_http2server.__type__godot_internaldotnetdothttpdotHttp_t_http2serverdotT_http2Server })) : go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>);
            (@:checkr _srv ?? throw "null pointer dereference")._nextProtoErr = go._internal.net.http.Http__http2configureserver._http2ConfigureServer(_srv, _conf);
        };
    }
    @:keep
    @:tdfield
    static public function _onceSetNextProtoDefaults_Serve( _srv:go.Ref<go._internal.net.http.Http_server.Server>):Void {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3308"
        if (_srv._shouldConfigureHTTP2ForServe()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3309"
            _srv._onceSetNextProtoDefaults();
        };
    }
    @:keep
    @:tdfield
    static public function _setupHTTP2_Serve( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3303"
        (@:checkr _srv ?? throw "null pointer dereference")._nextProtoOnce.do_(_srv._onceSetNextProtoDefaults_Serve);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3304"
        return (@:checkr _srv ?? throw "null pointer dereference")._nextProtoErr;
    }
    @:keep
    @:tdfield
    static public function _setupHTTP2_ServeTLS( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3290"
        (@:checkr _srv ?? throw "null pointer dereference")._nextProtoOnce.do_(_srv._onceSetNextProtoDefaults);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3291"
        return (@:checkr _srv ?? throw "null pointer dereference")._nextProtoErr;
    }
    @:keep
    @:tdfield
    static public function listenAndServeTLS( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _certFile:go.GoString, _keyFile:go.GoString):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3268"
            if (_srv._shuttingDown()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3269"
                return go._internal.net.http.Http_errserverclosed.errServerClosed;
            };
            var _addr = ((@:checkr _srv ?? throw "null pointer dereference").addr?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3272"
            if (_addr == ((go.Go.str() : go.GoString))) {
                _addr = (":https" : go.GoString);
            };
            var __tmp__ = go._internal.net.Net_listen.listen(("tcp" : go.GoString), _addr?.__copy__()), _ln:go._internal.net.Net_listener.Listener = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3277"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3278"
                return _err;
            };
            {
                final __f__ = _ln.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3283"
            {
                final __ret__:go.Error = _srv.serveTLS(_ln, _certFile?.__copy__(), _keyFile?.__copy__());
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _logf( _s:go.Ref<go._internal.net.http.Http_server.Server>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3211"
        if (({
            final value = (@:checkr _s ?? throw "null pointer dereference").errorLog;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3212"
            (@:checkr _s ?? throw "null pointer dereference").errorLog.printf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3214"
            go._internal.log.Log_printf.printf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        };
    }
    @:keep
    @:tdfield
    static public function setKeepAlivesEnabled( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _v:Bool):Void {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3198"
        if (_v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3199"
            (@:checkr _srv ?? throw "null pointer dereference")._disableKeepAlives.store(false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3200"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3202"
        (@:checkr _srv ?? throw "null pointer dereference")._disableKeepAlives.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3205"
        _srv._closeIdleConns();
    }
    @:keep
    @:tdfield
    static public function _shuttingDown( _s:go.Ref<go._internal.net.http.Http_server.Server>):Bool {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3190"
        return (@:checkr _s ?? throw "null pointer dereference")._inShutdown.load();
    }
    @:keep
    @:tdfield
    static public function _doKeepAlives( _s:go.Ref<go._internal.net.http.Http_server.Server>):Bool {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3186"
        return (!(@:checkr _s ?? throw "null pointer dereference")._disableKeepAlives.load() && !_s._shuttingDown() : Bool);
    }
    @:keep
    @:tdfield
    static public function _readHeaderTimeout( _s:go.Ref<go._internal.net.http.Http_server.Server>):go._internal.time.Time_duration.Duration {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3179"
        if ((@:checkr _s ?? throw "null pointer dereference").readHeaderTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3180"
            return (@:checkr _s ?? throw "null pointer dereference").readHeaderTimeout;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3182"
        return (@:checkr _s ?? throw "null pointer dereference").readTimeout;
    }
    @:keep
    @:tdfield
    static public function _idleTimeout( _s:go.Ref<go._internal.net.http.Http_server.Server>):go._internal.time.Time_duration.Duration {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3172"
        if ((@:checkr _s ?? throw "null pointer dereference").idleTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3173"
            return (@:checkr _s ?? throw "null pointer dereference").idleTimeout;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3175"
        return (@:checkr _s ?? throw "null pointer dereference").readTimeout;
    }
    @:keep
    @:tdfield
    static public function _trackConn( _s:go.Ref<go._internal.net.http.Http_server.Server>, _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, _add:Bool):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3159"
            (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _s ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3161"
            if ((@:checkr _s ?? throw "null pointer dereference")._activeConn == null) {
                (@:checkr _s ?? throw "null pointer dereference")._activeConn = ({
                    final x = new go.GoMap.GoRefMap<go.Ref<go._internal.net.http.Http_t_conn.T_conn>, go._internal.net.http.Http_t__struct_0.T__struct_0>();
                    {};
                    cast x;
                } : go.GoMap<go.Ref<go._internal.net.http.Http_t_conn.T_conn>, go._internal.net.http.Http_t__struct_0.T__struct_0>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3164"
            if (_add) {
                (@:checkr _s ?? throw "null pointer dereference")._activeConn[_c] = ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3167"
                if ((@:checkr _s ?? throw "null pointer dereference")._activeConn != null) (@:checkr _s ?? throw "null pointer dereference")._activeConn.__remove__(_c);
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
    static public function _trackListener( _s:go.Ref<go._internal.net.http.Http_server.Server>, _ln:go.Ref<go._internal.net.Net_listener.Listener>, _add:Bool):Bool {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3140"
            (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _s ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3142"
            if ((@:checkr _s ?? throw "null pointer dereference")._listeners == null) {
                (@:checkr _s ?? throw "null pointer dereference")._listeners = ({
                    final x = new go.GoMap.GoRefMap<go.Ref<go._internal.net.Net_listener.Listener>, go._internal.net.http.Http_t__struct_0.T__struct_0>();
                    {};
                    cast x;
                } : go.GoMap<go.Ref<go._internal.net.Net_listener.Listener>, go._internal.net.http.Http_t__struct_0.T__struct_0>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3145"
            if (_add) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3146"
                if (_s._shuttingDown()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3147"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return false;
                    };
                };
                (@:checkr _s ?? throw "null pointer dereference")._listeners[_ln] = ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3150"
                (@:checkr _s ?? throw "null pointer dereference")._listenerGroup.add((1 : go.GoInt));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3152"
                if ((@:checkr _s ?? throw "null pointer dereference")._listeners != null) (@:checkr _s ?? throw "null pointer dereference")._listeners.__remove__(_ln);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3153"
                (@:checkr _s ?? throw "null pointer dereference")._listenerGroup.done();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3155"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return true;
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
                return false;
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
                return false;
            };
        };
    }
    @:keep
    @:tdfield
    static public function serveTLS( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _l:go._internal.net.Net_listener.Listener, _certFile:go.GoString, _keyFile:go.GoString):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3106"
        {
            var _err = (_srv._setupHTTP2_ServeTLS() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3107"
                return _err;
            };
        };
        var _config = go._internal.net.http.Http__clonetlsconfig._cloneTLSConfig((@:checkr _srv ?? throw "null pointer dereference").tLSConfig);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3111"
        if (!go._internal.net.http.Http__strslicecontains._strSliceContains((@:checkr _config ?? throw "null pointer dereference").nextProtos, ("http/1.1" : go.GoString))) {
            (@:checkr _config ?? throw "null pointer dereference").nextProtos = ((@:checkr _config ?? throw "null pointer dereference").nextProtos.__append__(("http/1.1" : go.GoString)) : go.Slice<go.GoString>);
        };
        var _configHasCert = ((((@:checkr _config ?? throw "null pointer dereference").certificates.length) > (0 : go.GoInt) : Bool) || ((@:checkr _config ?? throw "null pointer dereference").getCertificate != null) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3116"
        if (((!_configHasCert || _certFile != ((go.Go.str() : go.GoString)) : Bool) || (_keyFile != (go.Go.str() : go.GoString)) : Bool)) {
            var _err:go.Error = (null : go.Error);
            (@:checkr _config ?? throw "null pointer dereference").certificates = (new go.Slice<go._internal.crypto.tls.Tls_certificate.Certificate>((1 : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((1 : go.GoInt).toBasic() > 0 ? (1 : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.tls.Tls_certificate.Certificate)]) : go.Slice<go._internal.crypto.tls.Tls_certificate.Certificate>);
            {
                var __tmp__ = go._internal.crypto.tls.Tls_loadx509keypair.loadX509KeyPair(_certFile?.__copy__(), _keyFile?.__copy__());
                (@:checkr _config ?? throw "null pointer dereference").certificates[(0 : go.GoInt)] = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3120"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3121"
                return _err;
            };
        };
        var _tlsListener = (go._internal.crypto.tls.Tls_newlistener.newListener(_l, _config) : go._internal.net.Net_listener.Listener);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3126"
        return _srv.serve(_tlsListener);
    }
    @:keep
    @:tdfield
    static public function serve( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _l:go._internal.net.Net_listener.Listener):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3027"
            {
                var _fn = go._internal.net.http.Http__testhookserverserve._testHookServerServe;
                if (_fn != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3028"
                    _fn(_srv, _l);
                };
            };
            var _origListener = (_l : go._internal.net.Net_listener.Listener);
            _l = go.Go.asInterface((go.Go.setRef(({ listener : _l } : go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_oncecloselistenerdott_oncecloselistener.__type__godot_internaldotnetdothttpdotHttp_t_oncecloselistenerdotT_onceCloseListener })) : go.Ref<go._internal.net.http.Http_t_oncecloselistener.T_onceCloseListener>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_oncecloselistenerdott_oncecloselistener.__type__godot_internaldotnetdothttpdotHttp_t_oncecloselistenerdotT_onceCloseListener }));
            {
                final __f__ = _l.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3035"
            {
                var _err = (_srv._setupHTTP2_Serve() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3036"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3039"
            if (!_srv._trackListener((go.Go.setRef(_l, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_listenerdotlistener.__type__godot_internaldotnetdotNet_listenerdotListener })) : go.Ref<go._internal.net.Net_listener.Listener>), true)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3040"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return go._internal.net.http.Http_errserverclosed.errServerClosed;
                };
            };
            {
                var _a0 = (go.Go.setRef(_l, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_listenerdotlistener.__type__godot_internaldotnetdotNet_listenerdotListener })) : go.Ref<go._internal.net.Net_listener.Listener>);
                var _a1 = false;
                final __f__ = _srv._trackListener;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0, _a1) });
            };
            var _baseCtx = (go._internal.context.Context_background.background() : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3045"
            if ((@:checkr _srv ?? throw "null pointer dereference").baseContext != null) {
                _baseCtx = (@:checkr _srv ?? throw "null pointer dereference").baseContext(_origListener);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3047"
                if (_baseCtx == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3048"
                    throw new go.AnyInterface(("BaseContext returned a nil context" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
            var _tempDelay:go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
            var _ctx = (go._internal.context.Context_withvalue.withValue(_baseCtx, new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_servercontextkey.serverContextKey, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey }))), new go.AnyInterface(go.Go.asInterface(_srv, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer })))) : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3055"
            while (true) {
                var __tmp__ = _l.accept(), _rw:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3057"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3058"
                    if (_srv._shuttingDown()) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3059"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return go._internal.net.http.Http_errserverclosed.errServerClosed;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3061"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = _err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_errordoterror.__type__godot_internaldotnetdotNet_errordotError) : go._internal.net.Net_error.Error), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go._internal.net.Net_error.Error), _1 : false };
                        }, _ne = __tmp__._0, _ok = __tmp__._1;
                        if ((_ok && _ne.temporary() : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3062"
                            if (_tempDelay == ((0i64 : go._internal.time.Time_duration.Duration))) {
                                _tempDelay = (5000000i64 : go._internal.time.Time_duration.Duration);
                            } else {
                                _tempDelay = (_tempDelay * ((2i64 : go._internal.time.Time_duration.Duration)) : go._internal.time.Time_duration.Duration);
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3067"
                            {
                                var _max = (1000000000i64 : go._internal.time.Time_duration.Duration);
                                if ((_tempDelay > _max : Bool)) {
                                    _tempDelay = _max;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3070"
                            _srv._logf(("http: Accept error: %v; retrying in %v" : go.GoString), ({
                                final __t__ = _err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), new go.AnyInterface(go.Go.asInterface(_tempDelay, _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration)));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3071"
                            go._internal.time.Time_sleep.sleep(_tempDelay);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3072"
                            continue;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3074"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
                var _connCtx = (_ctx : go._internal.context.Context_context.Context);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3077"
                {
                    var _cc = ((@:checkr _srv ?? throw "null pointer dereference").connContext : (go._internal.context.Context_context.Context, go._internal.net.Net_conn.Conn) -> go._internal.context.Context_context.Context);
                    if (_cc != null) {
                        _connCtx = _cc(_connCtx, _rw);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3079"
                        if (_connCtx == null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3080"
                            throw new go.AnyInterface(("ConnContext returned nil" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                        };
                    };
                };
                _tempDelay = (0i64 : go._internal.time.Time_duration.Duration);
                var _c = _srv._newConn(_rw);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3085"
                _c._setState((@:checkr _c ?? throw "null pointer dereference")._rwc, (0 : go._internal.net.http.Http_connstate.ConnState), true);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3086"
                {
                    final __tmp__0 = _connCtx;
                    go.Go.routine(() -> _c._serve(__tmp__0));
                };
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _shouldConfigureHTTP2ForServe( _srv:go.Ref<go._internal.net.http.Http_server.Server>):Bool {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2993"
        if (({
            final value = (@:checkr _srv ?? throw "null pointer dereference").tLSConfig;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3000"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3009"
        return go._internal.net.http.Http__strslicecontains._strSliceContains((@:checkr (@:checkr _srv ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos, ("h2" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function listenAndServe( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2974"
        if (_srv._shuttingDown()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2975"
            return go._internal.net.http.Http_errserverclosed.errServerClosed;
        };
        var _addr = ((@:checkr _srv ?? throw "null pointer dereference").addr?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2978"
        if (_addr == ((go.Go.str() : go.GoString))) {
            _addr = (":http" : go.GoString);
        };
        var __tmp__ = go._internal.net.Net_listen.listen(("tcp" : go.GoString), _addr?.__copy__()), _ln:go._internal.net.Net_listener.Listener = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2982"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2983"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2985"
        return _srv.serve(_ln);
    }
    @:keep
    @:tdfield
    static public function _closeListenersLocked( _s:go.Ref<go._internal.net.http.Http_server.Server>):go.Error {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2863"
        if ((@:checkr _s ?? throw "null pointer dereference")._listeners != null) for (_ln => _ in (@:checkr _s ?? throw "null pointer dereference")._listeners) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2864"
            {
                var _cerr = ((_ln : go._internal.net.Net_listener.Listener).close() : go.Error);
                if (((_cerr != null) && (_err == null) : Bool)) {
                    _err = _cerr;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2868"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _closeIdleConns( _s:go.Ref<go._internal.net.http.Http_server.Server>):Bool {
        @:recv var _s:go.Ref<go._internal.net.http.Http_server.Server> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2838"
            (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _s ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _quiescent = (true : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2841"
            if ((@:checkr _s ?? throw "null pointer dereference")._activeConn != null) for (_c => _ in (@:checkr _s ?? throw "null pointer dereference")._activeConn) {
                var __tmp__ = _c._getState(), _st:go._internal.net.http.Http_connstate.ConnState = __tmp__._0, _unixSec:go.GoInt64 = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2846"
                if (((_st == (0 : go._internal.net.http.Http_connstate.ConnState)) && (_unixSec < (go._internal.time.Time_now.now().unix() - (5i64 : go.GoInt64) : go.GoInt64) : Bool) : Bool)) {
                    _st = (2 : go._internal.net.http.Http_connstate.ConnState);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2849"
                if (((_st != (2 : go._internal.net.http.Http_connstate.ConnState)) || (_unixSec == (0i64 : go.GoInt64)) : Bool)) {
                    _quiescent = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2853"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2855"
                (@:checkr _c ?? throw "null pointer dereference")._rwc.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2856"
                if ((@:checkr _s ?? throw "null pointer dereference")._activeConn != null) (@:checkr _s ?? throw "null pointer dereference")._activeConn.__remove__(_c);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2858"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _quiescent;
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
                return false;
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
                return false;
            };
        };
    }
    @:keep
    @:tdfield
    static public function registerOnShutdown( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _f:() -> Void):Void {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2830"
        (@:checkr _srv ?? throw "null pointer dereference")._mu.lock();
        (@:checkr _srv ?? throw "null pointer dereference")._onShutdown = ((@:checkr _srv ?? throw "null pointer dereference")._onShutdown.__append__(_f) : go.Slice<() -> Void>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2832"
        (@:checkr _srv ?? throw "null pointer dereference")._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function shutdown( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2787"
            (@:checkr _srv ?? throw "null pointer dereference")._inShutdown.store(true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2789"
            (@:checkr _srv ?? throw "null pointer dereference")._mu.lock();
            var _lnerr = (_srv._closeListenersLocked() : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2791"
            if ((@:checkr _srv ?? throw "null pointer dereference")._onShutdown != null) for (__12 => _f in (@:checkr _srv ?? throw "null pointer dereference")._onShutdown) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2792"
                {
                    {};
                    go.Go.routine(() -> _f());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2794"
            (@:checkr _srv ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2795"
            (@:checkr _srv ?? throw "null pointer dereference")._listenerGroup.wait_();
            var _pollIntervalBase = (1000000i64 : go._internal.time.Time_duration.Duration);
            var _nextPollInterval = (function():go._internal.time.Time_duration.Duration {
                var _interval = (_pollIntervalBase + (go._internal.math.rand.Rand_intn.intn(((_pollIntervalBase / (10i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration) : go.GoInt)) : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
                _pollIntervalBase = (_pollIntervalBase * ((2i64 : go._internal.time.Time_duration.Duration)) : go._internal.time.Time_duration.Duration);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2803"
                if ((_pollIntervalBase > (500000000i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                    _pollIntervalBase = (500000000i64 : go._internal.time.Time_duration.Duration);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2806"
                return _interval;
            } : () -> go._internal.time.Time_duration.Duration);
            var _timer = go._internal.time.Time_newtimer.newTimer(_nextPollInterval());
            {
                final __f__ = _timer.stop;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2811"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2812"
                if (_srv._closeIdleConns()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2813"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _lnerr;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2815"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _ctx.done();
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2817"
                                    {
                                        final __ret__:go.Error = _ctx.err();
                                        for (defer in __deferstack__) {
                                            if (defer.ran) continue;
                                            defer.ran = true;
                                            defer.f();
                                        };
                                        return __ret__;
                                    };
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = (@:checkr _timer ?? throw "null pointer dereference").c;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2819"
                                    _timer.reset(_nextPollInterval());
                                };
                            };
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
                };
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function close( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go.Error {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2737"
            (@:checkr _srv ?? throw "null pointer dereference")._inShutdown.store(true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2738"
            (@:checkr _srv ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _srv ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _err = (_srv._closeListenersLocked() : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2746"
            (@:checkr _srv ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2747"
            (@:checkr _srv ?? throw "null pointer dereference")._listenerGroup.wait_();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2748"
            (@:checkr _srv ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2750"
            if ((@:checkr _srv ?? throw "null pointer dereference")._activeConn != null) for (_c => _ in (@:checkr _srv ?? throw "null pointer dereference")._activeConn) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2751"
                (@:checkr _c ?? throw "null pointer dereference")._rwc.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2752"
                if ((@:checkr _srv ?? throw "null pointer dereference")._activeConn != null) (@:checkr _srv ?? throw "null pointer dereference")._activeConn.__remove__(_c);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2754"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _err;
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _tlsHandshakeTimeout( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go._internal.time.Time_duration.Duration {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        var _ret:go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L886"
        for (__12 => _v in (new go.GoArray<go._internal.time.Time_duration.Duration>(3, 3, ...[(@:checkr _srv ?? throw "null pointer dereference").readHeaderTimeout, (@:checkr _srv ?? throw "null pointer dereference").readTimeout, (@:checkr _srv ?? throw "null pointer dereference").writeTimeout]).__setNumber64__() : go.GoArray<go._internal.time.Time_duration.Duration>).__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L891"
            if ((_v <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L892"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L894"
            if (((_ret == (0i64 : go._internal.time.Time_duration.Duration)) || (_v < _ret : Bool) : Bool)) {
                _ret = _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L898"
        return _ret;
    }
    @:keep
    @:tdfield
    static public function _initialReadLimitSize( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go.GoInt64 {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L876"
        return ((_srv._maxHeaderBytes() : go.GoInt64) + (4096i64 : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _maxHeaderBytes( _srv:go.Ref<go._internal.net.http.Http_server.Server>):go.GoInt {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L869"
        if (((@:checkr _srv ?? throw "null pointer dereference").maxHeaderBytes > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L870"
            return (@:checkr _srv ?? throw "null pointer dereference").maxHeaderBytes;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L872"
        return (1048576 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _newConn( _srv:go.Ref<go._internal.net.http.Http_server.Server>, _rwc:go._internal.net.Net_conn.Conn):go.Ref<go._internal.net.http.Http_t_conn.T_conn> {
        @:recv var _srv:go.Ref<go._internal.net.http.Http_server.Server> = _srv;
        var _c = (go.Go.setRef(({ _server : _srv, _rwc : _rwc } : go._internal.net.http.Http_t_conn.T_conn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_conndott_conn.__type__godot_internaldotnetdothttpdotHttp_t_conndotT_conn })) : go.Ref<go._internal.net.http.Http_t_conn.T_conn>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L629"
        if (false) {
            (@:checkr _c ?? throw "null pointer dereference")._rwc = go._internal.net.http.Http__newloggingconn._newLoggingConn(("server" : go.GoString), (@:checkr _c ?? throw "null pointer dereference")._rwc);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L632"
        return _c;
    }
}

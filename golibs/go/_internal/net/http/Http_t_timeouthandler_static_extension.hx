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
@:keep @:allow(go._internal.net.http.Http.T_timeoutHandler_asInterface) class T_timeoutHandler_static_extension {
    @:keep
    @:tdfield
    static public function serveHTTP( _h:go.Ref<go._internal.net.http.Http_t_timeouthandler.T_timeoutHandler>, _w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>):Void {
        @:recv var _h:go.Ref<go._internal.net.http.Http_t_timeouthandler.T_timeoutHandler> = _h;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _ctx = ((@:checkr _h ?? throw "null pointer dereference")._testContext : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3378"
            if (_ctx == null) {
                var _cancelCtx:go._internal.context.Context_cancelfunc.CancelFunc = (null : go._internal.context.Context_cancelfunc.CancelFunc);
                {
                    var __tmp__ = go._internal.context.Context_withtimeout.withTimeout(_r.context(), (@:checkr _h ?? throw "null pointer dereference")._dt);
                    _ctx = @:tmpset0 __tmp__._0;
                    _cancelCtx = @:tmpset0 __tmp__._1;
                };
                {
                    final __f__ = _cancelCtx;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
            };
            _r = _r.withContext(_ctx);
            var _done = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            var _tw = (go.Go.setRef(({ _w : _w, _h : (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header), _req : _r } : go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_timeoutwriterdott_timeoutwriter.__type__godot_internaldotnetdothttpdotHttp_t_timeoutwriterdotT_timeoutWriter })) : go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter>);
            var _panicChan = (new go.Chan<go.AnyInterface>((1 : go.GoInt).toBasic(), () -> (null : go.AnyInterface)) : go.Chan<go.AnyInterface>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3391"
            go.Go.routine(() -> ({
                var a = function():Void {
                    var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
                    try {
                        {
                            __deferstack__.unshift({ ran : false, f : () -> ({
                                var a = function():Void {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3393"
                                    {
                                        var _p = ({
                                            final r = go.Go.recover_exception;
                                            go.Go.recover_exception = null;
                                            r;
                                        } : go.AnyInterface);
                                        if (({
                                            final value = _p;
                                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                        })) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3394"
                                            _panicChan.__send__(_p);
                                        };
                                    };
                                };
                                a();
                            }) });
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3397"
                        (@:checkr _h ?? throw "null pointer dereference")._handler.serveHTTP(go.Go.asInterface(_tw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_timeoutwriterdott_timeoutwriter.__type__godot_internaldotnetdothttpdotHttp_t_timeoutwriterdotT_timeoutWriter })), _r);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3398"
                        if (_done != null) _done.__close__();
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
                };
                a();
            }));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3400"
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = _panicChan;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _p = __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3402"
                                throw ({
                                    final __t__ = _p;
                                    if (__t__ == null) {
                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.interfaceType(true, []))).__setNil__();
                                    } else {
                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                    };
                                });
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = _done;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3404"
                                (@:checkr _tw ?? throw "null pointer dereference")._mu.lock();
                                {
                                    final __f__ = (@:checkr _tw ?? throw "null pointer dereference")._mu.unlock;
                                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                                };
                                var _dst = (_w.header() : go._internal.net.http.Http_header.Header);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3407"
                                if ((@:checkr _tw ?? throw "null pointer dereference")._h != null) for (_k => _vv in (@:checkr _tw ?? throw "null pointer dereference")._h) {
                                    _dst[_k] = _vv;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3410"
                                if (!(@:checkr _tw ?? throw "null pointer dereference")._wroteHeader) {
                                    (@:checkr _tw ?? throw "null pointer dereference")._code = (200 : go.GoInt);
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3413"
                                _w.writeHeader((@:checkr _tw ?? throw "null pointer dereference")._code);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3414"
                                _w.write((@:checkr _tw ?? throw "null pointer dereference")._wbuf.bytes());
                            };
                        };
                    } else if ({
                        if (__c__2 == null) {
                            __c__2 = _ctx.done();
                        };
                        __c__2 != null && __c__2.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__2.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3416"
                                (@:checkr _tw ?? throw "null pointer dereference")._mu.lock();
                                {
                                    final __f__ = (@:checkr _tw ?? throw "null pointer dereference")._mu.unlock;
                                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3418"
                                {
                                    var _err = (_ctx.err() : go.Error);
                                    {
                                        final __value__ = _err;
                                        if (({
                                            final __t__ = __value__;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        }) == (({
                                            final __t__ = go._internal.context.Context_deadlineexceeded.deadlineExceeded;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        }))) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3420"
                                            _w.writeHeader((503 : go.GoInt));
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3421"
                                            go._internal.io.Io_writestring.writeString(_w, _h._errorBody()?.__copy__());
                                            (@:checkr _tw ?? throw "null pointer dereference")._err = go._internal.net.http.Http_errhandlertimeout.errHandlerTimeout;
                                        } else {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3424"
                                            _w.writeHeader((503 : go.GoInt));
                                            (@:checkr _tw ?? throw "null pointer dereference")._err = _err;
                                        };
                                    };
                                };
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
__c__2.__reset__();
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
    static public function _errorBody( _h:go.Ref<go._internal.net.http.Http_t_timeouthandler.T_timeoutHandler>):go.GoString {
        @:recv var _h:go.Ref<go._internal.net.http.Http_t_timeouthandler.T_timeoutHandler> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3370"
        if ((@:checkr _h ?? throw "null pointer dereference")._body != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3371"
            return (@:checkr _h ?? throw "null pointer dereference")._body?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3373"
        return ("<html><head><title>Timeout</title></head><body><h1>Timeout</h1></body></html>" : go.GoString);
    }
}

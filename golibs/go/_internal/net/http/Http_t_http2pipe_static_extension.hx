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
@:keep @:allow(go._internal.net.http.Http.T_http2pipe_asInterface) class T_http2pipe_static_extension {
    @:keep
    @:tdfield
    static public function done( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>):go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3854"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3856"
            if ((@:checkr _p ?? throw "null pointer dereference")._donec == null) {
                (@:checkr _p ?? throw "null pointer dereference")._donec = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3858"
                if ((((@:checkr _p ?? throw "null pointer dereference")._err != null) || ((@:checkr _p ?? throw "null pointer dereference")._breakErr != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3860"
                    _p._closeDoneLocked();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3863"
            {
                final __ret__:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> = (@:checkr _p ?? throw "null pointer dereference")._donec;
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
                return (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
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
                return (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function err( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>):go.Error {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3843"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3845"
            if ((@:checkr _p ?? throw "null pointer dereference")._breakErr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3846"
                {
                    final __ret__:go.Error = (@:checkr _p ?? throw "null pointer dereference")._breakErr;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3848"
            {
                final __ret__:go.Error = (@:checkr _p ?? throw "null pointer dereference")._err;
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
    static public function _closeDoneLocked( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3829"
        if ((@:checkr _p ?? throw "null pointer dereference")._donec == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3830"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3834"
        {
            var __select__ = true;
            var __c__0 = null;
            while (__select__) {
                if ({
                    if (__c__0 == null) {
                        __c__0 = (@:checkr _p ?? throw "null pointer dereference")._donec;
                    };
                    __c__0 != null && __c__0.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__0.__get__();
                        {};
                    };
                } else {
                    __select__ = false;
                    {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3837"
                        if ((@:checkr _p ?? throw "null pointer dereference")._donec != null) (@:checkr _p ?? throw "null pointer dereference")._donec.__close__();
                    };
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
        };
    }
    @:keep
    @:tdfield
    static public function _closeWithError( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _dst:go.Ref<go.Error>, _err:go.Error, _fn:() -> Void):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3803"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3804"
                throw new go.AnyInterface(("err must be non-nil" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3806"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3808"
            if ((@:checkr _p ?? throw "null pointer dereference")._c.l == null) {
                (@:checkr _p ?? throw "null pointer dereference")._c.l = go.Go.asInterface((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }));
            };
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._c.signal;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3812"
            if ((_dst : go.Error) != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3814"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            (@:checkr _p ?? throw "null pointer dereference")._readFn = _fn;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3817"
            if (({
                final __t__ = _dst;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }))).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._breakErr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>);
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }))).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3818"
                if ((@:checkr _p ?? throw "null pointer dereference")._b != null) {
                    (@:checkr _p ?? throw "null pointer dereference")._unread = ((@:checkr _p ?? throw "null pointer dereference")._unread + ((@:checkr _p ?? throw "null pointer dereference")._b.len()) : go.GoInt);
                };
                (@:checkr _p ?? throw "null pointer dereference")._b = (null : go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer);
            };
            {
                var __tmp__ = _err;
                var x = (_dst : go.Error);
                x.error = __tmp__.error;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3824"
            _p._closeDoneLocked();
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
    static public function _closeWithErrorAndCode( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _err:go.Error, _fn:() -> Void):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3800"
        _p._closeWithError((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._err, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>), _err, _fn);
    }
    @:keep
    @:tdfield
    static public function breakWithError( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _err:go.Error):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3796"
        _p._closeWithError((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._breakErr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>), _err, null);
    }
    @:keep
    @:tdfield
    static public function closeWithError( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _err:go.Error):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3791"
        _p._closeWithError((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._err, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>), _err, null);
    }
    @:keep
    @:tdfield
    static public function write( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3774"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3776"
            if ((@:checkr _p ?? throw "null pointer dereference")._c.l == null) {
                (@:checkr _p ?? throw "null pointer dereference")._c.l = go.Go.asInterface((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }));
            };
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._c.signal;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3780"
            if ((((@:checkr _p ?? throw "null pointer dereference")._err != null) || ((@:checkr _p ?? throw "null pointer dereference")._breakErr != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3781"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http__http2errclosedpipewrite._http2errClosedPipeWrite };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _n = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3783"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = (@:checkr _p ?? throw "null pointer dereference")._b.write(_d);
                _n = __ret__._0;
                _err = __ret__._1;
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
                return { _0 : _n, _1 : _err };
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
                return { _0 : _n, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function read( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3745"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3747"
            if ((@:checkr _p ?? throw "null pointer dereference")._c.l == null) {
                (@:checkr _p ?? throw "null pointer dereference")._c.l = go.Go.asInterface((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3750"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3751"
                if ((@:checkr _p ?? throw "null pointer dereference")._breakErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3752"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _p ?? throw "null pointer dereference")._breakErr };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _n = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3754"
                if ((((@:checkr _p ?? throw "null pointer dereference")._b != null) && ((@:checkr _p ?? throw "null pointer dereference")._b.len() > (0 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3755"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = (@:checkr _p ?? throw "null pointer dereference")._b.read(_d);
                        _n = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3757"
                if ((@:checkr _p ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3758"
                    if ((@:checkr _p ?? throw "null pointer dereference")._readFn != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3759"
                        (@:checkr _p ?? throw "null pointer dereference")._readFn();
                        (@:checkr _p ?? throw "null pointer dereference")._readFn = null;
                    };
                    (@:checkr _p ?? throw "null pointer dereference")._b = (null : go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3763"
                    {
                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _p ?? throw "null pointer dereference")._err };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _n = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3765"
                (@:checkr _p ?? throw "null pointer dereference")._c.wait_();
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
                return { _0 : _n, _1 : _err };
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
                return { _0 : _n, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function len( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>):go.GoInt {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3734"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3736"
            if ((@:checkr _p ?? throw "null pointer dereference")._b == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3737"
                {
                    final __ret__:go.GoInt = (@:checkr _p ?? throw "null pointer dereference")._unread;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3739"
            {
                final __ret__:go.GoInt = (@:checkr _p ?? throw "null pointer dereference")._b.len();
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
                return (0 : go.GoInt);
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
                return (0 : go.GoInt);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _setBuffer( _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe>, _b:go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2pipe.T_http2pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3725"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3727"
            if ((((@:checkr _p ?? throw "null pointer dereference")._err != null) || ((@:checkr _p ?? throw "null pointer dereference")._breakErr != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3728"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            (@:checkr _p ?? throw "null pointer dereference")._b = _b;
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
}

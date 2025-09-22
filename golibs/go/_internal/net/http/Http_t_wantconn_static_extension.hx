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
@:keep @:allow(go._internal.net.http.Http.T_wantConn_asInterface) class T_wantConn_static_extension {
    @:keep
    @:tdfield
    static public function _cancel( _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>, _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _err:go.Error):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1253"
        (@:checkr _w ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1254"
        if ((({
            final value = (@:checkr _w ?? throw "null pointer dereference")._pc;
            (value == null || (value : Dynamic).__nil__);
        }) && ((@:checkr _w ?? throw "null pointer dereference")._err == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1255"
            if ((@:checkr _w ?? throw "null pointer dereference")._ready != null) (@:checkr _w ?? throw "null pointer dereference")._ready.__close__();
        };
        var _pc = (@:checkr _w ?? throw "null pointer dereference")._pc;
        (@:checkr _w ?? throw "null pointer dereference")._pc = null;
        (@:checkr _w ?? throw "null pointer dereference")._err = _err;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1260"
        (@:checkr _w ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1262"
        if (({
            final value = _pc;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1263"
            _t._putOrCloseIdleConn(_pc);
        };
    }
    @:keep
    @:tdfield
    static public function _tryDeliver( _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>, _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _err:go.Error):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn> = _w;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1234"
            (@:checkr _w ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _w ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1237"
            if ((({
                final value = (@:checkr _w ?? throw "null pointer dereference")._pc;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) || ((@:checkr _w ?? throw "null pointer dereference")._err != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1238"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return false;
                };
            };
            (@:checkr _w ?? throw "null pointer dereference")._pc = _pc;
            (@:checkr _w ?? throw "null pointer dereference")._err = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1243"
            if ((({
                final value = (@:checkr _w ?? throw "null pointer dereference")._pc;
                (value == null || (value : Dynamic).__nil__);
            }) && ((@:checkr _w ?? throw "null pointer dereference")._err == null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1244"
                throw new go.AnyInterface(("net/http: internal error: misuse of tryDeliver" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1246"
            if ((@:checkr _w ?? throw "null pointer dereference")._ready != null) (@:checkr _w ?? throw "null pointer dereference")._ready.__close__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1247"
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
    static public function _waiting( _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1224"
        {
            {
                var __select__ = true;
                var __c__0 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _w ?? throw "null pointer dereference")._ready;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1226"
                                return false;
                            };
                        };
                    } else {
                        __select__ = false;
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1228"
                            return true;
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
            };
            return false;
        };
    }
}

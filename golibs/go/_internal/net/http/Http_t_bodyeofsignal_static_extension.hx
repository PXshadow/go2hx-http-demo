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
@:keep @:allow(go._internal.net.http.Http.T_bodyEOFSignal_asInterface) class T_bodyEOFSignal_static_extension {
    @:keep
    @:tdfield
    static public function _condfn( _es:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal>, _err:go.Error):go.Error {
        @:recv var _es:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal> = _es;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2838"
        if ((@:checkr _es ?? throw "null pointer dereference")._fn == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2839"
            return _err;
        };
        _err = (@:checkr _es ?? throw "null pointer dereference")._fn(_err);
        (@:checkr _es ?? throw "null pointer dereference")._fn = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2843"
        return _err;
    }
    @:keep
    @:tdfield
    static public function close( _es:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal>):go.Error {
        @:recv var _es:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal> = _es;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2823"
            (@:checkr _es ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _es ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2825"
            if ((@:checkr _es ?? throw "null pointer dereference")._closed) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2826"
                {
                    final __ret__:go.Error = (null : go.Error);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            (@:checkr _es ?? throw "null pointer dereference")._closed = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2829"
            if ((((@:checkr _es ?? throw "null pointer dereference")._earlyCloseFn != null) && (({
                final __t__ = (@:checkr _es ?? throw "null pointer dereference")._rerr;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != ({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2830"
                {
                    final __ret__:go.Error = (@:checkr _es ?? throw "null pointer dereference")._earlyCloseFn();
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _err = ((@:checkr _es ?? throw "null pointer dereference")._body.close() : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2833"
            {
                final __ret__:go.Error = _es._condfn(_err);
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
    static public function read( _es:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _es:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal> = _es;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2800"
            (@:checkr _es ?? throw "null pointer dereference")._mu.lock();
            var __tv0 = ((@:checkr _es ?? throw "null pointer dereference")._closed : Bool), __tv1 = ((@:checkr _es ?? throw "null pointer dereference")._rerr : go.Error);
var _rerr = __tv1, _closed = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2802"
            (@:checkr _es ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2803"
            if (_closed) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2804"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http__errreadonclosedresbody._errReadOnClosedResBody };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2806"
            if (_rerr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2807"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _rerr };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            {
                var __tmp__ = (@:checkr _es ?? throw "null pointer dereference")._body.read(_p);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2811"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2812"
                (@:checkr _es ?? throw "null pointer dereference")._mu.lock();
                {
                    final __f__ = (@:checkr _es ?? throw "null pointer dereference")._mu.unlock;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2814"
                if ((@:checkr _es ?? throw "null pointer dereference")._rerr == null) {
                    (@:checkr _es ?? throw "null pointer dereference")._rerr = _err;
                };
                _err = _es._condfn(_err);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2819"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return { _0 : _n, _1 : _err };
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
}

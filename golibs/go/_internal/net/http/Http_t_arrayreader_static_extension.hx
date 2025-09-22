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
@:keep @:allow(go._internal.net.http.Http.T_arrayReader_asInterface) class T_arrayReader_static_extension {
    @:keep
    @:tdfield
    static public function close( _r:go.Ref<go._internal.net.http.Http_t_arrayreader.T_arrayReader>):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_t_arrayreader.T_arrayReader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L356"
        if ((@:checkr _r ?? throw "null pointer dereference")._err == null) {
            (@:checkr _r ?? throw "null pointer dereference")._err = go._internal.net.http.Http__errclosed._errClosed;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L359"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.net.http.Http_t_arrayreader.T_arrayReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_t_arrayreader.T_arrayReader> = _r;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L312"
            if ((@:checkr _r ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L313"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _r ?? throw "null pointer dereference")._err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L315"
            if (!(@:checkr _r ?? throw "null pointer dereference")._read) {
                (@:checkr _r ?? throw "null pointer dereference")._read = true;
                var _bCh = (new go.Chan<go.Slice<go.GoUInt8>>((1 : go.GoInt).toBasic(), () -> (null : go.Slice<go.GoUInt8>)) : go.Chan<go.Slice<go.GoUInt8>>), _errCh = (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>);
                var _success = (go._internal.syscall.js.Js_funcof.funcOf(function(_this:go._internal.syscall.js.Js_value.Value, _args:go.Slice<go._internal.syscall.js.Js_value.Value>):go.AnyInterface {
                    var _uint8arrayWrapper = (go._internal.net.http.Http__uint8array._uint8Array.new_(new go.AnyInterface(go.Go.asInterface(_args[(0 : go.GoInt)], _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue)))?.__copy__() : go._internal.syscall.js.Js_value.Value);
                    var _value = (new go.Slice<go.GoUInt8>((_uint8arrayWrapper.get(("byteLength" : go.GoString)).int_() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L325"
                    go._internal.syscall.js.Js_copybytestogo.copyBytesToGo(_value, _uint8arrayWrapper?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L326"
                    _bCh.__send__(_value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L327"
                    return (null : go.AnyInterface);
                })?.__copy__() : go._internal.syscall.js.Js_func.Func);
                {
                    final __f__ = _success.release;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                var _failure = (go._internal.syscall.js.Js_funcof.funcOf(function(_this:go._internal.syscall.js.Js_value.Value, _args:go.Slice<go._internal.syscall.js.Js_value.Value>):go.AnyInterface {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L335"
                    _errCh.__send__(go._internal.errors.Errors_new_.new_((_args[(0 : go.GoInt)].get(("message" : go.GoString)).string() : go.GoString)?.__copy__()));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L336"
                    return (null : go.AnyInterface);
                })?.__copy__() : go._internal.syscall.js.Js_func.Func);
                {
                    final __f__ = _failure.release;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L339"
                (@:checkr _r ?? throw "null pointer dereference")._arrayPromise.call(("then" : go.GoString), new go.AnyInterface(go.Go.asInterface(_success, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc)), new go.AnyInterface(go.Go.asInterface(_failure, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc)));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L340"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _bCh;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _b = __c__0.__get__();
                                {
                                    (@:checkr _r ?? throw "null pointer dereference")._pending = _b;
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = _errCh;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _err = __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L344"
                                    {
                                        final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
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
                            };
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L347"
            if (((@:checkr _r ?? throw "null pointer dereference")._pending.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L348"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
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
            _n = _p.__copyTo__((@:checkr _r ?? throw "null pointer dereference")._pending);
            (@:checkr _r ?? throw "null pointer dereference")._pending = ((@:checkr _r ?? throw "null pointer dereference")._pending.__slice__(_n) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L352"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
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

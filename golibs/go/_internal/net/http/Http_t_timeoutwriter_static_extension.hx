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
@:keep @:allow(go._internal.net.http.Http.T_timeoutWriter_asInterface) class T_timeoutWriter_static_extension {
    @:keep
    @:tdfield
    static public function writeHeader( _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter>, _code:go.GoInt):Void {
        @:recv var _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter> = _tw;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3484"
            (@:checkr _tw ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _tw ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3486"
            _tw._writeHeaderLocked(_code);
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
    static public function _writeHeaderLocked( _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter>, _code:go.GoInt):Void {
        @:recv var _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter> = _tw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3467"
        go._internal.net.http.Http__checkwriteheadercode._checkWriteHeaderCode(_code);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3469"
        if ((@:checkr _tw ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3471"
            return;
        } else if ((@:checkr _tw ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3473"
            if (({
                final value = (@:checkr _tw ?? throw "null pointer dereference")._req;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                var _caller = (go._internal.net.http.Http__relevantcaller._relevantCaller()?.__copy__() : go._internal.runtime.Runtime_frame.Frame);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3475"
                go._internal.net.http.Http__logf._logf((@:checkr _tw ?? throw "null pointer dereference")._req, ("http: superfluous response.WriteHeader call from %s (%s:%d)" : go.GoString), new go.AnyInterface(_caller.function_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.path.Path_base.base(_caller.file?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_caller.line, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            };
        } else {
            (@:checkr _tw ?? throw "null pointer dereference")._wroteHeader = true;
            (@:checkr _tw ?? throw "null pointer dereference")._code = _code;
        };
    }
    @:keep
    @:tdfield
    static public function write( _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter> = _tw;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3455"
            (@:checkr _tw ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _tw ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3457"
            if ((@:checkr _tw ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3458"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _tw ?? throw "null pointer dereference")._err };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3460"
            if (!(@:checkr _tw ?? throw "null pointer dereference")._wroteHeader) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3461"
                _tw._writeHeaderLocked((200 : go.GoInt));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3463"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = (@:checkr _tw ?? throw "null pointer dereference")._wbuf.write(_p);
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
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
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
                return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function header( _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter>):go._internal.net.http.Http_header.Header {
        @:recv var _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter> = _tw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3452"
        return (@:checkr _tw ?? throw "null pointer dereference")._h;
    }
    @:keep
    @:tdfield
    static public function push( _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter>, _target:go.GoString, _opts:go.Ref<go._internal.net.http.Http_pushoptions.PushOptions>):go.Error {
        @:recv var _tw:go.Ref<go._internal.net.http.Http_t_timeoutwriter.T_timeoutWriter> = _tw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3446"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _tw ?? throw "null pointer dereference")._w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_pusherdotpusher.__type__godot_internaldotnetdothttpdotHttp_pusherdotPusher) : go._internal.net.http.Http_pusher.Pusher), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.http.Http_pusher.Pusher), _1 : false };
            }, _pusher = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3447"
                return _pusher.push(_target?.__copy__(), _opts);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3449"
        return go.Go.asInterface(go._internal.net.http.Http_errnotsupported.errNotSupported, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_protocolerrordotprotocolerror.__type__godot_internaldotnetdothttpdotHttp_protocolerrordotProtocolError }));
    }
}

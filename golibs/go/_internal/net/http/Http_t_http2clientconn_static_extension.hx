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
@:keep @:allow(go._internal.net.http.Http.T_http2ClientConn_asInterface) class T_http2ClientConn_static_extension {
    @:keep
    @:tdfield
    static public function _vlogf( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10100"
        (@:checkr _cc ?? throw "null pointer dereference")._t._vlogf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
    }
    @:keep
    @:tdfield
    static public function _logf( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10096"
        (@:checkr _cc ?? throw "null pointer dereference")._t._logf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
    }
    @:keep
    @:tdfield
    static public function _writeStreamReset( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _streamID:go.GoUInt32, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _err:go.Error):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10084"
        (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10085"
        (@:checkr _cc ?? throw "null pointer dereference")._fr.writeRSTStream(_streamID, _code);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10086"
        (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10087"
        (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
    }
    @:keep
    @:tdfield
    static public function ping( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _c = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
        var _p:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10008"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10009"
            {
                var __tmp__ = go._internal.math.rand.Rand_read.read((_p.__slice__(0) : go.Slice<go.GoUInt8>)), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10010"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10012"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10014"
            {
                var __tmp__ = ((@:checkr _cc ?? throw "null pointer dereference")._pings != null && (@:checkr _cc ?? throw "null pointer dereference")._pings.__exists__(_p?.__copy__()) ? { _0 : (@:checkr _cc ?? throw "null pointer dereference")._pings[_p?.__copy__()], _1 : true } : { _0 : (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _1 : false }), __13:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> = __tmp__._0, _found:Bool = __tmp__._1;
                if (!_found) {
                    (@:checkr _cc ?? throw "null pointer dereference")._pings[_p] = _c;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10016"
                    (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10017"
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10019"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
        };
        var _errc = (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10022"
        go.Go.routine(() -> ({
            var a = function():Void {
                var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
                try {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10023"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
                    {
                        final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                        __deferstack__.unshift({ ran : false, f : () -> __f__() });
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10025"
                    {
                        var _err = ((@:checkr _cc ?? throw "null pointer dereference")._fr.writePing(false, _p?.__copy__()) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10026"
                            _errc.__send__(_err);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10027"
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10029"
                    {
                        var _err = ((@:checkr _cc ?? throw "null pointer dereference")._bw.flush() : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10030"
                            _errc.__send__(_err);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10031"
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return;
                            };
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10034"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = _c;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10036"
                                return (null : go.Error);
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = _errc;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _err = __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10038"
                                return _err;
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
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10040"
                                return _ctx.err();
                            };
                        };
                    } else if ({
                        if (__c__3 == null) {
                            __c__3 = (@:checkr _cc ?? throw "null pointer dereference")._readerDone;
                        };
                        __c__3 != null && __c__3.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__3.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10043"
                                return (@:checkr _cc ?? throw "null pointer dereference")._readerErr;
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
__c__2.__reset__();
__c__3.__reset__();
            };
            return (null : go.Error);
        };
    }
    @:keep
    @:tdfield
    static public function _countReadFrameError( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _err:go.Error):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _f = ((@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").countError : go.GoString -> Void);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9305"
        if (((_f == null) || (_err == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9306"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9308"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _1 : true };
            } catch(__exception__) {
                { _0 : ((0 : go.GoUInt32) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _1 : false };
            }, _ce = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var _errCode = (_ce : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9310"
                _f(go._internal.fmt.Fmt_sprintf.sprintf(("read_frame_conn_error_%s" : go.GoString), new go.AnyInterface(_errCode._stringToken(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9311"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9313"
        if (go._internal.errors.Errors_is_.is_(_err, go._internal.io.Io_eof.eOF)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9314"
            _f(("read_frame_eof" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9315"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9317"
        if (go._internal.errors.Errors_is_.is_(_err, go._internal.io.Io_errunexpectedeof.errUnexpectedEOF)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9318"
            _f(("read_frame_unexpected_eof" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9319"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9321"
        if (go._internal.errors.Errors_is_.is_(_err, go._internal.net.http.Http__http2errframetoolarge._http2ErrFrameTooLarge)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9322"
            _f(("read_frame_too_large" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9323"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9325"
        _f(("read_frame_other" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function _readLoop( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _rl = (go.Go.setRef(({ _cc : _cc } : go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnreadloopdott_http2clientconnreadloop.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnreadloopdotT_http2clientConnReadLoop })) : go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>);
            {
                final __f__ = _rl._cleanup;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _cc ?? throw "null pointer dereference")._readerErr = _rl._run();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9234"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = (@:checkr _cc ?? throw "null pointer dereference")._readerErr;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _1 : true };
                } catch(__exception__) {
                    { _0 : ((0 : go.GoUInt32) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _1 : false };
                }, _ce = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9235"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9236"
                    (@:checkr _cc ?? throw "null pointer dereference")._fr.writeGoAway((0u32 : go.GoUInt32), (_ce : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), (null : go.Slice<go.GoUInt8>));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9237"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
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
    static public function _forgetStreamID( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _id:go.GoUInt32):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9196"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _slen = ((@:checkr _cc ?? throw "null pointer dereference")._streams.length : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9198"
            if ((@:checkr _cc ?? throw "null pointer dereference")._streams != null) (@:checkr _cc ?? throw "null pointer dereference")._streams.__remove__(_id);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9199"
            if (((@:checkr _cc ?? throw "null pointer dereference")._streams.length) != ((_slen - (1 : go.GoInt) : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9200"
                throw new go.AnyInterface(("forgetting unknown stream id" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            (@:checkr _cc ?? throw "null pointer dereference")._lastActive = go._internal.time.Time_now.now()?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9203"
            if ((((@:checkr _cc ?? throw "null pointer dereference")._streams.length == (0 : go.GoInt)) && ({
                final value = (@:checkr _cc ?? throw "null pointer dereference")._idleTimer;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9204"
                (@:checkr _cc ?? throw "null pointer dereference")._idleTimer.reset((@:checkr _cc ?? throw "null pointer dereference")._idleTimeout);
                (@:checkr _cc ?? throw "null pointer dereference")._lastIdle = go._internal.time.Time_now.now()?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9209"
            (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
            var _closeOnIdle = ((((@:checkr _cc ?? throw "null pointer dereference")._singleUse || (@:checkr _cc ?? throw "null pointer dereference")._doNotReuse : Bool) || (@:checkr _cc ?? throw "null pointer dereference")._t._disableKeepAlives() : Bool) || ({
                final value = (@:checkr _cc ?? throw "null pointer dereference")._goAway;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9212"
            if (((_closeOnIdle && (@:checkr _cc ?? throw "null pointer dereference")._streamsReserved == ((0 : go.GoInt)) : Bool) && ((@:checkr _cc ?? throw "null pointer dereference")._streams.length == (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9213"
                if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9214"
                    _cc._vlogf(("http2: Transport closing idle conn %p (forSingleUse=%v, maxStream=%v)" : go.GoString), new go.AnyInterface(go.Go.asInterface(_cc, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }))), new go.AnyInterface((@:checkr _cc ?? throw "null pointer dereference")._singleUse, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(bool_kind))), new go.AnyInterface(((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID - (2u32 : go.GoUInt32) : go.GoUInt32), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
                };
                (@:checkr _cc ?? throw "null pointer dereference")._closed = true;
                {
                    final __f__ = _cc._closeConn;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9220"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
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
    static public function _addStreamLocked( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9184"
        (@:checkr _cs ?? throw "null pointer dereference")._flow._add(((@:checkr _cc ?? throw "null pointer dereference")._initialWindowSize : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9185"
        (@:checkr _cs ?? throw "null pointer dereference")._flow._setConnFlow((go.Go.setRef((@:checkr _cc ?? throw "null pointer dereference")._flow, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow })) : go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9186"
        (@:checkr _cs ?? throw "null pointer dereference")._inflow._init((4194304 : go.GoInt32));
        (@:checkr _cs ?? throw "null pointer dereference").iD = (@:checkr _cc ?? throw "null pointer dereference")._nextStreamID;
        (@:checkr _cc ?? throw "null pointer dereference")._nextStreamID = ((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID + ((2u32 : go.GoUInt32)) : go.GoUInt32);
        (@:checkr _cc ?? throw "null pointer dereference")._streams[(@:checkr _cs ?? throw "null pointer dereference").iD] = _cs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9190"
        if ((@:checkr _cs ?? throw "null pointer dereference").iD == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9191"
            throw new go.AnyInterface(("assigned stream ID 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
    @:keep
    @:tdfield
    static public function _writeHeader( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _name:go.GoString, _value:go.GoString):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9170"
        if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9171"
            go._internal.log.Log_printf.printf(("http2: Transport encoding header %q = %q" : go.GoString), new go.AnyInterface(_name, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9173"
        (@:checkr _cc ?? throw "null pointer dereference")._henc.writeField(({ name : _name?.__copy__(), value : _value?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField));
    }
    @:keep
    @:tdfield
    static public function _encodeTrailers( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _trailer:go._internal.net.http.Http_header.Header):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9140"
        (@:checkr _cc ?? throw "null pointer dereference")._hbuf.reset();
        var _hlSize = ((0i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9143"
        if (_trailer != null) for (_k => _vv in _trailer) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9144"
            if (_vv != null) for (__12 => _v in _vv) {
                var _hf = ({ name : _k?.__copy__(), value : _v?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField);
                _hlSize = (_hlSize + ((_hf.size() : go.GoUInt64)) : go.GoUInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9149"
        if ((_hlSize > (@:checkr _cc ?? throw "null pointer dereference")._peerMaxHeaderListSize : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9150"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.net.http.Http__http2errrequestheaderlistsize._http2errRequestHeaderListSize };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9153"
        if (_trailer != null) for (_k => _vv in _trailer) {
            var __tmp__ = go._internal.net.http.Http__http2lowerheader._http2lowerHeader(_k?.__copy__()), _lowKey:go.GoString = __tmp__._0, _ascii:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9155"
            if (!_ascii) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9158"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9162"
            if (_vv != null) for (__12 => _v in _vv) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9163"
                _cc._writeHeader(_lowKey?.__copy__(), _v?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9166"
        return { _0 : (@:checkr _cc ?? throw "null pointer dereference")._hbuf.bytes(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _encodeHeaders( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _addGzipHeader:Bool, _trailers:go.GoString, _contentLength:go.GoInt64):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8945"
        (@:checkr _cc ?? throw "null pointer dereference")._hbuf.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8946"
        if (({
            final value = (@:checkr _req ?? throw "null pointer dereference").uRL;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8947"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.net.http.Http__http2errnilrequesturl._http2errNilRequestURL };
        };
        var _host = ((@:checkr _req ?? throw "null pointer dereference").host?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8951"
        if (_host == ((go.Go.str() : go.GoString))) {
            _host = (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host?.__copy__();
        };
        var __tmp__ = _internal.golangdotorg.x.net.http.httpguts.Httpguts_punycodehostport.punycodeHostPort(_host?.__copy__()), _host:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8955"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8956"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8958"
        if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validhostheader.validHostHeader(_host?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8959"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("http2: invalid Host header" : go.GoString)) };
        };
        var _path:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8963"
        if ((@:checkr _req ?? throw "null pointer dereference").method != (("CONNECT" : go.GoString))) {
            _path = (@:checkr _req ?? throw "null pointer dereference").uRL.requestURI()?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8965"
            if (!go._internal.net.http.Http__http2validpseudopath._http2validPseudoPath(_path?.__copy__())) {
                var _orig = (_path?.__copy__() : go.GoString);
                _path = go._internal.strings.Strings_trimprefix.trimPrefix(_path?.__copy__(), (((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme + ("://" : go.GoString)?.__copy__() : go.GoString) + _host?.__copy__() : go.GoString)?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8968"
                if (!go._internal.net.http.Http__http2validpseudopath._http2validPseudoPath(_path?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8969"
                    if ((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").opaque != ((go.Go.str() : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8970"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid request :path %q from URL.Opaque = %q" : go.GoString), new go.AnyInterface(_orig, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").opaque, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8972"
                        return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid request :path %q" : go.GoString), new go.AnyInterface(_orig, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8981"
        if ((@:checkr _req ?? throw "null pointer dereference").header != null) for (_k => _vv in (@:checkr _req ?? throw "null pointer dereference").header) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8982"
            if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldname.validHeaderFieldName(_k?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8983"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid HTTP header name %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8985"
            if (_vv != null) for (__12 => _v in _vv) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8986"
                if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldvalue.validHeaderFieldValue(_v?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8988"
                    return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid HTTP header value for header %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                };
            };
        };
        var _enumerateHeaders = (function(_f:(go.GoString, go.GoString) -> Void):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8999"
            _f((":authority" : go.GoString), _host?.__copy__());
            var _m = ((@:checkr _req ?? throw "null pointer dereference").method?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9001"
            if (_m == ((go.Go.str() : go.GoString))) {
                _m = ("GET" : go.GoString);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9004"
            _f((":method" : go.GoString), _m?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9005"
            if ((@:checkr _req ?? throw "null pointer dereference").method != (("CONNECT" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9006"
                _f((":path" : go.GoString), _path?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9007"
                _f((":scheme" : go.GoString), (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9009"
            if (_trailers != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9010"
                _f(("trailer" : go.GoString), _trailers?.__copy__());
            };
            var _didUA:Bool = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9014"
            if ((@:checkr _req ?? throw "null pointer dereference").header != null) for (_k => _vv in (@:checkr _req ?? throw "null pointer dereference").header) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9015"
                if ((go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("host" : go.GoString)) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("content-length" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9018"
                    continue;
                } else if (((((go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("connection" : go.GoString)) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("proxy-connection" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("transfer-encoding" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("upgrade" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("keep-alive" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9028"
                    continue;
                } else if (go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("user-agent" : go.GoString))) {
                    _didUA = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9035"
                    if (((_vv.length) < (1 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9036"
                        continue;
                    };
                    _vv = (_vv.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoString>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9039"
                    if (_vv[(0 : go.GoInt)] == ((go.Go.str() : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9040"
                        continue;
                    };
                } else if (go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("cookie" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9046"
                    if (_vv != null) for (__12 => _v in _vv) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9047"
                        while (true) {
                            var _p = (go._internal.strings.Strings_indexbyte.indexByte(_v?.__copy__(), (59 : go.GoUInt8)) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9049"
                            if ((_p < (0 : go.GoInt) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9050"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9052"
                            _f(("cookie" : go.GoString), (_v.__slice__(0, _p) : go.GoString)?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9053"
                            _p++;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9055"
                            while ((((_p + (1 : go.GoInt) : go.GoInt) <= (_v.length) : Bool) && (_v[(_p : go.GoInt)] == (32 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9056"
                                _p++;
                            };
                            _v = (_v.__slice__(_p) : go.GoString)?.__copy__();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9060"
                        if (((_v.length) > (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9061"
                            _f(("cookie" : go.GoString), _v?.__copy__());
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9064"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9067"
                if (_vv != null) for (__12 => _v in _vv) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9068"
                    _f(_k?.__copy__(), _v?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9071"
            if (go._internal.net.http.Http__http2shouldsendreqcontentlength._http2shouldSendReqContentLength((@:checkr _req ?? throw "null pointer dereference").method?.__copy__(), _contentLength)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9072"
                _f(("content-length" : go.GoString), go._internal.strconv.Strconv_formatint.formatInt(_contentLength, (10 : go.GoInt))?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9074"
            if (_addGzipHeader) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9075"
                _f(("accept-encoding" : go.GoString), ("gzip" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9077"
            if (!_didUA) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9078"
                _f(("user-agent" : go.GoString), ("Go-http-client/2.0" : go.GoString));
            };
        } : ((go.GoString, go.GoString) -> Void) -> Void);
        var _hlSize = ((0i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9087"
        _enumerateHeaders(function(_name:go.GoString, _value:go.GoString):Void {
            var _hf = ({ name : _name?.__copy__(), value : _value?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField);
            _hlSize = (_hlSize + ((_hf.size() : go.GoUInt64)) : go.GoUInt64);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9092"
        if ((_hlSize > (@:checkr _cc ?? throw "null pointer dereference")._peerMaxHeaderListSize : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9093"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.net.http.Http__http2errrequestheaderlistsize._http2errRequestHeaderListSize };
        };
        var _trace = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_req.context());
        var _traceHeaders = (go._internal.net.http.Http__http2tracehaswroteheaderfield._http2traceHasWroteHeaderField(_trace) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9100"
        _enumerateHeaders(function(_name:go.GoString, _value:go.GoString):Void {
            var __tmp__ = go._internal.net.http.Http__http2lowerheader._http2lowerHeader(_name?.__copy__()), _name:go.GoString = __tmp__._0, _ascii:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9102"
            if (!_ascii) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9105"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9107"
            _cc._writeHeader(_name?.__copy__(), _value?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9108"
            if (_traceHeaders) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9109"
                go._internal.net.http.Http__http2tracewroteheaderfield._http2traceWroteHeaderField(_trace, _name?.__copy__(), _value?.__copy__());
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9113"
        return { _0 : (@:checkr _cc ?? throw "null pointer dereference")._hbuf.bytes(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _writeHeaders( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _streamID:go.GoUInt32, _endStream:Bool, _maxFrameSize:go.GoInt, _hdrs:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _first = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8709"
        while ((((_hdrs.length) > (0 : go.GoInt) : Bool) && ((@:checkr _cc ?? throw "null pointer dereference")._werr == null) : Bool)) {
            var _chunk = _hdrs;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8711"
            if (((_chunk.length) > _maxFrameSize : Bool)) {
                _chunk = (_chunk.__slice__(0, _maxFrameSize) : go.Slice<go.GoUInt8>);
            };
            _hdrs = (_hdrs.__slice__((_chunk.length)) : go.Slice<go.GoUInt8>);
            var _endHeaders = ((_hdrs.length) == ((0 : go.GoInt)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8716"
            if (_first) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8717"
                (@:checkr _cc ?? throw "null pointer dereference")._fr.writeHeaders(({ streamID : _streamID, blockFragment : _chunk, endStream : _endStream, endHeaders : _endHeaders } : go._internal.net.http.Http_t_http2headersframeparam.T_http2HeadersFrameParam));
                _first = false;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8725"
                (@:checkr _cc ?? throw "null pointer dereference")._fr.writeContinuation(_streamID, _endHeaders, _chunk);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8728"
        (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8729"
        return (@:checkr _cc ?? throw "null pointer dereference")._werr;
    }
    @:keep
    @:tdfield
    static public function _awaitOpenSlotForStreamLocked( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):go.Error {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8686"
        while (true) {
            (@:checkr _cc ?? throw "null pointer dereference")._lastActive = go._internal.time.Time_now.now()?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8688"
            if (((@:checkr _cc ?? throw "null pointer dereference")._closed || !_cc._canTakeNewRequestLocked() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8689"
                return go._internal.net.http.Http__http2errclientconnunusable._http2errClientConnUnusable;
            };
            (@:checkr _cc ?? throw "null pointer dereference")._lastIdle = (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8692"
            if ((((@:checkr _cc ?? throw "null pointer dereference")._streams.length : go.GoInt64) < ((@:checkr _cc ?? throw "null pointer dereference")._maxConcurrentStreams : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8693"
                return (null : go.Error);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8695"
            (@:checkr _cc ?? throw "null pointer dereference")._pendingRequests++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8696"
            (@:checkr _cc ?? throw "null pointer dereference")._cond.wait_();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8697"
            (@:checkr _cc ?? throw "null pointer dereference")._pendingRequests--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8698"
            {
                var __select__ = true;
                var __c__0 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._abort;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8700"
                                return (@:checkr _cs ?? throw "null pointer dereference")._abortErr;
                            };
                        };
                    } else {
                        __select__ = false;
                        {};
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
            };
        };
    }
    @:keep
    @:tdfield
    static public function roundTrip( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _ctx = (_req.context() : go._internal.context.Context_context.Context);
        var _cs = (go.Go.setRef(({ _cc : _cc, _ctx : _ctx, _reqCancel : (@:checkr _req ?? throw "null pointer dereference").cancel, _isHead : (@:checkr _req ?? throw "null pointer dereference").method == (("HEAD" : go.GoString)), _reqBody : (@:checkr _req ?? throw "null pointer dereference").body, _reqBodyContentLength : go._internal.net.http.Http__http2actualcontentlength._http2actualContentLength(_req), _trace : go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_ctx), _peerClosed : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _abort : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _respHeaderRecv : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _donec : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>) } : go._internal.net.http.Http_t_http2clientstream.T_http2clientStream), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientstreamdott_http2clientstream.__type__godot_internaldotnetdothttpdotHttp_t_http2clientstreamdotT_http2clientStream })) : go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8316"
        {
            final __tmp__0 = _req;
            go.Go.routine(() -> _cs._doRequest(__tmp__0));
        };
        var _waitDone = (function():go.Error {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8319"
            {
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._donec;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8321"
                                    return (null : go.Error);
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = _ctx.done();
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8323"
                                    return _ctx.err();
                                };
                            };
                        } else if ({
                            if (__c__2 == null) {
                                __c__2 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8325"
                                    return go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled;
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
                return (null : go.Error);
            };
        } : () -> go.Error);
        var _handleResponseHeaders = (function():{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
            var _res = (@:checkr _cs ?? throw "null pointer dereference")._res;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8331"
            if (((@:checkr _res ?? throw "null pointer dereference").statusCode > (299 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8341"
                _cs._abortRequestBodyWrite();
            };
            (@:checkr _res ?? throw "null pointer dereference").request = _req;
            (@:checkr _res ?? throw "null pointer dereference").tLS = (@:checkr _cc ?? throw "null pointer dereference")._tlsState;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8345"
            if (((({
                final __t__ = (@:checkr _res ?? throw "null pointer dereference").body;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = go._internal.net.http.Http__http2nobody._http2noBody;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) && (go._internal.net.http.Http__http2actualcontentlength._http2actualContentLength(_req) == (0i64 : go.GoInt64)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8349"
                {
                    var _err = (_waitDone() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8350"
                        return { _0 : null, _1 : _err };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8353"
            return { _0 : _res, _1 : (null : go.Error) };
        } : () -> { var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; });
        var _cancelRequest = function(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _err:go.Error):go.Error {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8357"
            (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.lock();
            var _bodyClosed = (@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8359"
            (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8373"
            if (_bodyClosed != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8374"
                _bodyClosed.__get__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8376"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8379"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8380"
            {
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._respHeaderRecv;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8382"
                                    return _handleResponseHeaders();
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = (@:checkr _cs ?? throw "null pointer dereference")._abort;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8384"
                                    {
                                        {
                                            var __select__ = true;
                                            var __c__0 = null;
                                            while (__select__) {
                                                if ({
                                                    if (__c__0 == null) {
                                                        __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._respHeaderRecv;
                                                    };
                                                    __c__0 != null && __c__0.__isGet__(true);
                                                }) {
                                                    __select__ = false;
                                                    {
                                                        __c__0.__get__();
                                                        {
                                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8390"
                                                            return _handleResponseHeaders();
                                                        };
                                                    };
                                                } else {
                                                    __select__ = false;
                                                    {
                                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8392"
                                                        _waitDone();
                                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8393"
                                                        return { _0 : null, _1 : (@:checkr _cs ?? throw "null pointer dereference")._abortErr };
                                                    };
                                                };
                                                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                                                go._internal.internal.Async.tick();
                                            };
                                            __c__0.__reset__();
                                        };
                                        return { _0 : (null : go.Ref<go._internal.net.http.Http_response.Response>), _1 : (null : go.Error) };
                                    };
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
                                    var _err = (_ctx.err() : go.Error);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8397"
                                    _cs._abortStream(_err);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8398"
                                    return { _0 : null, _1 : _cancelRequest(_cs, _err) };
                                };
                            };
                        } else if ({
                            if (__c__3 == null) {
                                __c__3 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                            };
                            __c__3 != null && __c__3.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__3.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8400"
                                    _cs._abortStream(go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8401"
                                    return { _0 : null, _1 : _cancelRequest(_cs, go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled) };
                                };
                            };
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
__c__2.__reset__();
__c__3.__reset__();
                };
                return { _0 : (null : go.Ref<go._internal.net.http.Http_response.Response>), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _decrStreamReservationsLocked( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8296"
        if (((@:checkr _cc ?? throw "null pointer dereference")._streamsReserved > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8297"
            (@:checkr _cc ?? throw "null pointer dereference")._streamsReserved--;
        };
    }
    @:keep
    @:tdfield
    static public function _decrStreamReservations( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8290"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8292"
            _cc._decrStreamReservationsLocked();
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
    static public function _responseHeaderTimeout( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):go._internal.time.Time_duration.Duration {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8250"
        if (({
            final value = (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference")._t1;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8251"
            return (@:checkr (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference")._t1 ?? throw "null pointer dereference").responseHeaderTimeout;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8257"
        return (0i64 : go._internal.time.Time_duration.Duration);
    }
    @:keep
    @:tdfield
    static public function _closeForLostPing( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _err = (go._internal.errors.Errors_new_.new_(("http2: client connection lost" : go.GoString)) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8222"
        {
            var _f = ((@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").countError : go.GoString -> Void);
            if (_f != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8223"
                _f(("conn_close_lost_ping" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8225"
        _cc._closeForError(_err);
    }
    @:keep
    @:tdfield
    static public function close( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):go.Error {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _err = (go._internal.errors.Errors_new_.new_(("http2: client connection force closed via ClientConn.Close" : go.GoString)) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8215"
        _cc._closeForError(_err);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8216"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _closeForError( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _err:go.Error):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8200"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
        (@:checkr _cc ?? throw "null pointer dereference")._closed = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8202"
        if ((@:checkr _cc ?? throw "null pointer dereference")._streams != null) for (__12 => _cs in (@:checkr _cc ?? throw "null pointer dereference")._streams) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8203"
            _cs._abortStreamLocked(_err);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8205"
        (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8206"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8207"
        _cc._closeConn();
    }
    @:keep
    @:tdfield
    static public function _sendGoAway( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):go.Error {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8174"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _closing = ((@:checkr _cc ?? throw "null pointer dereference")._closing : Bool);
            (@:checkr _cc ?? throw "null pointer dereference")._closing = true;
            var _maxStreamID = ((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8178"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8179"
            if (_closing) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8181"
                return (null : go.Error);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8184"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8187"
            {
                var _err = ((@:checkr _cc ?? throw "null pointer dereference")._fr.writeGoAway(_maxStreamID, (0u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), (null : go.Slice<go.GoUInt8>)) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8188"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8190"
            {
                var _err = ((@:checkr _cc ?? throw "null pointer dereference")._bw.flush() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8191"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8194"
            {
                final __ret__:go.Error = (null : go.Error);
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
    static public function shutdown( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _ctx:go._internal.context.Context_context.Context):go.Error {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8137"
        {
            var _err = (_cc._sendGoAway() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8138"
                return _err;
            };
        };
        var _done = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
        var _cancelled = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8143"
        go.Go.routine(() -> ({
            var a = function():Void {
                var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
                try {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8144"
                    (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
                    {
                        final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                        __deferstack__.unshift({ ran : false, f : () -> __f__() });
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8146"
                    while (true) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8147"
                        if ((((@:checkr _cc ?? throw "null pointer dereference")._streams.length == (0 : go.GoInt)) || (@:checkr _cc ?? throw "null pointer dereference")._closed : Bool)) {
                            (@:checkr _cc ?? throw "null pointer dereference")._closed = true;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8149"
                            if (_done != null) _done.__close__();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8150"
                            break;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8152"
                        if (_cancelled) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8153"
                            break;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8155"
                        (@:checkr _cc ?? throw "null pointer dereference")._cond.wait_();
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
            };
            a();
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8158"
        go._internal.net.http.Http__http2shutdownenterwaitstatehook._http2shutdownEnterWaitStateHook();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8159"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = _done;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8161"
                                _cc._closeConn();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8162"
                                return (null : go.Error);
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = _ctx.done();
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8164"
                                (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
                                _cancelled = true;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8167"
                                (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8168"
                                (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8169"
                                return _ctx.err();
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
            };
            return (null : go.Error);
        };
    }
    @:keep
    @:tdfield
    static public function _isDoNotReuseAndIdle( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Bool {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8128"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8130"
            {
                final __ret__:Bool = ((@:checkr _cc ?? throw "null pointer dereference")._doNotReuse && ((@:checkr _cc ?? throw "null pointer dereference")._streams.length == (0 : go.GoInt)) : Bool);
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
    static public function _closeIfIdle( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8111"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8112"
        if (((((@:checkr _cc ?? throw "null pointer dereference")._streams.length) > (0 : go.GoInt) : Bool) || ((@:checkr _cc ?? throw "null pointer dereference")._streamsReserved > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8113"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8114"
            return;
        };
        (@:checkr _cc ?? throw "null pointer dereference")._closed = true;
        var _nextID = ((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8119"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8121"
        if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8122"
            _cc._vlogf(("http2: Transport closing idle conn %p (forSingleUse=%v, maxStream=%v)" : go.GoString), new go.AnyInterface(go.Go.asInterface(_cc, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }))), new go.AnyInterface((@:checkr _cc ?? throw "null pointer dereference")._singleUse, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(bool_kind))), new go.AnyInterface((_nextID - (2u32 : go.GoUInt32) : go.GoUInt32), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8124"
        _cc._closeConn();
    }
    @:keep
    @:tdfield
    static public function _forceCloseConn( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _cc ?? throw "null pointer dereference")._tconn;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })) : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : false };
        }, _tc = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8102"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8103"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8105"
        {
            var _nc = (go._internal.net.http.Http__http2tlsunderlyingconn._http2tlsUnderlyingConn(_tc) : go._internal.net.Net_conn.Conn);
            if (_nc != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8106"
                _nc.close();
            };
        };
    }
    @:keep
    @:tdfield
    static public function _closeConn( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _t = go._internal.time.Time_afterfunc.afterFunc((250000000i64 : go._internal.time.Time_duration.Duration), _cc._forceCloseConn);
            {
                final __f__ = _t.stop;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8095"
            (@:checkr _cc ?? throw "null pointer dereference")._tconn.close();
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
    static public function _onIdleTimeout( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8089"
        _cc._closeIfIdle();
    }
    @:keep
    @:tdfield
    static public function _tooIdleLocked( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Bool {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8079"
        return (((@:checkr _cc ?? throw "null pointer dereference")._idleTimeout != ((0i64 : go._internal.time.Time_duration.Duration)) && !(@:checkr _cc ?? throw "null pointer dereference")._lastIdle.isZero() : Bool) && (go._internal.time.Time_since.since((@:checkr _cc ?? throw "null pointer dereference")._lastIdle.round((0i64 : go._internal.time.Time_duration.Duration))?.__copy__()) > (@:checkr _cc ?? throw "null pointer dereference")._idleTimeout : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function _canTakeNewRequestLocked( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Bool {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _st = (_cc._idleStateLocked()?.__copy__() : go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8069"
        return _st._canTakeNewRequest;
    }
    @:keep
    @:tdfield
    static public function _idleStateLocked( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var _st = ({} : go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8046"
        if (((@:checkr _cc ?? throw "null pointer dereference")._singleUse && ((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID > (1u32 : go.GoUInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8047"
            return _st;
        };
        var _maxConcurrentOkay:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8050"
        if ((@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").strictMaxConcurrentStreams) {
            _maxConcurrentOkay = true;
        } else {
            _maxConcurrentOkay = ((((((@:checkr _cc ?? throw "null pointer dereference")._streams.length) + (@:checkr _cc ?? throw "null pointer dereference")._streamsReserved : go.GoInt) + (1 : go.GoInt) : go.GoInt) : go.GoInt64) <= ((@:checkr _cc ?? throw "null pointer dereference")._maxConcurrentStreams : go.GoInt64) : Bool);
        };
        _st._canTakeNewRequest = ((((((({
            final value = (@:checkr _cc ?? throw "null pointer dereference")._goAway;
            (value == null || (value : Dynamic).__nil__);
        }) && !(@:checkr _cc ?? throw "null pointer dereference")._closed : Bool) && !(@:checkr _cc ?? throw "null pointer dereference")._closing : Bool) && _maxConcurrentOkay : Bool) && !(@:checkr _cc ?? throw "null pointer dereference")._doNotReuse : Bool) && ((((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID : go.GoInt64) + ((2i64 : go.GoInt64) * ((@:checkr _cc ?? throw "null pointer dereference")._pendingRequests : go.GoInt64) : go.GoInt64) : go.GoInt64) < (2147483647i64 : go.GoInt64) : Bool) : Bool) && !_cc._tooIdleLocked() : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8064"
        return _st;
    }
    @:keep
    @:tdfield
    static public function _idleState( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8040"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8042"
            {
                final __ret__:go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState = _cc._idleStateLocked()?.__copy__();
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
                return ({} : go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState);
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
                return ({} : go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState);
            };
        };
    }
    @:keep
    @:tdfield
    static public function state( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):go._internal.net.http.Http_t_http2clientconnstate.T_http2ClientConnState {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8013"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            var _maxConcurrent = ((@:checkr _cc ?? throw "null pointer dereference")._maxConcurrentStreams : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8015"
            if (!(@:checkr _cc ?? throw "null pointer dereference")._seenSettings) {
                _maxConcurrent = (0u32 : go.GoUInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8018"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8020"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8022"
            {
                final __ret__:go._internal.net.http.Http_t_http2clientconnstate.T_http2ClientConnState = ({ closed : (@:checkr _cc ?? throw "null pointer dereference")._closed, closing : ((((@:checkr _cc ?? throw "null pointer dereference")._closing || (@:checkr _cc ?? throw "null pointer dereference")._singleUse : Bool) || (@:checkr _cc ?? throw "null pointer dereference")._doNotReuse : Bool) || ({
                    final value = (@:checkr _cc ?? throw "null pointer dereference")._goAway;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) : Bool), streamsActive : ((@:checkr _cc ?? throw "null pointer dereference")._streams.length), streamsReserved : (@:checkr _cc ?? throw "null pointer dereference")._streamsReserved, streamsPending : (@:checkr _cc ?? throw "null pointer dereference")._pendingRequests, lastIdle : (@:checkr _cc ?? throw "null pointer dereference")._lastIdle?.__copy__(), maxConcurrentStreams : _maxConcurrent } : go._internal.net.http.Http_t_http2clientconnstate.T_http2ClientConnState);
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
                return ({} : go._internal.net.http.Http_t_http2clientconnstate.T_http2ClientConnState);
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
                return ({} : go._internal.net.http.Http_t_http2clientconnstate.T_http2ClientConnState);
            };
        };
    }
    @:keep
    @:tdfield
    static public function reserveNewRequest( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Bool {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7969"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7971"
            {
                var _st = (_cc._idleStateLocked()?.__copy__() : go._internal.net.http.Http_t_http2clientconnidlestate.T_http2clientConnIdleState);
                if (!_st._canTakeNewRequest) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7972"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return false;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7974"
            (@:checkr _cc ?? throw "null pointer dereference")._streamsReserved++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7975"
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
    static public function canTakeNewRequest( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Bool {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7960"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7962"
            {
                final __ret__:Bool = _cc._canTakeNewRequestLocked();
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
    static public function _setGoAway( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, _f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7933"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _old = (@:checkr _cc ?? throw "null pointer dereference")._goAway;
            (@:checkr _cc ?? throw "null pointer dereference")._goAway = _f;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7940"
            if ((@:checkr _cc ?? throw "null pointer dereference")._goAwayDebug == ((go.Go.str() : go.GoString))) {
                (@:checkr _cc ?? throw "null pointer dereference")._goAwayDebug = (_f.debugData() : go.GoString)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7943"
            if ((({
                final value = _old;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _old ?? throw "null pointer dereference").errCode != (0u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode)) : Bool)) {
                (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._goAway ?? throw "null pointer dereference").errCode = (@:checkr _old ?? throw "null pointer dereference").errCode;
            };
            var _last = ((@:checkr _f ?? throw "null pointer dereference").lastStreamID : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7947"
            if ((@:checkr _cc ?? throw "null pointer dereference")._streams != null) for (_streamID => _cs in (@:checkr _cc ?? throw "null pointer dereference")._streams) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7948"
                if ((_streamID > _last : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7949"
                    _cs._abortStreamLocked(go._internal.net.http.Http__http2errclientconngotgoaway._http2errClientConnGotGoAway);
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
    static public function setDoNotReuse( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7927"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _cc ?? throw "null pointer dereference")._doNotReuse = true;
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
    static public function _healthCheck( _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = _cc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _pingTimeout = ((@:checkr _cc ?? throw "null pointer dereference")._t._pingTimeout() : go._internal.time.Time_duration.Duration);
            var __tmp__ = go._internal.context.Context_withtimeout.withTimeout(go._internal.context.Context_background.background(), _pingTimeout), _ctx:go._internal.context.Context_context.Context = __tmp__._0, _cancel:go._internal.context.Context_cancelfunc.CancelFunc = __tmp__._1;
            {
                final __f__ = _cancel;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7915"
            _cc._vlogf(("http2: Transport sending health check" : go.GoString));
            var _err = (_cc.ping(_ctx) : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7917"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7918"
                _cc._vlogf(("http2: Transport health check failure: %v" : go.GoString), ({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7919"
                _cc._closeForLostPing();
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7921"
                _cc._vlogf(("http2: Transport health check success" : go.GoString));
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
}

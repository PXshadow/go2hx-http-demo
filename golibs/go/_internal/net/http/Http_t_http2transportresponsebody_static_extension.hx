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
@:keep @:allow(go._internal.net.http.Http.T_http2transportResponseBody_asInterface) class T_http2transportResponseBody_static_extension {
    @:keep
    @:tdfield
    static public function close( _b:go._internal.net.http.Http_t_http2transportresponsebody.T_http2transportResponseBody):go.Error {
        @:recv var _b:go._internal.net.http.Http_t_http2transportresponsebody.T_http2transportResponseBody = _b?.__copy__();
        var _cs = _b._cs;
        var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9672"
        (@:checkr _cs ?? throw "null pointer dereference")._bufPipe.breakWithError(go._internal.net.http.Http__http2errclosedresponsebody._http2errClosedResponseBody);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9673"
        _cs._abortStream(go._internal.net.http.Http__http2errclosedresponsebody._http2errClosedResponseBody);
        var _unread = ((@:checkr _cs ?? throw "null pointer dereference")._bufPipe.len() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9676"
        if ((_unread > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9677"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _connAdd = ((@:checkr _cc ?? throw "null pointer dereference")._inflow._add(_unread) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9680"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9684"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9686"
            if ((_connAdd > (0 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9687"
                (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((0u32 : go.GoUInt32), (_connAdd : go.GoUInt32));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9689"
            (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9690"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9693"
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
                        {};
                    };
                } else if ({
                    if (__c__1 == null) {
                        __c__1 = (@:checkr _cs ?? throw "null pointer dereference")._ctx.done();
                    };
                    __c__1 != null && __c__1.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__1.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9699"
                            return (null : go.Error);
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
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9701"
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9703"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function read( _b:go._internal.net.http.Http_t_http2transportresponsebody.T_http2transportResponseBody, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go._internal.net.http.Http_t_http2transportresponsebody.T_http2transportResponseBody = _b?.__copy__();
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            var _cs = _b._cs;
            var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9618"
            if ((@:checkr _cs ?? throw "null pointer dereference")._readErr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9619"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _cs ?? throw "null pointer dereference")._readErr };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            {
                var __tmp__ = (@:checkr _b._cs ?? throw "null pointer dereference")._bufPipe.read(_p);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9622"
            if ((@:checkr _cs ?? throw "null pointer dereference")._bytesRemain != ((-1i64 : go.GoInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9623"
                if (((_n : go.GoInt64) > (@:checkr _cs ?? throw "null pointer dereference")._bytesRemain : Bool)) {
                    _n = ((@:checkr _cs ?? throw "null pointer dereference")._bytesRemain : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9625"
                    if (_err == null) {
                        _err = go._internal.errors.Errors_new_.new_(("net/http: server replied with more than declared Content-Length; truncated" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9627"
                        _cs._abortStream(_err);
                    };
                    (@:checkr _cs ?? throw "null pointer dereference")._readErr = _err;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9630"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : ((@:checkr _cs ?? throw "null pointer dereference")._bytesRemain : go.GoInt), _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                (@:checkr _cs ?? throw "null pointer dereference")._bytesRemain = ((@:checkr _cs ?? throw "null pointer dereference")._bytesRemain - ((_n : go.GoInt64)) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9633"
                if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = go._internal.io.Io_eof.eOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && ((@:checkr _cs ?? throw "null pointer dereference")._bytesRemain > (0i64 : go.GoInt64) : Bool) : Bool)) {
                    _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                    (@:checkr _cs ?? throw "null pointer dereference")._readErr = _err;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9636"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9639"
            if (_n == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9641"
                return { _0 : _n, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9644"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _connAdd = ((@:checkr _cc ?? throw "null pointer dereference")._inflow._add(_n) : go.GoInt32);
            var _streamAdd:go.GoInt32 = (0 : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9647"
            if (_err == null) {
                _streamAdd = (@:checkr _cs ?? throw "null pointer dereference")._inflow._add(_n);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9650"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9652"
            if (((_connAdd != (0 : go.GoInt32)) || (_streamAdd != (0 : go.GoInt32)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9653"
                (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
                {
                    final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9655"
                if (_connAdd != ((0 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9656"
                    (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((0u32 : go.GoUInt32), go._internal.net.http.Http__http2mustuint31._http2mustUint31(_connAdd));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9658"
                if (_streamAdd != ((0 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9659"
                    (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((@:checkr _cs ?? throw "null pointer dereference").iD, go._internal.net.http.Http__http2mustuint31._http2mustUint31(_streamAdd));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9661"
                (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9663"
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

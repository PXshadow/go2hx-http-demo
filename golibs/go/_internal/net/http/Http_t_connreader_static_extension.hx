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
@:keep @:allow(go._internal.net.http.Http.T_connReader_asInterface) class T_connReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L764"
        _cr._lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L765"
        if ((@:checkr _cr ?? throw "null pointer dereference")._inRead) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L766"
            _cr._unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L767"
            if ((@:checkr _cr ?? throw "null pointer dereference")._conn._hijacked()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L768"
                throw new go.AnyInterface(("invalid Body.Read call. After hijacked, the original Request must not be used" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L770"
            throw new go.AnyInterface(("invalid concurrent Body.Read call" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L772"
        if (_cr._hitReadLimit()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L773"
            _cr._unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L774"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L776"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L777"
            _cr._unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L778"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L780"
        if (((_p.length : go.GoInt64) > (@:checkr _cr ?? throw "null pointer dereference")._remain : Bool)) {
            _p = (_p.__slice__(0, (@:checkr _cr ?? throw "null pointer dereference")._remain) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L783"
        if ((@:checkr _cr ?? throw "null pointer dereference")._hasByte) {
            _p[(0 : go.GoInt)] = (@:checkr _cr ?? throw "null pointer dereference")._byteBuf[(0 : go.GoInt)];
            (@:checkr _cr ?? throw "null pointer dereference")._hasByte = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L786"
            _cr._unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L787"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (1 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _cr ?? throw "null pointer dereference")._inRead = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L790"
        _cr._unlock();
        {
            var __tmp__ = (@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L793"
        _cr._lock();
        (@:checkr _cr ?? throw "null pointer dereference")._inRead = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L795"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L796"
            _cr._handleReadError(_err);
        };
        (@:checkr _cr ?? throw "null pointer dereference")._remain = ((@:checkr _cr ?? throw "null pointer dereference")._remain - ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L799"
        _cr._unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L801"
        (@:checkr _cr ?? throw "null pointer dereference")._cond.broadcast();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L802"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _closeNotify( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        var _res = ((@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._curReq.load() : go.Ref<go._internal.net.http.Http_t_response.T_response>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L758"
        if ((({
            final value = _res;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && !(@:checkr _res ?? throw "null pointer dereference")._didCloseNotify.swap(true) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L759"
            (@:checkr _res ?? throw "null pointer dereference")._closeNotifyCh.__send__(true);
        };
    }
    @:keep
    @:tdfield
    static public function _handleReadError( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>, __12:go.Error):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L751"
        (@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._cancelCtx();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L752"
        _cr._closeNotify();
    }
    @:keep
    @:tdfield
    static public function _hitReadLimit( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Bool {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L738"
        return ((@:checkr _cr ?? throw "null pointer dereference")._remain <= (0i64 : go.GoInt64) : Bool);
    }
    @:keep
    @:tdfield
    static public function _setInfiniteReadLimit( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        (@:checkr _cr ?? throw "null pointer dereference")._remain = (9223372036854775807i64 : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _setReadLimit( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>, _remain:go.GoInt64):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        (@:checkr _cr ?? throw "null pointer dereference")._remain = _remain;
    }
    @:keep
    @:tdfield
    static public function _abortPendingRead( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L723"
            _cr._lock();
            {
                final __f__ = _cr._unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L725"
            if (!(@:checkr _cr ?? throw "null pointer dereference")._inRead) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L726"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            (@:checkr _cr ?? throw "null pointer dereference")._aborted = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L729"
            (@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.setReadDeadline(go._internal.net.http.Http__alongtimeago._aLongTimeAgo?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L730"
            while ((@:checkr _cr ?? throw "null pointer dereference")._inRead) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L731"
                (@:checkr _cr ?? throw "null pointer dereference")._cond.wait_();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L733"
            (@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.setReadDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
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
    static public function _backgroundRead( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        var __tmp__ = (@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.read(((@:checkr _cr ?? throw "null pointer dereference")._byteBuf.__slice__(0) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L684"
        _cr._lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L685"
        if (_n == ((1 : go.GoInt))) {
            (@:checkr _cr ?? throw "null pointer dereference")._hasByte = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L710"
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
            if (((_ok && (@:checkr _cr ?? throw "null pointer dereference")._aborted : Bool) && _ne.timeout() : Bool)) {} else if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L714"
                _cr._handleReadError(_err);
            };
        };
        (@:checkr _cr ?? throw "null pointer dereference")._aborted = false;
        (@:checkr _cr ?? throw "null pointer dereference")._inRead = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L718"
        _cr._unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L719"
        (@:checkr _cr ?? throw "null pointer dereference")._cond.broadcast();
    }
    @:keep
    @:tdfield
    static public function _startBackgroundRead( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L669"
            _cr._lock();
            {
                final __f__ = _cr._unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L671"
            if ((@:checkr _cr ?? throw "null pointer dereference")._inRead) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L672"
                throw new go.AnyInterface(("invalid concurrent Body.Read call" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L674"
            if ((@:checkr _cr ?? throw "null pointer dereference")._hasByte) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L675"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            (@:checkr _cr ?? throw "null pointer dereference")._inRead = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L678"
            (@:checkr (@:checkr _cr ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.setReadDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L679"
            {
                {};
                go.Go.routine(() -> _cr._backgroundRead());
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
    static public function _unlock( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L666"
        (@:checkr _cr ?? throw "null pointer dereference")._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function _lock( _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.Http_t_connreader.T_connReader> = _cr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L660"
        (@:checkr _cr ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L661"
        if (({
            final value = (@:checkr _cr ?? throw "null pointer dereference")._cond;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _cr ?? throw "null pointer dereference")._cond = go._internal.sync.Sync_newcond.newCond(go.Go.asInterface((go.Go.setRef((@:checkr _cr ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })));
        };
    }
}

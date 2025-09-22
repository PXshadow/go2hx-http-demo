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
@:keep @:allow(go._internal.net.http.Http.T_persistConn_asInterface) class T_persistConn_static_extension {
    @:keep
    @:tdfield
    static public function _closeLocked( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _err:go.Error):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2735"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2736"
            throw new go.AnyInterface(("nil error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _pc ?? throw "null pointer dereference")._broken = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2739"
        if ((@:checkr _pc ?? throw "null pointer dereference")._closed == null) {
            (@:checkr _pc ?? throw "null pointer dereference")._closed = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2741"
            (@:checkr _pc ?? throw "null pointer dereference")._t._decConnsPerHost((@:checkr _pc ?? throw "null pointer dereference")._cacheKey?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2744"
            if ((@:checkr _pc ?? throw "null pointer dereference")._alt == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2745"
                if (({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) != (({
                    final __t__ = go._internal.net.http.Http__errcallerownsconn._errCallerOwnsConn;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2746"
                    (@:checkr _pc ?? throw "null pointer dereference")._conn.close();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2748"
                if ((@:checkr _pc ?? throw "null pointer dereference")._closech != null) (@:checkr _pc ?? throw "null pointer dereference")._closech.__close__();
            };
        };
        (@:checkr _pc ?? throw "null pointer dereference")._mutateHeaderFunc = null;
    }
    @:keep
    @:tdfield
    static public function _close( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _err:go.Error):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2729"
            (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2731"
            _pc._closeLocked(_err);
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
    static public function _markReused( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2718"
        (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
        (@:checkr _pc ?? throw "null pointer dereference")._reused = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2720"
        (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function _roundTrip( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _req:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2567"
            go._internal.net.http.Http__testhookenterroundtrip._testHookEnterRoundTrip();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2568"
            if (!(@:checkr _pc ?? throw "null pointer dereference")._t._replaceReqCanceler((@:checkr _req ?? throw "null pointer dereference")._cancelKey?.__copy__(), _pc._cancelRequest)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2569"
                (@:checkr _pc ?? throw "null pointer dereference")._t._putOrCloseIdleConn(_pc);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2570"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__errrequestcanceled._errRequestCanceled };
                    _resp = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2572"
            (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2573"
            (@:checkr _pc ?? throw "null pointer dereference")._numExpectedResponses++;
            var _headerFn = ((@:checkr _pc ?? throw "null pointer dereference")._mutateHeaderFunc : go._internal.net.http.Http_header.Header -> Void);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2575"
            (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2577"
            if (_headerFn != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2578"
                _headerFn(_req._extraHeaders());
            };
            var _requestedGzip = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2586"
            if ((((!(@:checkr (@:checkr _pc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").disableCompression && (@:checkr _req ?? throw "null pointer dereference").request.header.get(("Accept-Encoding" : go.GoString)) == ((go.Go.str() : go.GoString)) : Bool) && (@:checkr _req ?? throw "null pointer dereference").request.header.get(("Range" : go.GoString)) == ((go.Go.str() : go.GoString)) : Bool) && ((@:checkr _req ?? throw "null pointer dereference").request.method != ("HEAD" : go.GoString)) : Bool)) {
                _requestedGzip = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2603"
                _req._extraHeaders().set(("Accept-Encoding" : go.GoString), ("gzip" : go.GoString));
            };
            var _continueCh:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2607"
            if (((_req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)) && (@:checkr _req ?? throw "null pointer dereference").request.body != null : Bool) && _req._expectsContinue() : Bool)) {
                _continueCh = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>((1 : go.GoInt).toBasic(), () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2611"
            if ((((@:checkr (@:checkr _pc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").disableKeepAlives && !_req._wantsClose() : Bool) && !go._internal.net.http.Http__isprotocolswitchheader._isProtocolSwitchHeader((@:checkr _req ?? throw "null pointer dereference").request.header) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2614"
                _req._extraHeaders().set(("Connection" : go.GoString), ("close" : go.GoString));
            };
            var _gone = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            {
                var _a0 = _gone;
                __deferstack__.unshift({ ran : false, f : () -> if (_a0 != null) _a0.__close__() });
            };
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2621"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2622"
                            (@:checkr _pc ?? throw "null pointer dereference")._t._setReqCanceler((@:checkr _req ?? throw "null pointer dereference")._cancelKey?.__copy__(), null);
                        };
                    };
                    a();
                }) });
            };
            {};
            var _startBytesWritten = ((@:checkr _pc ?? throw "null pointer dereference")._nwrite : go.GoInt64);
            var _writeErrCh = (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2633"
            (@:checkr _pc ?? throw "null pointer dereference")._writech.__send__((new go._internal.net.http.Http_t_writerequest.T_writeRequest(_req, _writeErrCh, _continueCh) : go._internal.net.http.Http_t_writerequest.T_writeRequest));
            var _resc = (new go.Chan<go._internal.net.http.Http_t_responseanderror.T_responseAndError>(0, () -> ({} : go._internal.net.http.Http_t_responseanderror.T_responseAndError)) : go.Chan<go._internal.net.http.Http_t_responseanderror.T_responseAndError>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2636"
            (@:checkr _pc ?? throw "null pointer dereference")._reqch.__send__(({ _req : (@:checkr _req ?? throw "null pointer dereference").request, _cancelKey : (@:checkr _req ?? throw "null pointer dereference")._cancelKey?.__copy__(), _ch : _resc, _addedGzip : _requestedGzip, _continueCh : _continueCh, _callerGone : _gone } : go._internal.net.http.Http_t_requestandchan.T_requestAndChan));
            var _respHeaderTimer:go.Chan<go._internal.time.Time_time.Time> = (null : go.Chan<go._internal.time.Time_time.Time>);
            var _cancelChan = (@:checkr (@:checkr _req ?? throw "null pointer dereference").request ?? throw "null pointer dereference").cancel;
            var _ctxDoneChan = _req.context().done();
            var _pcClosed = (@:checkr _pc ?? throw "null pointer dereference")._closech;
            var _canceled = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2650"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2651"
                go._internal.net.http.Http__testhookwaitresloop._testHookWaitResLoop();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2652"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
var __c__4 = null;
var __c__5 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _writeErrCh;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _err = __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2654"
                                    if (false) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2655"
                                        _req._logf(("writeErrCh resv: %T/%#v" : go.GoString), ({
                                            final __t__ = _err;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        }), ({
                                            final __t__ = _err;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        }));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2657"
                                    if (_err != null) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2658"
                                        _pc._close(go._internal.fmt.Fmt_errorf.errorf(("write error: %w" : go.GoString), ({
                                            final __t__ = _err;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        })));
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2659"
                                        {
                                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _pc._mapRoundTripError(_req, _startBytesWritten, _err) };
                                                _resp = __tmp__._0;
                                                _err = __tmp__._1;
                                                __tmp__;
                                            };
                                            _resp = __ret__._0;
                                            _err = __ret__._1;
                                            for (defer in __deferstack__) {
                                                if (defer.ran) continue;
                                                defer.ran = true;
                                                defer.f();
                                            };
                                            return __ret__;
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2661"
                                    {
                                        var _d = ((@:checkr (@:checkr _pc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").responseHeaderTimeout : go._internal.time.Time_duration.Duration);
                                        if ((_d > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2662"
                                            if (false) {
                                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2663"
                                                _req._logf(("starting timer for %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_d, _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration)));
                                            };
                                            var _timer = go._internal.time.Time_newtimer.newTimer(_d);
                                            {
                                                final __f__ = _timer.stop;
                                                __deferstack__.unshift({ ran : false, f : () -> __f__() });
                                            };
                                            _respHeaderTimer = (@:checkr _timer ?? throw "null pointer dereference").c;
                                        };
                                    };
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = _pcClosed;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    _pcClosed = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2671"
                                    if ((_canceled || (@:checkr _pc ?? throw "null pointer dereference")._t._replaceReqCanceler((@:checkr _req ?? throw "null pointer dereference")._cancelKey?.__copy__(), null) : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2672"
                                        if (false) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2673"
                                            _req._logf(("closech recv: %T %#v" : go.GoString), ({
                                                final __t__ = (@:checkr _pc ?? throw "null pointer dereference")._closed;
                                                if (__t__ == null) {
                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                } else {
                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                };
                                            }), ({
                                                final __t__ = (@:checkr _pc ?? throw "null pointer dereference")._closed;
                                                if (__t__ == null) {
                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                } else {
                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                };
                                            }));
                                        };
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2675"
                                        {
                                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _pc._mapRoundTripError(_req, _startBytesWritten, (@:checkr _pc ?? throw "null pointer dereference")._closed) };
                                                _resp = __tmp__._0;
                                                _err = __tmp__._1;
                                                __tmp__;
                                            };
                                            _resp = __ret__._0;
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
                        } else if ({
                            if (__c__2 == null) {
                                __c__2 = _respHeaderTimer;
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2678"
                                    if (false) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2679"
                                        _req._logf(("timeout waiting for response headers." : go.GoString));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2681"
                                    _pc._close(go._internal.net.http.Http__errtimeout._errTimeout);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2682"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__errtimeout._errTimeout };
                                            _resp = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _resp = __ret__._0;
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
                        } else if ({
                            if (__c__3 == null) {
                                __c__3 = _resc;
                            };
                            __c__3 != null && __c__3.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _re = __c__3.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2684"
                                    if ((({
                                        final value = _re._res;
                                        (value == null || (value : Dynamic).__nil__);
                                    })) == ((_re._err == null))) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2685"
                                        throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("internal error: exactly one of res or err should be set; nil=%v" : go.GoString), new go.AnyInterface(({
                                            final value = _re._res;
                                            (value == null || (value : Dynamic).__nil__);
                                        }), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(bool_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2687"
                                    if (false) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2688"
                                        _req._logf(("resc recv: %p, %T/%#v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_re._res, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))), ({
                                            final __t__ = _re._err;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        }), ({
                                            final __t__ = _re._err;
                                            if (__t__ == null) {
                                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                            } else {
                                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                                            };
                                        }));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2690"
                                    if (_re._err != null) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2691"
                                        {
                                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _pc._mapRoundTripError(_req, _startBytesWritten, _re._err) };
                                                _resp = __tmp__._0;
                                                _err = __tmp__._1;
                                                __tmp__;
                                            };
                                            _resp = __ret__._0;
                                            _err = __ret__._1;
                                            for (defer in __deferstack__) {
                                                if (defer.ran) continue;
                                                defer.ran = true;
                                                defer.f();
                                            };
                                            return __ret__;
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2693"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : _re._res, _1 : (null : go.Error) };
                                            _resp = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _resp = __ret__._0;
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
                        } else if ({
                            if (__c__4 == null) {
                                __c__4 = _cancelChan;
                            };
                            __c__4 != null && __c__4.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__4.__get__();
                                {
                                    _canceled = (@:checkr _pc ?? throw "null pointer dereference")._t._cancelRequest((@:checkr _req ?? throw "null pointer dereference")._cancelKey?.__copy__(), go._internal.net.http.Http__errrequestcanceled._errRequestCanceled);
                                    _cancelChan = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                                };
                            };
                        } else if ({
                            if (__c__5 == null) {
                                __c__5 = _ctxDoneChan;
                            };
                            __c__5 != null && __c__5.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__5.__get__();
                                {
                                    _canceled = (@:checkr _pc ?? throw "null pointer dereference")._t._cancelRequest((@:checkr _req ?? throw "null pointer dereference")._cancelKey?.__copy__(), _req.context().err());
                                    _cancelChan = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                                    _ctxDoneChan = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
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
__c__4.__reset__();
__c__5.__reset__();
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
                return { _0 : _resp, _1 : _err };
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
                return { _0 : _resp, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _wroteRequest( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2467"
            {
                {
                    var __select__ = true;
                    var __c__0 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = (@:checkr _pc ?? throw "null pointer dereference")._writeErrCh;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _err = __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2471"
                                    return _err == null;
                                };
                            };
                        } else {
                            __select__ = false;
                            {
                                var _t = go._internal.time.Time_newtimer.newTimer(go._internal.net.http.Http__maxwritewaitbeforeconnreuse._maxWriteWaitBeforeConnReuse);
                                {
                                    final __f__ = _t.stop;
                                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2485"
                                {
                                    {
                                        var __select__ = true;
                                        var __c__0 = null;
var __c__1 = null;
                                        while (__select__) {
                                            if ({
                                                if (__c__0 == null) {
                                                    __c__0 = (@:checkr _pc ?? throw "null pointer dereference")._writeErrCh;
                                                };
                                                __c__0 != null && __c__0.__isGet__(true);
                                            }) {
                                                __select__ = false;
                                                {
                                                    var _err = __c__0.__get__();
                                                    {
                                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2487"
                                                        {
                                                            final __ret__:Bool = _err == null;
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
                                                    __c__1 = (@:checkr _t ?? throw "null pointer dereference").c;
                                                };
                                                __c__1 != null && __c__1.__isGet__(true);
                                            }) {
                                                __select__ = false;
                                                {
                                                    __c__1.__get__();
                                                    {
                                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2489"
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
                                            };
                                            #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                                            go._internal.internal.Async.tick();
                                        };
                                        __c__0.__reset__();
__c__1.__reset__();
                                    };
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
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
                };
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return false;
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
    static public function _writeLoop( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            {
                var _a0 = (@:checkr _pc ?? throw "null pointer dereference")._writeLoopDone;
                __deferstack__.unshift({ ran : false, f : () -> if (_a0 != null) _a0.__close__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2420"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2421"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = (@:checkr _pc ?? throw "null pointer dereference")._writech;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _wr = __c__0.__get__();
                                {
                                    var _startBytesWritten = ((@:checkr _pc ?? throw "null pointer dereference")._nwrite : go.GoInt64);
                                    var _err = ((@:checkr _wr._req ?? throw "null pointer dereference").request._write(go.Go.asInterface((@:checkr _pc ?? throw "null pointer dereference")._bw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), (@:checkr _pc ?? throw "null pointer dereference")._isProxy, (@:checkr _wr._req ?? throw "null pointer dereference")._extra, _pc._waitForContinue(_wr._continueCh)) : go.Error);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2425"
                                    {
                                        var __tmp__ = @:castTranslate try {
                                            { _0 : (go.Go.typeAssert(({
                                                final __t__ = _err;
                                                if (__t__ == null) {
                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                } else {
                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                };
                                            }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_requestbodyreaderrordott_requestbodyreaderror.__type__godot_internaldotnetdothttpdotHttp_t_requestbodyreaderrordotT_requestBodyReadError) : go._internal.net.http.Http_t_requestbodyreaderror.T_requestBodyReadError), _1 : true };
                                        } catch(__exception__) {
                                            { _0 : ({} : go._internal.net.http.Http_t_requestbodyreaderror.T_requestBodyReadError), _1 : false };
                                        }, _bre = __tmp__._0, _ok = __tmp__._1;
                                        if (_ok) {
                                            _err = _bre._error;
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2434"
                                            _wr._req._setError(_err);
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2436"
                                    if (_err == null) {
                                        _err = (@:checkr _pc ?? throw "null pointer dereference")._bw.flush();
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2439"
                                    if (_err != null) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2440"
                                        if ((@:checkr _pc ?? throw "null pointer dereference")._nwrite == (_startBytesWritten)) {
                                            _err = go.Go.asInterface((new go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError(_err) : go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nothingwrittenerrordott_nothingwrittenerror.__type__godot_internaldotnetdothttpdotHttp_t_nothingwrittenerrordotT_nothingWrittenError);
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2444"
                                    (@:checkr _pc ?? throw "null pointer dereference")._writeErrCh.__send__(_err);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2445"
                                    _wr._ch.__send__(_err);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2446"
                                    if (_err != null) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2447"
                                        _pc._close(_err);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2448"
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
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = (@:checkr _pc ?? throw "null pointer dereference")._closech;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2451"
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
    static public function _waitForContinue( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _continueCh:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>):() -> Bool {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2358"
        if (_continueCh == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2359"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2361"
        return function():Bool {
            var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
            try {
                var _timer = go._internal.time.Time_newtimer.newTimer((@:checkr (@:checkr _pc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").expectContinueTimeout);
                {
                    final __f__ = _timer.stop;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2365"
                {
                    {
                        var __select__ = true;
                        var __c__0 = null;
var __c__1 = null;
                        while (__select__) {
                            if ({
                                if (__c__0 == null) {
                                    __c__0 = (@:checkr _timer ?? throw "null pointer dereference").c;
                                };
                                __c__0 != null && __c__0.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__0.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2369"
                                        {
                                            for (defer in __deferstack__) {
                                                if (defer.ran) continue;
                                                defer.ran = true;
                                                defer.f();
                                            };
                                            return true;
                                        };
                                    };
                                };
                            } else if ({
                                if (__c__1 == null) {
                                    __c__1 = (@:checkr _pc ?? throw "null pointer dereference")._closech;
                                };
                                __c__1 != null && __c__1.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__1.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2371"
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
                            };
                            #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                            go._internal.internal.Async.tick();
                        };
                        __c__0.__reset__();
__c__1.__reset__();
                    };
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return false;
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
        };
    }
    @:keep
    @:tdfield
    static public function _readResponse( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _rc:go._internal.net.http.Http_t_requestandchan.T_requestAndChan, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2301"
        if ((({
            final value = _trace;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _trace ?? throw "null pointer dereference").gotFirstResponseByte != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2302"
            {
                var __tmp__ = (@:checkr _pc ?? throw "null pointer dereference")._br.peek((1 : go.GoInt)), _peek:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (((_err == null) && (_peek.length == (1 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2303"
                    (@:checkr _trace ?? throw "null pointer dereference").gotFirstResponseByte();
                };
            };
        };
        var _num1xx = (0 : go.GoInt);
        {};
        var _continueCh = _rc._continueCh;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2310"
        while (true) {
            {
                var __tmp__ = go._internal.net.http.Http_readresponse.readResponse((@:checkr _pc ?? throw "null pointer dereference")._br, _rc._req);
                _resp = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2312"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2313"
                return { _0 : _resp, _1 : _err };
            };
            var _resCode = ((@:checkr _resp ?? throw "null pointer dereference").statusCode : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2316"
            if (_continueCh != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2317"
                if (_resCode == ((100 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2318"
                    if ((({
                        final value = _trace;
                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                    }) && ((@:checkr _trace ?? throw "null pointer dereference").got100Continue != null) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2319"
                        (@:checkr _trace ?? throw "null pointer dereference").got100Continue();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2321"
                    _continueCh.__send__(({  } : go._internal.net.http.Http_t__struct_0.T__struct_0));
                    _continueCh = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                } else if ((_resCode >= (200 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2324"
                    if (_continueCh != null) _continueCh.__close__();
                    _continueCh = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                };
            };
            var _is1xx = (((100 : go.GoInt) <= _resCode : Bool) && (_resCode <= (199 : go.GoInt) : Bool) : Bool);
            var _is1xxNonTerminal = (_is1xx && (_resCode != (101 : go.GoInt)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2331"
            if (_is1xxNonTerminal) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2332"
                _num1xx++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2333"
                if ((_num1xx > (5 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2334"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("net/http: too many 1xx informational responses" : go.GoString)) };
                        _resp = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                (@:checkr _pc ?? throw "null pointer dereference")._readLimit = _pc._maxHeaderResponseSize();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2337"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").got1xxResponse != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2338"
                    {
                        var _err = ((@:checkr _trace ?? throw "null pointer dereference").got1xxResponse(_resCode, ((@:checkr _resp ?? throw "null pointer dereference").header : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader)) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2339"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                _resp = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2342"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2344"
            break;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2346"
        if (_resp._isProtocolSwitch()) {
            (@:checkr _resp ?? throw "null pointer dereference").body = go._internal.net.http.Http__newreadwritecloserbody._newReadWriteCloserBody((@:checkr _pc ?? throw "null pointer dereference")._br, (@:checkr _pc ?? throw "null pointer dereference")._conn);
        };
        (@:checkr _resp ?? throw "null pointer dereference").tLS = (@:checkr _pc ?? throw "null pointer dereference")._tlsState;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2351"
        return { _0 : _resp, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _readLoopPeekFailLocked( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _peekErr:go.Error):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2264"
        if ((@:checkr _pc ?? throw "null pointer dereference")._closed != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2265"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2267"
        {
            var _n = ((@:checkr _pc ?? throw "null pointer dereference")._br.buffered() : go.GoInt);
            if ((_n > (0 : go.GoInt) : Bool)) {
                var __tmp__ = (@:checkr _pc ?? throw "null pointer dereference")._br.peek(_n), _buf:go.Slice<go.GoUInt8> = __tmp__._0, __12:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2269"
                if (go._internal.net.http.Http__is408message._is408Message(_buf)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2270"
                    _pc._closeLocked(go._internal.net.http.Http__errserverclosedidle._errServerClosedIdle);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2271"
                    return;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2273"
                    go._internal.log.Log_printf.printf(("Unsolicited response received on idle HTTP channel starting with %q; err=%v" : go.GoString), new go.AnyInterface(_buf, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))), ({
                        final __t__ = _peekErr;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2276"
        if (({
            final __t__ = _peekErr;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2278"
            _pc._closeLocked(go._internal.net.http.Http__errserverclosedidle._errServerClosedIdle);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2280"
            _pc._closeLocked(go._internal.fmt.Fmt_errorf.errorf(("readLoopPeekFailLocked: %w" : go.GoString), ({
                final __t__ = _peekErr;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })));
        };
    }
    @:keep
    @:tdfield
    static public function _readLoop( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _closeErr = (go._internal.net.http.Http__errreadloopexiting._errReadLoopExiting : go.Error);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2086"
                        _pc._close(_closeErr);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2087"
                        (@:checkr _pc ?? throw "null pointer dereference")._t._removeIdleConn(_pc);
                    };
                    a();
                }) });
            };
            var _tryPutIdleConn = function(_trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):Bool {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2091"
                {
                    var _err = ((@:checkr _pc ?? throw "null pointer dereference")._t._tryPutIdleConn(_pc) : go.Error);
                    if (_err != null) {
                        _closeErr = _err;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2093"
                        if (((({
                            final value = _trace;
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        }) && (@:checkr _trace ?? throw "null pointer dereference").putIdleConn != null : Bool) && (({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }) != ({
                            final __t__ = go._internal.net.http.Http__errkeepalivesdisabled._errKeepAlivesDisabled;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2094"
                            (@:checkr _trace ?? throw "null pointer dereference").putIdleConn(_err);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2096"
                        return false;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2098"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").putIdleConn != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2099"
                    (@:checkr _trace ?? throw "null pointer dereference").putIdleConn((null : go.Error));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2101"
                return true;
            };
            var _eofc = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            {
                var _a0 = _eofc;
                __deferstack__.unshift({ ran : false, f : () -> if (_a0 != null) _a0.__close__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2111"
            go._internal.net.http.Http__testhookmu._testHookMu.lock();
            var _testHookReadLoopBeforeNextRead = (go._internal.net.http.Http__testhookreadloopbeforenextread._testHookReadLoopBeforeNextRead : () -> Void);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2113"
            go._internal.net.http.Http__testhookmu._testHookMu.unlock();
            var _alive = (true : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2116"
            while (_alive) {
                (@:checkr _pc ?? throw "null pointer dereference")._readLimit = _pc._maxHeaderResponseSize();
                var __tmp__ = (@:checkr _pc ?? throw "null pointer dereference")._br.peek((1 : go.GoInt)), __12:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2120"
                (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2121"
                if ((@:checkr _pc ?? throw "null pointer dereference")._numExpectedResponses == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2122"
                    _pc._readLoopPeekFailLocked(_err);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2123"
                    (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2124"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2126"
                (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
                var _rc = ((@:checkr _pc ?? throw "null pointer dereference")._reqch.__get__()?.__copy__() : go._internal.net.http.Http_t_requestandchan.T_requestAndChan);
                var _trace = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_rc._req.context());
                var _resp:go.Ref<go._internal.net.http.Http_response.Response> = (null : go.Ref<go._internal.net.http.Http_response.Response>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2132"
                if (_err == null) {
                    {
                        var __tmp__ = _pc._readResponse(_rc?.__copy__(), _trace);
                        _resp = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                } else {
                    _err = go.Go.asInterface((new go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError(_err) : go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transportreadfromservererrordott_transportreadfromservererror.__type__godot_internaldotnetdothttpdotHttp_t_transportreadfromservererrordotT_transportReadFromServerError);
                    _closeErr = _err;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2139"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2140"
                    if (((@:checkr _pc ?? throw "null pointer dereference")._readLimit <= (0i64 : go.GoInt64) : Bool)) {
                        _err = go._internal.fmt.Fmt_errorf.errorf(("net/http: server response headers exceeded %d bytes; aborted" : go.GoString), new go.AnyInterface(_pc._maxHeaderResponseSize(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2144"
                    {
                        var __select__ = true;
                        var __c__0 = _rc._ch;
var __c__1 = null;
                        while (__select__) {
                            if (_rc._ch != null && __c__0.__isSend__(true)) {
                                __select__ = false;
                                {
                                    __c__0.__send__(({ _err : _err } : go._internal.net.http.Http_t_responseanderror.T_responseAndError));
                                    {};
                                };
                            } else if ({
                                if (__c__1 == null) {
                                    __c__1 = _rc._callerGone;
                                };
                                __c__1 != null && __c__1.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__1.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2147"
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
                            };
                            #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                            go._internal.internal.Async.tick();
                        };
                        __c__0.__reset__();
__c__1.__reset__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2149"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                (@:checkr _pc ?? throw "null pointer dereference")._readLimit = (9223372036854775807i64 : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2153"
                (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2154"
                (@:checkr _pc ?? throw "null pointer dereference")._numExpectedResponses--;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2155"
                (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
                var _bodyWritable = (_resp._bodyIsWritable() : Bool);
                var _hasBody = (((@:checkr _rc._req ?? throw "null pointer dereference").method != ("HEAD" : go.GoString)) && ((@:checkr _resp ?? throw "null pointer dereference").contentLength != (0i64 : go.GoInt64)) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2160"
                if (((((@:checkr _resp ?? throw "null pointer dereference").close || (@:checkr _rc._req ?? throw "null pointer dereference").close : Bool) || ((@:checkr _resp ?? throw "null pointer dereference").statusCode <= (199 : go.GoInt) : Bool) : Bool) || _bodyWritable : Bool)) {
                    _alive = false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2167"
                if ((!_hasBody || _bodyWritable : Bool)) {
                    var _replaced = ((@:checkr _pc ?? throw "null pointer dereference")._t._replaceReqCanceler(_rc._cancelKey?.__copy__(), null) : Bool);
                    _alive = ((((_alive && !(@:checkr _pc ?? throw "null pointer dereference")._sawEOF : Bool) && _pc._wroteRequest() : Bool) && _replaced : Bool) && _tryPutIdleConn(_trace) : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2180"
                    if (_bodyWritable) {
                        _closeErr = go._internal.net.http.Http__errcallerownsconn._errCallerOwnsConn;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2184"
                    {
                        var __select__ = true;
                        var __c__0 = _rc._ch;
var __c__1 = null;
                        while (__select__) {
                            if (_rc._ch != null && __c__0.__isSend__(true)) {
                                __select__ = false;
                                {
                                    __c__0.__send__(({ _res : _resp } : go._internal.net.http.Http_t_responseanderror.T_responseAndError));
                                    {};
                                };
                            } else if ({
                                if (__c__1 == null) {
                                    __c__1 = _rc._callerGone;
                                };
                                __c__1 != null && __c__1.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__1.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2187"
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
                            };
                            #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                            go._internal.internal.Async.tick();
                        };
                        __c__0.__reset__();
__c__1.__reset__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2193"
                    _testHookReadLoopBeforeNextRead();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2194"
                    continue;
                };
                var _waitForBodyRead = (new go.Chan<Bool>((2 : go.GoInt).toBasic(), () -> false) : go.Chan<Bool>);
                var _body = (go.Go.setRef(({ _body : (@:checkr _resp ?? throw "null pointer dereference").body, _earlyCloseFn : function():go.Error {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2201"
                    _waitForBodyRead.__send__(false);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2202"
                    _eofc.__get__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2203"
                    return (null : go.Error);
                }, _fn : function(_err:go.Error):go.Error {
                    var _isEOF = (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2208"
                    _waitForBodyRead.__send__(_isEOF);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2209"
                    if (_isEOF) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2210"
                        _eofc.__get__();
                    } else if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2212"
                        {
                            var _cerr = (_pc._canceled() : go.Error);
                            if (_cerr != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2213"
                                return _cerr;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2216"
                    return _err;
                } } : go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodyeofsignaldott_bodyeofsignal.__type__godot_internaldotnetdothttpdotHttp_t_bodyeofsignaldotT_bodyEOFSignal })) : go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal>);
                (@:checkr _resp ?? throw "null pointer dereference").body = go.Go.asInterface(_body, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodyeofsignaldott_bodyeofsignal.__type__godot_internaldotnetdothttpdotHttp_t_bodyeofsignaldotT_bodyEOFSignal }));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2221"
                if ((_rc._addedGzip && go._internal.net.http.internal.ascii.Ascii_equalfold.equalFold((@:checkr _resp ?? throw "null pointer dereference").header.get(("Content-Encoding" : go.GoString))?.__copy__(), ("gzip" : go.GoString)) : Bool)) {
                    (@:checkr _resp ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _body : _body } : go._internal.net.http.Http_t_gzipreader.T_gzipReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_gzipreaderdott_gzipreader.__type__godot_internaldotnetdothttpdotHttp_t_gzipreaderdotT_gzipReader })) : go.Ref<go._internal.net.http.Http_t_gzipreader.T_gzipReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_gzipreaderdott_gzipreader.__type__godot_internaldotnetdothttpdotHttp_t_gzipreaderdotT_gzipReader }));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2223"
                    (@:checkr _resp ?? throw "null pointer dereference").header.del(("Content-Encoding" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2224"
                    (@:checkr _resp ?? throw "null pointer dereference").header.del(("Content-Length" : go.GoString));
                    (@:checkr _resp ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
                    (@:checkr _resp ?? throw "null pointer dereference").uncompressed = true;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2229"
                {
                    var __select__ = true;
                    var __c__0 = _rc._ch;
var __c__1 = null;
                    while (__select__) {
                        if (_rc._ch != null && __c__0.__isSend__(true)) {
                            __select__ = false;
                            {
                                __c__0.__send__(({ _res : _resp } : go._internal.net.http.Http_t_responseanderror.T_responseAndError));
                                {};
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = _rc._callerGone;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2232"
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
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2238"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _waitForBodyRead;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _bodyEOF = __c__0.__get__();
                                {
                                    var _replaced = ((@:checkr _pc ?? throw "null pointer dereference")._t._replaceReqCanceler(_rc._cancelKey?.__copy__(), null) : Bool);
                                    _alive = (((((_alive && _bodyEOF : Bool) && !(@:checkr _pc ?? throw "null pointer dereference")._sawEOF : Bool) && _pc._wroteRequest() : Bool) && _replaced : Bool) && _tryPutIdleConn(_trace) : Bool);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2246"
                                    if (_bodyEOF) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2247"
                                        _eofc.__send__(({  } : go._internal.net.http.Http_t__struct_0.T__struct_0));
                                    };
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = (@:checkr _rc._req ?? throw "null pointer dereference").cancel;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    _alive = false;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2251"
                                    (@:checkr _pc ?? throw "null pointer dereference")._t.cancelRequest(_rc._req);
                                };
                            };
                        } else if ({
                            if (__c__2 == null) {
                                __c__2 = _rc._req.context().done();
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    _alive = false;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2254"
                                    (@:checkr _pc ?? throw "null pointer dereference")._t._cancelRequest(_rc._cancelKey?.__copy__(), _rc._req.context().err());
                                };
                            };
                        } else if ({
                            if (__c__3 == null) {
                                __c__3 = (@:checkr _pc ?? throw "null pointer dereference")._closech;
                            };
                            __c__3 != null && __c__3.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__3.__get__();
                                {
                                    _alive = false;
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2259"
                _testHookReadLoopBeforeNextRead();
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
    static public function _mapRoundTripError( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _req:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, _startBytesWritten:go.GoInt64, _err:go.Error):go.Error {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2029"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2030"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2040"
        (@:checkr _pc ?? throw "null pointer dereference")._writeLoopDone.__get__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2045"
        {
            var _cerr = (_pc._canceled() : go.Error);
            if (_cerr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2046"
                return _cerr;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2050"
        (@:checkr _req ?? throw "null pointer dereference")._mu.lock();
        var _reqErr = ((@:checkr _req ?? throw "null pointer dereference")._err : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2052"
        (@:checkr _req ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2053"
        if (_reqErr != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2054"
            return _reqErr;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2057"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.net.http.Http__errserverclosedidle._errServerClosedIdle;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2059"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2062"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transportreadfromservererrordott_transportreadfromservererror.__type__godot_internaldotnetdothttpdotHttp_t_transportreadfromservererrordotT_transportReadFromServerError) : go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError), _1 : true };
            } catch(__exception__) {
                { _0 : ({} : go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError), _1 : false };
            }, __12 = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2063"
                if ((@:checkr _pc ?? throw "null pointer dereference")._nwrite == (_startBytesWritten)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2064"
                    return go.Go.asInterface((new go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError(_err) : go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nothingwrittenerrordott_nothingwrittenerror.__type__godot_internaldotnetdothttpdotHttp_t_nothingwrittenerrordotT_nothingWrittenError);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2067"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2069"
        if (_pc._isBroken()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2070"
            if ((@:checkr _pc ?? throw "null pointer dereference")._nwrite == (_startBytesWritten)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2071"
                return go.Go.asInterface((new go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError(_err) : go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nothingwrittenerrordott_nothingwrittenerror.__type__godot_internaldotnetdothttpdotHttp_t_nothingwrittenerrordotT_nothingWrittenError);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2073"
            return go._internal.fmt.Fmt_errorf.errorf(("net/http: HTTP/1.x transport connection broken: %w" : go.GoString), ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2075"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _closeConnIfStillIdle( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _t = (@:checkr _pc ?? throw "null pointer dereference")._t;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2010"
            (@:checkr _t ?? throw "null pointer dereference")._idleMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._idleMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2012"
            {
                var __tmp__ = ((@:checkr _t ?? throw "null pointer dereference")._idleLRU._m != null && (@:checkr _t ?? throw "null pointer dereference")._idleLRU._m.__exists__(_pc) ? { _0 : (@:checkr _t ?? throw "null pointer dereference")._idleLRU._m[_pc], _1 : true } : { _0 : (null : go.Ref<go._internal.container.list.List_element.Element>), _1 : false }), __12:go.Ref<go._internal.container.list.List_element.Element> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2014"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2016"
            _t._removeIdleConnLocked(_pc);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2017"
            _pc._close(go._internal.net.http.Http__erridleconntimeout._errIdleConnTimeout);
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
    static public function _cancelRequest( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _err:go.Error):Void {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1999"
            (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _pc ?? throw "null pointer dereference")._canceledErr = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2002"
            _pc._closeLocked(go._internal.net.http.Http__errrequestcanceled._errRequestCanceled);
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
    static public function _gotIdleConnTrace( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _idleAt:go._internal.time.Time_time.Time):go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _t = ({} : go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1987"
            (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            _t.reused = (@:checkr _pc ?? throw "null pointer dereference")._reused;
            _t.conn = (@:checkr _pc ?? throw "null pointer dereference")._conn;
            _t.wasIdle = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1992"
            if (!_idleAt.isZero()) {
                _t.idleTime = go._internal.time.Time_since.since(_idleAt?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1995"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _t;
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
                return _t;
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
                return _t;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _isReused( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1980"
        (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
        var _r = ((@:checkr _pc ?? throw "null pointer dereference")._reused : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1982"
        (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1983"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _canceled( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):go.Error {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1973"
            (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1975"
            {
                final __ret__:go.Error = (@:checkr _pc ?? throw "null pointer dereference")._canceledErr;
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
    static public function _isBroken( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1964"
        (@:checkr _pc ?? throw "null pointer dereference")._mu.lock();
        var _b = ((@:checkr _pc ?? throw "null pointer dereference")._closed != null : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1966"
        (@:checkr _pc ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1967"
        return _b;
    }
    @:keep
    @:tdfield
    static public function read( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1948"
        if (((@:checkr _pc ?? throw "null pointer dereference")._readLimit <= (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1949"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.fmt.Fmt_errorf.errorf(("read limit of %d bytes exhausted" : go.GoString), new go.AnyInterface(_pc._maxHeaderResponseSize(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind)))) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1951"
        if (((_p.length : go.GoInt64) > (@:checkr _pc ?? throw "null pointer dereference")._readLimit : Bool)) {
            _p = (_p.__slice__(0, (@:checkr _pc ?? throw "null pointer dereference")._readLimit) : go.Slice<go.GoUInt8>);
        };
        {
            var __tmp__ = (@:checkr _pc ?? throw "null pointer dereference")._conn.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1955"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            (@:checkr _pc ?? throw "null pointer dereference")._sawEOF = true;
        };
        (@:checkr _pc ?? throw "null pointer dereference")._readLimit = ((@:checkr _pc ?? throw "null pointer dereference")._readLimit - ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1959"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _maxHeaderResponseSize( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):go.GoInt64 {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1941"
        {
            var _v = ((@:checkr (@:checkr _pc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").maxResponseHeaderBytes : go.GoInt64);
            if (_v != ((0i64 : go.GoInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1942"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1944"
        return (10485760i64 : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _addTLS( _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _ctx:go._internal.context.Context_context.Context, _name:go.GoString, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error {
        @:recv var _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pconn;
        var _cfg = go._internal.net.http.Http__clonetlsconfig._cloneTLSConfig((@:checkr (@:checkr _pconn ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").tLSClientConfig);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1536"
        if ((@:checkr _cfg ?? throw "null pointer dereference").serverName == ((go.Go.str() : go.GoString))) {
            (@:checkr _cfg ?? throw "null pointer dereference").serverName = _name?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1539"
        if ((@:checkr _pconn ?? throw "null pointer dereference")._cacheKey._onlyH1) {
            (@:checkr _cfg ?? throw "null pointer dereference").nextProtos = (null : go.Slice<go.GoString>);
        };
        var _plainConn = ((@:checkr _pconn ?? throw "null pointer dereference")._conn : go._internal.net.Net_conn.Conn);
        var _tlsConn = go._internal.crypto.tls.Tls_client.client(_plainConn, _cfg);
        var _errc = (new go.Chan<go.Error>((2 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>);
        var _timer:go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1546"
        {
            var _d = ((@:checkr (@:checkr _pconn ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").tLSHandshakeTimeout : go._internal.time.Time_duration.Duration);
            if (_d != ((0i64 : go._internal.time.Time_duration.Duration))) {
                _timer = go._internal.time.Time_afterfunc.afterFunc(_d, function():Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1548"
                    _errc.__send__(go.Go.asInterface((new go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError() : go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_tlshandshaketimeouterrordott_tlshandshaketimeouterror.__type__godot_internaldotnetdothttpdotHttp_t_tlshandshaketimeouterrordotT_tlsHandshakeTimeoutError));
                });
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1551"
        go.Go.routine(() -> ({
            var a = function():Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1552"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeStart != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1553"
                    (@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeStart();
                };
                var _err = (_tlsConn.handshakeContext(_ctx) : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1556"
                if (({
                    final value = _timer;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1557"
                    _timer.stop();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1559"
                _errc.__send__(_err);
            };
            a();
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1561"
        {
            var _err = (_errc.__get__() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1562"
                _plainConn.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1563"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1564"
                    (@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone((new go._internal.crypto.tls.Tls_connectionstate.ConnectionState() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState), _err);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1566"
                return _err;
            };
        };
        var _cs = (_tlsConn.connectionState()?.__copy__() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1569"
        if ((({
            final value = _trace;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1570"
            (@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone(_cs?.__copy__(), (null : go.Error));
        };
        (@:checkr _pconn ?? throw "null pointer dereference")._tlsState = (go.Go.setRef(_cs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState })) : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
        (@:checkr _pconn ?? throw "null pointer dereference")._conn = go.Go.asInterface(_tlsConn, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1574"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _shouldRetryRequest( _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _err:go.Error):Bool {
        @:recv var _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = _pc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L701"
        if (go._internal.net.http.Http__http2isnocachedconnerror._http2isNoCachedConnError(_err)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L708"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L710"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.net.http.Http__errmissinghost._errMissingHost;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L712"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L714"
        if (!_pc._isReused()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L722"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L724"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nothingwrittenerrordott_nothingwrittenerror.__type__godot_internaldotnetdothttpdotHttp_t_nothingwrittenerrordotT_nothingWrittenError) : go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError), _1 : true };
            } catch(__exception__) {
                { _0 : ({} : go._internal.net.http.Http_t_nothingwrittenerror.T_nothingWrittenError), _1 : false };
            }, __12 = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L727"
                return ((_req._outgoingLength() == (0i64 : go.GoInt64)) || ((@:checkr _req ?? throw "null pointer dereference").getBody != null) : Bool);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L729"
        if (!_req._isReplayable()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L731"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L733"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transportreadfromservererrordott_transportreadfromservererror.__type__godot_internaldotnetdothttpdotHttp_t_transportreadfromservererrordotT_transportReadFromServerError) : go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError), _1 : true };
            } catch(__exception__) {
                { _0 : ({} : go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError), _1 : false };
            }, __13 = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L736"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L738"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.net.http.Http__errserverclosedidle._errServerClosedIdle;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L742"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L744"
        return false;
    }
}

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
function _setRequestCancel(_req:go.Ref<go._internal.net.http.Http_request.Request>, _rt:go._internal.net.http.Http_roundtripper.RoundTripper, _deadline:go._internal.time.Time_time.Time):{ var _0 : () -> Void; var _1 : () -> Bool; } {
        var _stopTimer = null, _didTimeout = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L353"
        if (_deadline.isZero()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L354"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : () -> Void; var _1 : () -> Bool; } = { _0 : go._internal.net.http.Http__nop._nop, _1 : go._internal.net.http.Http__alwaysfalse._alwaysFalse };
                _stopTimer = __tmp__._0;
                _didTimeout = __tmp__._1;
                __tmp__;
            };
        };
        var _knownTransport = (go._internal.net.http.Http__knownroundtripperimpl._knownRoundTripperImpl(_rt, _req) : Bool);
        var _oldCtx = (_req.context() : go._internal.context.Context_context.Context);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L359"
        if ((((@:checkr _req ?? throw "null pointer dereference").cancel == null) && _knownTransport : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L362"
            if (!go._internal.net.http.Http__timebeforecontextdeadline._timeBeforeContextDeadline(_deadline?.__copy__(), _oldCtx)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L363"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : () -> Void; var _1 : () -> Bool; } = { _0 : go._internal.net.http.Http__nop._nop, _1 : go._internal.net.http.Http__alwaysfalse._alwaysFalse };
                    _stopTimer = __tmp__._0;
                    _didTimeout = __tmp__._1;
                    __tmp__;
                };
            };
            var _cancelCtx:() -> Void = null;
            {
                var __tmp__ = go._internal.context.Context_withdeadline.withDeadline(_oldCtx, _deadline?.__copy__());
                (@:checkr _req ?? throw "null pointer dereference")._ctx = @:tmpset0 __tmp__._0;
                _cancelCtx = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L368"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : () -> Void; var _1 : () -> Bool; } = { _0 : _cancelCtx, _1 : function():Bool {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L368"
                    return go._internal.time.Time_now.now().after(_deadline?.__copy__());
                } };
                _stopTimer = __tmp__._0;
                _didTimeout = __tmp__._1;
                __tmp__;
            };
        };
        var _initialReqCancel = (@:checkr _req ?? throw "null pointer dereference").cancel;
        var _cancelCtx:() -> Void = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L373"
        if (go._internal.net.http.Http__timebeforecontextdeadline._timeBeforeContextDeadline(_deadline?.__copy__(), _oldCtx)) {
            {
                var __tmp__ = go._internal.context.Context_withdeadline.withDeadline(_oldCtx, _deadline?.__copy__());
                (@:checkr _req ?? throw "null pointer dereference")._ctx = @:tmpset0 __tmp__._0;
                _cancelCtx = @:tmpset0 __tmp__._1;
            };
        };
        var _cancel = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
        (@:checkr _req ?? throw "null pointer dereference").cancel = _cancel;
        var _doCancel = (function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L382"
            if (_cancel != null) _cancel.__close__();
            {};
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L386"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _rt;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t__setrequestcancel___localname___canceler_13723dott__setrequestcancel___localname___canceler_13723.__type__godot_internaldotnetdothttpdotHttp_t__setrequestcancel___localname___canceler_13723dotT__setRequestCancel___localname___canceler_13723) : go._internal.net.http.Http_t__setrequestcancel___localname___canceler_13723.T__setRequestCancel___localname___canceler_13723), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.net.http.Http_t__setrequestcancel___localname___canceler_13723.T__setRequestCancel___localname___canceler_13723), _1 : false };
                }, _v = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L387"
                    _v.cancelRequest(_req);
                };
            };
        } : () -> Void);
        var _stopTimerCh = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
        var _once:go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
        _stopTimer = function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L394"
            _once.do_(function():Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L395"
                if (_stopTimerCh != null) _stopTimerCh.__close__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L396"
                if (_cancelCtx != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L397"
                    _cancelCtx();
                };
            });
        };
        var _timer = go._internal.time.Time_newtimer.newTimer(go._internal.time.Time_until.until(_deadline?.__copy__()));
        var _timedOut:go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L405"
        go.Go.routine(() -> ({
            var a = function():Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L406"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _initialReqCancel;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L408"
                                    _doCancel();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L409"
                                    _timer.stop();
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = (@:checkr _timer ?? throw "null pointer dereference").c;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L411"
                                    _timedOut.store(true);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L412"
                                    _doCancel();
                                };
                            };
                        } else if ({
                            if (__c__2 == null) {
                                __c__2 = _stopTimerCh;
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L414"
                                    _timer.stop();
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
            };
            a();
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L418"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : () -> Void; var _1 : () -> Bool; } = { _0 : _stopTimer, _1 : _timedOut.load };
            _stopTimer = __tmp__._0;
            _didTimeout = __tmp__._1;
            __tmp__;
        };
    }

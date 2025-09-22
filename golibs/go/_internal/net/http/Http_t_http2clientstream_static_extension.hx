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
@:keep @:allow(go._internal.net.http.Http.T_http2clientStream_asInterface) class T_http2clientStream_static_extension {
    @:keep
    @:tdfield
    static public function _copyTrailers( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9854"
        if ((@:checkr _cs ?? throw "null pointer dereference")._trailer != null) for (_k => _vv in (@:checkr _cs ?? throw "null pointer dereference")._trailer) {
            var _t = (@:checkr _cs ?? throw "null pointer dereference")._resTrailer;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9856"
            if ((_t : go._internal.net.http.Http_header.Header) == null) {
                @:_1 (_t : go._internal.net.http.Http_header.Header).__setData__((({
                    final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                    x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                    {};
                    x;
                } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header));
            };
            ((_t : go._internal.net.http.Http_header.Header))[_k] = _vv;
        };
    }
    @:keep
    @:tdfield
    static public function _awaitFlowControl( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _maxBytes:go.GoInt):{ var _0 : go.GoInt32; var _1 : go.Error; } {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _taken = (0 : go.GoInt32), _err = (null : go.Error);
        try {
            var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
            var _ctx = ((@:checkr _cs ?? throw "null pointer dereference")._ctx : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8907"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8909"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8910"
                if ((@:checkr _cc ?? throw "null pointer dereference")._closed) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8911"
                    {
                        final __ret__:{ var _0 : go.GoInt32; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : go._internal.net.http.Http__http2errclientconnclosed._http2errClientConnClosed };
                            _taken = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _taken = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8913"
                if ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8914"
                    {
                        final __ret__:{ var _0 : go.GoInt32; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : go._internal.net.http.Http__http2errstopreqbodywrite._http2errStopReqBodyWrite };
                            _taken = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _taken = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8916"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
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
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8918"
                                    {
                                        final __ret__:{ var _0 : go.GoInt32; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : (@:checkr _cs ?? throw "null pointer dereference")._abortErr };
                                            _taken = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _taken = __ret__._0;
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
                            if (__c__1 == null) {
                                __c__1 = _ctx.done();
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8920"
                                    {
                                        final __ret__:{ var _0 : go.GoInt32; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : _ctx.err() };
                                            _taken = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _taken = __ret__._0;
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
                            if (__c__2 == null) {
                                __c__2 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8922"
                                    {
                                        final __ret__:{ var _0 : go.GoInt32; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.Error; } = { _0 : (0 : go.GoInt32), _1 : go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled };
                                            _taken = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _taken = __ret__._0;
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
                        } else {
                            __select__ = false;
                            {};
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
__c__2.__reset__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8925"
                {
                    var _a = ((@:checkr _cs ?? throw "null pointer dereference")._flow._available() : go.GoInt32);
                    if ((_a > (0 : go.GoInt32) : Bool)) {
                        var _take = (_a : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8927"
                        if (((_take : go.GoInt) > _maxBytes : Bool)) {
                            _take = (_maxBytes : go.GoInt32);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8931"
                        if ((_take > ((@:checkr _cc ?? throw "null pointer dereference")._maxFrameSize : go.GoInt32) : Bool)) {
                            _take = ((@:checkr _cc ?? throw "null pointer dereference")._maxFrameSize : go.GoInt32);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8934"
                        (@:checkr _cs ?? throw "null pointer dereference")._flow._take(_take);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8935"
                        {
                            final __ret__:{ var _0 : go.GoInt32; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : go.Error; } = { _0 : _take, _1 : (null : go.Error) };
                                _taken = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _taken = __ret__._0;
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8937"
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
                return { _0 : _taken, _1 : _err };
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
                return { _0 : _taken, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeRequestBody( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _err = (null : go.Error);
        try {
            var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
            var _body = ((@:checkr _cs ?? throw "null pointer dereference")._reqBody : go._internal.io.Io_readcloser.ReadCloser);
            var _sentEnd = (false : Bool);
            var _hasTrailers = ((@:checkr _req ?? throw "null pointer dereference").trailer != null : Bool);
            var _remainLen = ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyContentLength : go.GoInt64);
            var _hasContentLen = (_remainLen != ((-1i64 : go.GoInt64)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8778"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _maxFrameSize = ((@:checkr _cc ?? throw "null pointer dereference")._maxFrameSize : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8780"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            var _scratchLen = (_cs._frameScratchBufferLen(_maxFrameSize) : go.GoInt);
            var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8785"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(go._internal.net.http.Http__http2bufpool._http2bufPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go.Slice<go.GoUInt8>>), _1 : false };
                }, _bp = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && (((_bp : go.Slice<go.GoUInt8>).length) >= _scratchLen : Bool) : Bool)) {
                    {
                        var _a0 = _bp;
                        final __f__ = go._internal.net.http.Http__http2bufpool._http2bufPool.put;
                        __deferstack__.unshift({ ran : false, f : () -> __f__(new go.AnyInterface(_a0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })))) });
                    };
                    _buf = (_bp : go.Slice<go.GoUInt8>);
                } else {
                    _buf = (new go.Slice<go.GoUInt8>((_scratchLen : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    {
                        var _a0 = (go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>);
                        final __f__ = go._internal.net.http.Http__http2bufpool._http2bufPool.put;
                        __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
                    };
                };
            };
            var _sawEOF:Bool = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8794"
            while (!_sawEOF) {
                var __tmp__ = _body.read(_buf), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8796"
                if (_hasContentLen) {
                    _remainLen = (_remainLen - ((_n : go.GoInt64)) : go.GoInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8798"
                    if (((_remainLen == (0i64 : go.GoInt64)) && (_err == null) : Bool)) {
                        var _scratch:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1, 1).__setNumber32__();
                        var _n1:go.GoInt = (0 : go.GoInt);
                        {
                            var __tmp__ = _body.read((_scratch.__slice__(0) : go.Slice<go.GoUInt8>));
                            _n1 = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        _remainLen = (_remainLen - ((_n1 : go.GoInt64)) : go.GoInt64);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8811"
                    if ((_remainLen < (0i64 : go.GoInt64) : Bool)) {
                        _err = go._internal.net.http.Http__http2errreqbodytoolong._http2errReqBodyTooLong;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8813"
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8816"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8817"
                    (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
                    var _bodyClosed = ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed != null : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8819"
                    (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8820"
                    if (_bodyClosed) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8822"
                        {
                            final __ret__:go.Error = _err = go._internal.net.http.Http__http2errstopreqbodywrite._http2errStopReqBodyWrite;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    } else if (({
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
                        _sawEOF = true;
                        _err = (null : go.Error);
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8827"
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
                var _remain = (_buf.__slice__(0, _n) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8832"
                while ((((_remain.length) > (0 : go.GoInt) : Bool) && (_err == null) : Bool)) {
                    var _allowed:go.GoInt32 = (0 : go.GoInt32);
                    {
                        var __tmp__ = _cs._awaitFlowControl((_remain.length));
                        _allowed = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8835"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8836"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _err;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8838"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
                    var _data = (_remain.__slice__(0, _allowed) : go.Slice<go.GoUInt8>);
                    _remain = (_remain.__slice__(_allowed) : go.Slice<go.GoUInt8>);
                    _sentEnd = ((_sawEOF && (_remain.length) == ((0 : go.GoInt)) : Bool) && !_hasTrailers : Bool);
                    _err = (@:checkr _cc ?? throw "null pointer dereference")._fr.writeData((@:checkr _cs ?? throw "null pointer dereference").iD, _sentEnd, _data);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8843"
                    if (_err == null) {
                        _err = (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8852"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8854"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8855"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8859"
            if (_sentEnd) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8863"
                {
                    final __ret__:go.Error = _err = (null : go.Error);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8869"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _trailer = ((@:checkr _req ?? throw "null pointer dereference").trailer : go._internal.net.http.Http_header.Header);
            _err = (@:checkr _cs ?? throw "null pointer dereference")._abortErr;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8872"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8873"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8874"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8877"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _trls:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8880"
            if (((_trailer.length) > (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = _cc._encodeTrailers(_trailer);
                    _trls = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8882"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8883"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8889"
            if (((_trls.length) > (0 : go.GoInt) : Bool)) {
                _err = _cc._writeHeaders((@:checkr _cs ?? throw "null pointer dereference").iD, true, _maxFrameSize, _trls);
            } else {
                _err = (@:checkr _cc ?? throw "null pointer dereference")._fr.writeData((@:checkr _cs ?? throw "null pointer dereference").iD, true, (null : go.Slice<go.GoUInt8>));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8894"
            {
                var _ferr = ((@:checkr _cc ?? throw "null pointer dereference")._bw.flush() : go.Error);
                if (((_ferr != null) && (_err == null) : Bool)) {
                    _err = _ferr;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8897"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _err;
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
                return _err;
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
                return _err;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _frameScratchBufferLen( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _maxFrameSize:go.GoInt):go.GoInt {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        {};
        var _n = (_maxFrameSize : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8751"
        if ((_n > (524288i64 : go.GoInt64) : Bool)) {
            _n = (524288i64 : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8754"
        {
            var _cl = ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyContentLength : go.GoInt64);
            if (((_cl != (-1i64 : go.GoInt64)) && ((_cl + (1i64 : go.GoInt64) : go.GoInt64) < _n : Bool) : Bool)) {
                _n = (_cl + (1i64 : go.GoInt64) : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8761"
        if ((_n < (1i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8762"
            return (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8764"
        return (_n : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _cleanupWriteRequest( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _err:go.Error):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8616"
        if ((@:checkr _cs ?? throw "null pointer dereference").iD == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8618"
            _cc._decrStreamReservations();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8625"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
        var _mustCloseBody = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8627"
        if ((((@:checkr _cs ?? throw "null pointer dereference")._reqBody != null) && ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed == null) : Bool)) {
            _mustCloseBody = true;
            (@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
        };
        var _bodyClosed = (@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8632"
        (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8633"
        if (_mustCloseBody) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8634"
            (@:checkr _cs ?? throw "null pointer dereference")._reqBody.close();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8635"
            if (_bodyClosed != null) _bodyClosed.__close__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8637"
        if (_bodyClosed != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8638"
            _bodyClosed.__get__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8641"
        if (((_err != null) && (@:checkr _cs ?? throw "null pointer dereference")._sentEndStream : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8645"
            {
                var __select__ = true;
                var __c__0 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._peerClosed;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                _err = (null : go.Error);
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8651"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8652"
            _cs._abortStream(_err);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8653"
            if ((@:checkr _cs ?? throw "null pointer dereference")._sentHeaders) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8654"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _1 : true };
                    } catch(__exception__) {
                        { _0 : ({} : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _1 : false };
                    }, _se = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8655"
                        if (({
                            final __t__ = _se.cause;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }) != (({
                            final __t__ = go._internal.net.http.Http__http2errfrompeer._http2errFromPeer;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8656"
                            _cc._writeStreamReset((@:checkr _cs ?? throw "null pointer dereference").iD, _se.code, _err);
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8659"
                        _cc._writeStreamReset((@:checkr _cs ?? throw "null pointer dereference").iD, (8u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), _err);
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8662"
            (@:checkr _cs ?? throw "null pointer dereference")._bufPipe.closeWithError(_err);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8664"
            if (((@:checkr _cs ?? throw "null pointer dereference")._sentHeaders && !(@:checkr _cs ?? throw "null pointer dereference")._sentEndStream : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8665"
                _cc._writeStreamReset((@:checkr _cs ?? throw "null pointer dereference").iD, (0u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), (null : go.Error));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8667"
            (@:checkr _cs ?? throw "null pointer dereference")._bufPipe.closeWithError(go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8669"
        if ((@:checkr _cs ?? throw "null pointer dereference").iD != ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8670"
            _cc._forgetStreamID((@:checkr _cs ?? throw "null pointer dereference").iD);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8673"
        (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
        var _werr = ((@:checkr _cc ?? throw "null pointer dereference")._werr : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8675"
        (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8676"
        if (_werr != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8677"
            _cc.close();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8680"
        if ((@:checkr _cs ?? throw "null pointer dereference")._donec != null) (@:checkr _cs ?? throw "null pointer dereference")._donec.__close__();
    }
    @:keep
    @:tdfield
    static public function _encodeAndWriteHeaders( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
            var _ctx = ((@:checkr _cs ?? throw "null pointer dereference")._ctx : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8570"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8574"
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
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
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8576"
                                {
                                    final __ret__:go.Error = (@:checkr _cs ?? throw "null pointer dereference")._abortErr;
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
                            __c__1 = _ctx.done();
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8578"
                                {
                                    final __ret__:go.Error = _ctx.err();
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
                        if (__c__2 == null) {
                            __c__2 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                        };
                        __c__2 != null && __c__2.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__2.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8580"
                                {
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled;
                                };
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
__c__1.__reset__();
__c__2.__reset__();
            };
            var __tmp__ = go._internal.net.http.Http__http2commaseparatedtrailers._http2commaSeparatedTrailers(_req), _trailers:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8590"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8591"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            var _hasTrailers = (_trailers != ((go.Go.str() : go.GoString)) : Bool);
            var _contentLen = (go._internal.net.http.Http__http2actualcontentlength._http2actualContentLength(_req) : go.GoInt64);
            var _hasBody = (_contentLen != ((0i64 : go.GoInt64)) : Bool);
            var __tmp__ = _cc._encodeHeaders(_req, (@:checkr _cs ?? throw "null pointer dereference")._requestedGzip, _trailers?.__copy__(), _contentLen), _hdrs:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8597"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8598"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            var _endStream = (!_hasBody && !_hasTrailers : Bool);
            (@:checkr _cs ?? throw "null pointer dereference")._sentHeaders = true;
            _err = _cc._writeHeaders((@:checkr _cs ?? throw "null pointer dereference").iD, _endStream, ((@:checkr _cc ?? throw "null pointer dereference")._maxFrameSize : go.GoInt), _hdrs);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8605"
            go._internal.net.http.Http__http2tracewroteheaders._http2traceWroteHeaders((@:checkr _cs ?? throw "null pointer dereference")._trace);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8606"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _err;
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
    static public function _writeRequest( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _err = (null : go.Error);
        try {
            var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
            var _ctx = ((@:checkr _cs ?? throw "null pointer dereference")._ctx : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8425"
            {
                var _err = (go._internal.net.http.Http__http2checkconnheaders._http2checkConnHeaders(_req) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8426"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8432"
            if ((@:checkr _cc ?? throw "null pointer dereference")._reqHeaderMu == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8433"
                throw new go.AnyInterface(("RoundTrip on uninitialized ClientConn" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8435"
            {
                var __select__ = true;
                var __c__0 = (@:checkr _cc ?? throw "null pointer dereference")._reqHeaderMu;
var __c__1 = null;
var __c__2 = null;
                while (__select__) {
                    if ((@:checkr _cc ?? throw "null pointer dereference")._reqHeaderMu != null && __c__0.__isSend__(true)) {
                        __select__ = false;
                        {
                            __c__0.__send__(({  } : go._internal.net.http.Http_t__struct_0.T__struct_0));
                            {};
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8438"
                                return _err = go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled;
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
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8440"
                                return _err = _ctx.err();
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8443"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8444"
            if (({
                final value = (@:checkr _cc ?? throw "null pointer dereference")._idleTimer;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8445"
                (@:checkr _cc ?? throw "null pointer dereference")._idleTimer.stop();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8447"
            _cc._decrStreamReservationsLocked();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8448"
            {
                var _err = (_cc._awaitOpenSlotForStreamLocked(_cs) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8449"
                    (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8450"
                    (@:checkr _cc ?? throw "null pointer dereference")._reqHeaderMu.__get__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8451"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8453"
            _cc._addStreamLocked(_cs);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8454"
            if (go._internal.net.http.Http__http2isconnectioncloserequest._http2isConnectionCloseRequest(_req)) {
                (@:checkr _cc ?? throw "null pointer dereference")._doNotReuse = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8457"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8460"
            if ((((!(@:checkr _cc ?? throw "null pointer dereference")._t._disableCompression() && (@:checkr _req ?? throw "null pointer dereference").header.get(("Accept-Encoding" : go.GoString)) == ((go.Go.str() : go.GoString)) : Bool) && (@:checkr _req ?? throw "null pointer dereference").header.get(("Range" : go.GoString)) == ((go.Go.str() : go.GoString)) : Bool) && !(@:checkr _cs ?? throw "null pointer dereference")._isHead : Bool)) {
                (@:checkr _cs ?? throw "null pointer dereference")._requestedGzip = true;
            };
            var _continueTimeout = ((@:checkr _cc ?? throw "null pointer dereference")._t._expectContinueTimeout() : go._internal.time.Time_duration.Duration);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8480"
            if (_continueTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8481"
                if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_headervaluescontainstoken.headerValuesContainsToken(((@:checkr _req ?? throw "null pointer dereference").header[("Expect" : go.GoString)] ?? (null : go.Slice<go.GoString>)), ("100-continue" : go.GoString))) {
                    _continueTimeout = (0i64 : go._internal.time.Time_duration.Duration);
                } else {
                    (@:checkr _cs ?? throw "null pointer dereference")._on100 = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>((1 : go.GoInt).toBasic(), () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                };
            };
            _err = _cs._encodeAndWriteHeaders(_req);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8493"
            (@:checkr _cc ?? throw "null pointer dereference")._reqHeaderMu.__get__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8494"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8495"
                return _err;
            };
            var _hasBody = ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyContentLength != ((0i64 : go.GoInt64)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8499"
            if (!_hasBody) {
                (@:checkr _cs ?? throw "null pointer dereference")._sentEndStream = true;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8502"
                if (_continueTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8503"
                    go._internal.net.http.Http__http2tracewait100continue._http2traceWait100Continue((@:checkr _cs ?? throw "null pointer dereference")._trace);
                    var _timer = go._internal.time.Time_newtimer.newTimer(_continueTimeout);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8505"
                    {
                        var __select__ = true;
                        var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
var __c__4 = null;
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
                                        _err = (null : go.Error);
                                    };
                                };
                            } else if ({
                                if (__c__1 == null) {
                                    __c__1 = (@:checkr _cs ?? throw "null pointer dereference")._on100;
                                };
                                __c__1 != null && __c__1.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__1.__get__();
                                    {
                                        _err = (null : go.Error);
                                    };
                                };
                            } else if ({
                                if (__c__2 == null) {
                                    __c__2 = (@:checkr _cs ?? throw "null pointer dereference")._abort;
                                };
                                __c__2 != null && __c__2.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__2.__get__();
                                    {
                                        _err = (@:checkr _cs ?? throw "null pointer dereference")._abortErr;
                                    };
                                };
                            } else if ({
                                if (__c__3 == null) {
                                    __c__3 = _ctx.done();
                                };
                                __c__3 != null && __c__3.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__3.__get__();
                                    {
                                        _err = _ctx.err();
                                    };
                                };
                            } else if ({
                                if (__c__4 == null) {
                                    __c__4 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                                };
                                __c__4 != null && __c__4.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__4.__get__();
                                    {
                                        _err = go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled;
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
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8517"
                    _timer.stop();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8518"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8519"
                        go._internal.net.http.Http__http2tracewroterequest._http2traceWroteRequest((@:checkr _cs ?? throw "null pointer dereference")._trace, _err);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8520"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8524"
                {
                    _err = _cs._writeRequestBody(_req);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8525"
                        if (({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }) != (({
                            final __t__ = go._internal.net.http.Http__http2errstopreqbodywrite._http2errStopReqBodyWrite;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8526"
                            go._internal.net.http.Http__http2tracewroterequest._http2traceWroteRequest((@:checkr _cs ?? throw "null pointer dereference")._trace, _err);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8527"
                            return _err;
                        };
                    } else {
                        (@:checkr _cs ?? throw "null pointer dereference")._sentEndStream = true;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8534"
            go._internal.net.http.Http__http2tracewroterequest._http2traceWroteRequest((@:checkr _cs ?? throw "null pointer dereference")._trace, _err);
            var _respHeaderTimer:go.Chan<go._internal.time.Time_time.Time> = (null : go.Chan<go._internal.time.Time_time.Time>);
            var _respHeaderRecv:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8538"
            {
                var _d = (_cc._responseHeaderTimeout() : go._internal.time.Time_duration.Duration);
                if (_d != ((0i64 : go._internal.time.Time_duration.Duration))) {
                    var _timer = go._internal.time.Time_newtimer.newTimer(_d);
                    {
                        final __f__ = _timer.stop;
                        __deferstack__.unshift({ ran : false, f : () -> __f__() });
                    };
                    _respHeaderTimer = (@:checkr _timer ?? throw "null pointer dereference").c;
                    _respHeaderRecv = (@:checkr _cs ?? throw "null pointer dereference")._respHeaderRecv;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8547"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8548"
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
                                __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._peerClosed;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8550"
                                    {
                                        final __ret__:go.Error = _err = (null : go.Error);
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
                                __c__1 = _respHeaderTimer;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8552"
                                    {
                                        final __ret__:go.Error = _err = go._internal.net.http.Http__http2errtimeout._http2errTimeout;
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
                            if (__c__2 == null) {
                                __c__2 = _respHeaderRecv;
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    _respHeaderRecv = (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                                    _respHeaderTimer = (null : go.Chan<go._internal.time.Time_time.Time>);
                                };
                            };
                        } else if ({
                            if (__c__3 == null) {
                                __c__3 = (@:checkr _cs ?? throw "null pointer dereference")._abort;
                            };
                            __c__3 != null && __c__3.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__3.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8557"
                                    {
                                        final __ret__:go.Error = _err = (@:checkr _cs ?? throw "null pointer dereference")._abortErr;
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
                                __c__4 = _ctx.done();
                            };
                            __c__4 != null && __c__4.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__4.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8559"
                                    {
                                        final __ret__:go.Error = _err = _ctx.err();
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
                            if (__c__5 == null) {
                                __c__5 = (@:checkr _cs ?? throw "null pointer dereference")._reqCancel;
                            };
                            __c__5 != null && __c__5.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__5.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8561"
                                    {
                                        final __ret__:go.Error = _err = go._internal.net.http.Http__http2errrequestcanceled._http2errRequestCanceled;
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
                return _err;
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
                return _err;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _doRequest( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _req:go.Ref<go._internal.net.http.Http_request.Request>):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var _err = (_cs._writeRequest(_req) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8411"
        _cs._cleanupWriteRequest(_err);
    }
    @:keep
    @:tdfield
    static public function _closeReqBodyLocked( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7526"
        if ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7527"
            return;
        };
        (@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
        var _reqBodyClosed = (@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7531"
        go.Go.routine(() -> ({
            var a = function():Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7532"
                (@:checkr _cs ?? throw "null pointer dereference")._reqBody.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7533"
                if (_reqBodyClosed != null) _reqBodyClosed.__close__();
            };
            a();
        }));
    }
    @:keep
    @:tdfield
    static public function _abortRequestBodyWrite( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _cs ?? throw "null pointer dereference")._cc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7517"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7519"
            if ((((@:checkr _cs ?? throw "null pointer dereference")._reqBody != null) && ((@:checkr _cs ?? throw "null pointer dereference")._reqBodyClosed == null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7520"
                _cs._closeReqBodyLocked();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7521"
                (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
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
    static public function _abortStreamLocked( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _err:go.Error):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7501"
        (@:checkr _cs ?? throw "null pointer dereference")._abortOnce.do_(function():Void {
            (@:checkr _cs ?? throw "null pointer dereference")._abortErr = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7503"
            if ((@:checkr _cs ?? throw "null pointer dereference")._abort != null) (@:checkr _cs ?? throw "null pointer dereference")._abort.__close__();
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7505"
        if ((@:checkr _cs ?? throw "null pointer dereference")._reqBody != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7506"
            _cs._closeReqBodyLocked();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7509"
        if (({
            final value = (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._cond;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7511"
            (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._cond.broadcast();
        };
    }
    @:keep
    @:tdfield
    static public function _abortStream( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _err:go.Error):Void {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7495"
            (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7497"
            _cs._abortStreamLocked(_err);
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
    static public function _get1xxTraceFunc( _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):(go.GoInt, go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) -> go.Error {
        @:recv var _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> = _cs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7488"
        {
            var _fn = (go._internal.net.http.Http__http2got1xxfuncfortests._http2got1xxFuncForTests : (go.GoInt, go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) -> go.Error);
            if (_fn != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7489"
                return _fn;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7491"
        return go._internal.net.http.Http__http2tracegot1xxresponsefunc._http2traceGot1xxResponseFunc((@:checkr _cs ?? throw "null pointer dereference")._trace);
    }
}

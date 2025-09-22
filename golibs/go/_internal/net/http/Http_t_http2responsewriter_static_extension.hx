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
@:keep @:allow(go._internal.net.http.Http.T_http2responseWriter_asInterface) class T_http2responseWriter_static_extension {
    @:keep
    @:tdfield
    static public function push( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _target:go.GoString, _opts:go.Ref<go._internal.net.http.Http_pushoptions.PushOptions>):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _st = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._stream;
        var _sc = (@:checkr _st ?? throw "null pointer dereference")._sc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6846"
        (@:checkr _sc ?? throw "null pointer dereference")._serveG._checkNotOn();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6850"
        if (_st._isPushed()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6851"
            return go._internal.net.http.Http__http2errrecursivepush._http2ErrRecursivePush;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6854"
        if (({
            final value = _opts;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _opts = (go.Go.setRef(({} : go._internal.net.http.Http_pushoptions.PushOptions), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_pushoptionsdotpushoptions.__type__godot_internaldotnetdothttpdotHttp_pushoptionsdotPushOptions })) : go.Ref<go._internal.net.http.Http_pushoptions.PushOptions>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6859"
        if ((@:checkr _opts ?? throw "null pointer dereference").method == ((go.Go.str() : go.GoString))) {
            (@:checkr _opts ?? throw "null pointer dereference").method = ("GET" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6862"
        if ((@:checkr _opts ?? throw "null pointer dereference").header == null) {
            (@:checkr _opts ?? throw "null pointer dereference").header = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
        };
        var _wantScheme = (("http" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6866"
        if (({
            final value = (@:checkr (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").tLS;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            _wantScheme = ("https" : go.GoString);
        };
        var __tmp__ = go._internal.net.url.Url_parse.parse(_target?.__copy__()), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6872"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6873"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6875"
        if ((@:checkr _u ?? throw "null pointer dereference").scheme == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6876"
            if (!go._internal.strings.Strings_hasprefix.hasPrefix(_target?.__copy__(), ("/" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6877"
                return go._internal.fmt.Fmt_errorf.errorf(("target must be an absolute URL or an absolute path: %q" : go.GoString), new go.AnyInterface(_target, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
            (@:checkr _u ?? throw "null pointer dereference").scheme = _wantScheme?.__copy__();
            (@:checkr _u ?? throw "null pointer dereference").host = (@:checkr (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").host?.__copy__();
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6882"
            if ((@:checkr _u ?? throw "null pointer dereference").scheme != (_wantScheme)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6883"
                return go._internal.fmt.Fmt_errorf.errorf(("cannot push URL with scheme %q from request with scheme %q" : go.GoString), new go.AnyInterface((@:checkr _u ?? throw "null pointer dereference").scheme, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_wantScheme, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6885"
            if ((@:checkr _u ?? throw "null pointer dereference").host == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6886"
                return go._internal.errors.Errors_new_.new_(("URL must have a host" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6889"
        if ((@:checkr _opts ?? throw "null pointer dereference").header != null) for (_k => _ in (@:checkr _opts ?? throw "null pointer dereference").header) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6890"
            if (go._internal.strings.Strings_hasprefix.hasPrefix(_k?.__copy__(), (":" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6891"
                return go._internal.fmt.Fmt_errorf.errorf(("promised request headers cannot include pseudo header %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6897"
            if ((((((go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("content-length" : go.GoString)) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("content-encoding" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("trailer" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("te" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("expect" : go.GoString)) : Bool) || go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_k?.__copy__(), ("host" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6903"
                return go._internal.fmt.Fmt_errorf.errorf(("promised request headers cannot include %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6906"
        {
            var _err = (go._internal.net.http.Http__http2checkvalidhttp2requestheaders._http2checkValidHTTP2RequestHeaders((@:checkr _opts ?? throw "null pointer dereference").header) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6907"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6913"
        if ((((@:checkr _opts ?? throw "null pointer dereference").method != ("GET" : go.GoString)) && ((@:checkr _opts ?? throw "null pointer dereference").method != ("HEAD" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6914"
            return go._internal.fmt.Fmt_errorf.errorf(("method %q must be GET or HEAD" : go.GoString), new go.AnyInterface((@:checkr _opts ?? throw "null pointer dereference").method, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        };
        var _msg = (go.Go.setRef(({ _parent : _st, _method : (@:checkr _opts ?? throw "null pointer dereference").method?.__copy__(), _url : _u, _header : go._internal.net.http.Http__http2cloneheader._http2cloneHeader((@:checkr _opts ?? throw "null pointer dereference").header), _done : (go.Go.typeAssert(go._internal.net.http.Http__http2errchanpool._http2errChanPool.get(), go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Chan<go.Error>) } : go._internal.net.http.Http_t_http2startpushrequest.T_http2startPushRequest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2startpushrequestdott_http2startpushrequest.__type__godot_internaldotnetdothttpdotHttp_t_http2startpushrequestdotT_http2startPushRequest })) : go.Ref<go._internal.net.http.Http_t_http2startpushrequest.T_http2startPushRequest>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6925"
        {
            var __select__ = true;
            var __c__0 = null;
var __c__1 = null;
var __c__2 = (@:checkr _sc ?? throw "null pointer dereference")._serveMsgCh;
            while (__select__) {
                if ({
                    if (__c__0 == null) {
                        __c__0 = (@:checkr _sc ?? throw "null pointer dereference")._doneServing;
                    };
                    __c__0 != null && __c__0.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__0.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6927"
                            return go._internal.net.http.Http__http2errclientdisconnected._http2errClientDisconnected;
                        };
                    };
                } else if ({
                    if (__c__1 == null) {
                        __c__1 = (@:checkr _st ?? throw "null pointer dereference")._cw;
                    };
                    __c__1 != null && __c__1.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__1.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6929"
                            return go._internal.net.http.Http__http2errstreamclosed._http2errStreamClosed;
                        };
                    };
                } else if ((@:checkr _sc ?? throw "null pointer dereference")._serveMsgCh != null && __c__2.__isSend__(true)) {
                    __select__ = false;
                    {
                        __c__2.__send__(new go.AnyInterface(go.Go.asInterface(_msg, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2startpushrequestdott_http2startpushrequest.__type__godot_internaldotnetdothttpdotHttp_t_http2startpushrequestdotT_http2startPushRequest), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2startpushrequestdott_http2startpushrequest.__type__godot_internaldotnetdothttpdotHttp_t_http2startpushrequestdotT_http2startPushRequest }))));
                        {};
                    };
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
__c__1.__reset__();
__c__2.__reset__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6933"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _sc ?? throw "null pointer dereference")._doneServing;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6935"
                                return go._internal.net.http.Http__http2errclientdisconnected._http2errClientDisconnected;
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = (@:checkr _st ?? throw "null pointer dereference")._cw;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6937"
                                return go._internal.net.http.Http__http2errstreamclosed._http2errStreamClosed;
                            };
                        };
                    } else if ({
                        if (__c__2 == null) {
                            __c__2 = (@:checkr _msg ?? throw "null pointer dereference")._done;
                        };
                        __c__2 != null && __c__2.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _err = __c__2.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6939"
                                go._internal.net.http.Http__http2errchanpool._http2errChanPool.put(new go.AnyInterface((@:checkr _msg ?? throw "null pointer dereference")._done, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }))));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6940"
                                return _err;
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
    }
    @:keep
    @:tdfield
    static public function _handlerDone( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _rws = (@:checkr _w ?? throw "null pointer dereference")._rws;
        var _dirty = ((@:checkr _rws ?? throw "null pointer dereference")._dirty : Bool);
        (@:checkr _rws ?? throw "null pointer dereference")._handlerDone = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6822"
        _w.flush();
        (@:checkr _w ?? throw "null pointer dereference")._rws = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6824"
        if (!_dirty) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6831"
            go._internal.net.http.Http__http2responsewriterstatepool._http2responseWriterStatePool.put(new go.AnyInterface(go.Go.asInterface(_rws, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2responsewriterstatedott_http2responsewriterstate.__type__godot_internaldotnetdothttpdotHttp_t_http2responsewriterstatedotT_http2responseWriterState), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2responsewriterstatedott_http2responsewriterstate.__type__godot_internaldotnetdothttpdotHttp_t_http2responsewriterstatedotT_http2responseWriterState }))));
        };
    }
    @:keep
    @:tdfield
    static public function _write( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _lenData:go.GoInt, _dataB:go.Slice<go.GoUInt8>, _dataS:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _rws = (@:checkr _w ?? throw "null pointer dereference")._rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6796"
        if (({
            final value = _rws;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6797"
            throw new go.AnyInterface(("Write called after Handler finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6799"
        if (!(@:checkr _rws ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6800"
            _w.writeHeader((200 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6802"
        if (!go._internal.net.http.Http__http2bodyallowedforstatus._http2bodyAllowedForStatus((@:checkr _rws ?? throw "null pointer dereference")._status)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6803"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http_errbodynotallowed.errBodyNotAllowed };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _rws ?? throw "null pointer dereference")._wroteBytes = ((@:checkr _rws ?? throw "null pointer dereference")._wroteBytes + (((_dataB.length : go.GoInt64) + (_dataS.length : go.GoInt64) : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6806"
        if ((((@:checkr _rws ?? throw "null pointer dereference")._sentContentLen != (0i64 : go.GoInt64)) && ((@:checkr _rws ?? throw "null pointer dereference")._wroteBytes > (@:checkr _rws ?? throw "null pointer dereference")._sentContentLen : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6808"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("http2: handler wrote more than declared Content-Length" : go.GoString)) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6811"
        if (_dataB != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6812"
            return (@:checkr _rws ?? throw "null pointer dereference")._bw.write(_dataB);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6814"
            return (@:checkr _rws ?? throw "null pointer dereference")._bw.writeString(_dataS?.__copy__());
        };
    }
    @:keep
    @:tdfield
    static public function writeString( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6790"
        return _w._write((_s.length), (null : go.Slice<go.GoUInt8>), _s?.__copy__());
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6786"
        return _w._write((_p.length), _p, (go.Go.str() : go.GoString)?.__copy__());
    }
    @:keep
    @:tdfield
    static public function writeHeader( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _code:go.GoInt):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _rws = (@:checkr _w ?? throw "null pointer dereference")._rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6722"
        if (({
            final value = _rws;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6723"
            throw new go.AnyInterface(("WriteHeader called after Handler finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6725"
        _rws._writeHeader(_code);
    }
    @:keep
    @:tdfield
    static public function header( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>):go._internal.net.http.Http_header.Header {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _rws = (@:checkr _w ?? throw "null pointer dereference")._rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6694"
        if (({
            final value = _rws;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6695"
            throw new go.AnyInterface(("Header called after Handler finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6697"
        if ((@:checkr _rws ?? throw "null pointer dereference")._handlerHeader == null) {
            (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6700"
        return (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader;
    }
    @:keep
    @:tdfield
    static public function closeNotify( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>):go.Chan<Bool> {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _rws = (@:checkr _w ?? throw "null pointer dereference")._rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6674"
        if (({
            final value = _rws;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6675"
            throw new go.AnyInterface(("CloseNotify called after Handler finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6677"
        (@:checkr _rws ?? throw "null pointer dereference")._closeNotifierMu.lock();
        var _ch = (@:checkr _rws ?? throw "null pointer dereference")._closeNotifierCh;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6679"
        if (_ch == null) {
            _ch = (new go.Chan<Bool>((1 : go.GoInt).toBasic(), () -> false) : go.Chan<Bool>);
            (@:checkr _rws ?? throw "null pointer dereference")._closeNotifierCh = _ch;
            var _cw = ((@:checkr (@:checkr _rws ?? throw "null pointer dereference")._stream ?? throw "null pointer dereference")._cw : go._internal.net.http.Http_t_http2closewaiter.T_http2closeWaiter);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6683"
            go.Go.routine(() -> ({
                var a = function():Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6684"
                    _cw.wait_();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6685"
                    _ch.__send__(true);
                };
                a();
            }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6688"
        (@:checkr _rws ?? throw "null pointer dereference")._closeNotifierMu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6689"
        return _ch;
    }
    @:keep
    @:tdfield
    static public function flushError( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _rws = (@:checkr _w ?? throw "null pointer dereference")._rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6649"
        if (({
            final value = _rws;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6650"
            throw new go.AnyInterface(("Header called after Handler finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6653"
        if (((@:checkr _rws ?? throw "null pointer dereference")._bw.buffered() > (0 : go.GoInt) : Bool)) {
            _err = (@:checkr _rws ?? throw "null pointer dereference")._bw.flush();
        } else {
            {
                var __tmp__ = (new go._internal.net.http.Http_t_http2chunkwriter.T_http2chunkWriter(_rws) : go._internal.net.http.Http_t_http2chunkwriter.T_http2chunkWriter).write((null : go.Slice<go.GoUInt8>));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6661"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6662"
                {
                    var __select__ = true;
                    var __c__0 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = (@:checkr (@:checkr _rws ?? throw "null pointer dereference")._stream ?? throw "null pointer dereference")._cw;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    _err = (@:checkr (@:checkr _rws ?? throw "null pointer dereference")._stream ?? throw "null pointer dereference")._closeErr;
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
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6669"
        return _err;
    }
    @:keep
    @:tdfield
    static public function flush( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6644"
        _w.flushError();
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _deadline:go._internal.time.Time_time.Time):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _st = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._stream;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6619"
        if ((!_deadline.isZero() && _deadline.before(go._internal.time.Time_now.now()?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6622"
            _st._onWriteTimeout();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6623"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6625"
        (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._conn._sendServeMsg(new go.AnyInterface(function(_sc:go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6626"
            if (({
                final value = (@:checkr _st ?? throw "null pointer dereference")._writeDeadline;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6627"
                if (!(@:checkr _st ?? throw "null pointer dereference")._writeDeadline.stop()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6629"
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6632"
            if (_deadline.isZero()) {
                (@:checkr _st ?? throw "null pointer dereference")._writeDeadline = null;
            } else if (({
                final value = (@:checkr _st ?? throw "null pointer dereference")._writeDeadline;
                (value == null || (value : Dynamic).__nil__);
            })) {
                (@:checkr _st ?? throw "null pointer dereference")._writeDeadline = go._internal.time.Time_afterfunc.afterFunc(_deadline.sub(go._internal.time.Time_now.now()?.__copy__()), _st._onWriteTimeout);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6637"
                (@:checkr _st ?? throw "null pointer dereference")._writeDeadline.reset(_deadline.sub(go._internal.time.Time_now.now()?.__copy__()));
            };
        }, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverconndott_http2serverconn.__type__godot_internaldotnetdothttpdotHttp_t_http2serverconndotT_http2serverConn })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6640"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter>, _deadline:go._internal.time.Time_time.Time):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2responsewriter.T_http2responseWriter> = _w;
        var _st = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._stream;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6593"
        if ((!_deadline.isZero() && _deadline.before(go._internal.time.Time_now.now()?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6596"
            _st._onReadTimeout();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6597"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6599"
        (@:checkr (@:checkr _w ?? throw "null pointer dereference")._rws ?? throw "null pointer dereference")._conn._sendServeMsg(new go.AnyInterface(function(_sc:go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6600"
            if (({
                final value = (@:checkr _st ?? throw "null pointer dereference")._readDeadline;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6601"
                if (!(@:checkr _st ?? throw "null pointer dereference")._readDeadline.stop()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6603"
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6606"
            if (_deadline.isZero()) {
                (@:checkr _st ?? throw "null pointer dereference")._readDeadline = null;
            } else if (({
                final value = (@:checkr _st ?? throw "null pointer dereference")._readDeadline;
                (value == null || (value : Dynamic).__nil__);
            })) {
                (@:checkr _st ?? throw "null pointer dereference")._readDeadline = go._internal.time.Time_afterfunc.afterFunc(_deadline.sub(go._internal.time.Time_now.now()?.__copy__()), _st._onReadTimeout);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6611"
                (@:checkr _st ?? throw "null pointer dereference")._readDeadline.reset(_deadline.sub(go._internal.time.Time_now.now()?.__copy__()));
            };
        }, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverconndott_http2serverconn.__type__godot_internaldotnetdothttpdotHttp_t_http2serverconndotT_http2serverConn })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6614"
        return (null : go.Error);
    }
}

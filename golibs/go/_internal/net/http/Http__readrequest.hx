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
function _readRequest(_b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _req = (null : go.Ref<go._internal.net.http.Http_request.Request>), _err = (null : go.Error);
        try {
            var _tp = go._internal.net.http.Http__newtextprotoreader._newTextprotoReader(_b);
            {
                var _a0 = _tp;
                final __f__ = go._internal.net.http.Http__puttextprotoreader._putTextprotoReader;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            _req = (go.Go.setRef(({} : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
            var _s:go.GoString = ("" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1041"
            {
                {
                    var __tmp__ = _tp.readLine();
                    _s = @:tmpset0 __tmp__._0?.__copy__();
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1042"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _req = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _req = __ret__._0;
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
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1045"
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
                            _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                        };
                    };
                    a();
                }) });
            };
            var _ok:Bool = false;
            {
                var __tmp__ = go._internal.net.http.Http__parserequestline._parseRequestLine(_s?.__copy__());
                (@:checkr _req ?? throw "null pointer dereference").method = @:tmpset0 __tmp__._0?.__copy__();
                (@:checkr _req ?? throw "null pointer dereference").requestURI = @:tmpset0 __tmp__._1?.__copy__();
                (@:checkr _req ?? throw "null pointer dereference").proto = @:tmpset0 __tmp__._2?.__copy__();
                _ok = @:tmpset0 __tmp__._3;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1052"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1053"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("malformed HTTP request" : go.GoString), _s?.__copy__()) };
                        _req = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _req = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1055"
            if (!go._internal.net.http.Http__validmethod._validMethod((@:checkr _req ?? throw "null pointer dereference").method?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1056"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("invalid method" : go.GoString), (@:checkr _req ?? throw "null pointer dereference").method?.__copy__()) };
                        _req = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _req = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _rawurl = ((@:checkr _req ?? throw "null pointer dereference").requestURI?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1059"
            {
                {
                    var __tmp__ = go._internal.net.http.Http_parsehttpversion.parseHTTPVersion((@:checkr _req ?? throw "null pointer dereference").proto?.__copy__());
                    (@:checkr _req ?? throw "null pointer dereference").protoMajor = @:tmpset0 __tmp__._0;
                    (@:checkr _req ?? throw "null pointer dereference").protoMinor = @:tmpset0 __tmp__._1;
                    _ok = @:tmpset0 __tmp__._2;
                };
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1060"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("malformed HTTP version" : go.GoString), (@:checkr _req ?? throw "null pointer dereference").proto?.__copy__()) };
                            _req = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _req = __ret__._0;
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
            var _justAuthority = (((@:checkr _req ?? throw "null pointer dereference").method == ("CONNECT" : go.GoString)) && !go._internal.strings.Strings_hasprefix.hasPrefix(_rawurl?.__copy__(), ("/" : go.GoString)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1073"
            if (_justAuthority) {
                _rawurl = (("http://" : go.GoString) + _rawurl?.__copy__() : go.GoString)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1077"
            {
                {
                    var __tmp__ = go._internal.net.url.Url_parserequesturi.parseRequestURI(_rawurl?.__copy__());
                    (@:checkr _req ?? throw "null pointer dereference").uRL = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1078"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _req = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _req = __ret__._0;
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1081"
            if (_justAuthority) {
                (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme = (go.Go.str() : go.GoString)?.__copy__();
            };
            var __tmp__ = _tp.readMIMEHeader(), _mimeHeader:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1088"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1089"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                        _req = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _req = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            (@:checkr _req ?? throw "null pointer dereference").header = (_mimeHeader : go._internal.net.http.Http_header.Header);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1092"
            if (((((@:checkr _req ?? throw "null pointer dereference").header[("Host" : go.GoString)] ?? (null : go.Slice<go.GoString>)).length) > (1 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1093"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("too many Host headers" : go.GoString)) };
                        _req = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _req = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            (@:checkr _req ?? throw "null pointer dereference").host = (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1104"
            if ((@:checkr _req ?? throw "null pointer dereference").host == ((go.Go.str() : go.GoString))) {
                (@:checkr _req ?? throw "null pointer dereference").host = (@:checkr _req ?? throw "null pointer dereference").header._get(("Host" : go.GoString))?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1108"
            go._internal.net.http.Http__fixpragmacachecontrol._fixPragmaCacheControl((@:checkr _req ?? throw "null pointer dereference").header);
            (@:checkr _req ?? throw "null pointer dereference").close = go._internal.net.http.Http__shouldclose._shouldClose((@:checkr _req ?? throw "null pointer dereference").protoMajor, (@:checkr _req ?? throw "null pointer dereference").protoMinor, (@:checkr _req ?? throw "null pointer dereference").header, false);
            _err = go._internal.net.http.Http__readtransfer._readTransfer(new go.AnyInterface(go.Go.asInterface(_req, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }))), _b);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1113"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1114"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                        _req = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _req = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1117"
            if (_req._isH2Upgrade()) {
                (@:checkr _req ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
                (@:checkr _req ?? throw "null pointer dereference").close = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1127"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } = { _0 : _req, _1 : (null : go.Error) };
                    _req = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
                _req = __ret__._0;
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
                return { _0 : _req, _1 : _err };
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
                return { _0 : _req, _1 : _err };
            };
        };
    }

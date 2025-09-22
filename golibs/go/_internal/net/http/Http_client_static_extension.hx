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
@:keep @:allow(go._internal.net.http.Http.Client_asInterface) class Client_static_extension {
    @:keep
    @:tdfield
    static public function closeIdleConnections( _c:go.Ref<go._internal.net.http.Http_client.Client>):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L947"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _c._transport();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_closeidleconnections___localname___closeidler_31464dott_closeidleconnections___localname___closeidler_31464.__type__godot_internaldotnetdothttpdotHttp_t_closeidleconnections___localname___closeidler_31464dotT_closeIdleConnections___localname___closeIdler_31464) : go._internal.net.http.Http_t_closeidleconnections___localname___closeidler_31464.T_closeIdleConnections___localname___closeIdler_31464), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.http.Http_t_closeidleconnections___localname___closeidler_31464.T_closeIdleConnections___localname___closeIdler_31464), _1 : false };
            }, _tr = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L948"
                _tr.closeIdleConnections();
            };
        };
    }
    @:keep
    @:tdfield
    static public function head( _c:go.Ref<go._internal.net.http.Http_client.Client>, _url:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        var __tmp__ = go._internal.net.http.Http_newrequest.newRequest(("HEAD" : go.GoString), _url?.__copy__(), (null : go._internal.io.Io_reader.Reader)), _req:go.Ref<go._internal.net.http.Http_request.Request> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L930"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L931"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                _resp = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L933"
        return ({
            @:explicitConversion final __tmp__ = _c.do_(_req);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function postForm( _c:go.Ref<go._internal.net.http.Http_client.Client>, _url:go.GoString, _data:go._internal.net.url.Url_values.Values):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L895"
        return ({
            @:explicitConversion final __tmp__ = _c.post(_url?.__copy__(), ("application/x-www-form-urlencoded" : go.GoString), go.Go.asInterface(go._internal.strings.Strings_newreader.newReader(_data.encode()?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function post( _c:go.Ref<go._internal.net.http.Http_client.Client>, _url:go.GoString, _contentType:go.GoString, _body:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        var __tmp__ = go._internal.net.http.Http_newrequest.newRequest(("POST" : go.GoString), _url?.__copy__(), _body), _req:go.Ref<go._internal.net.http.Http_request.Request> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L853"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L854"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                _resp = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L856"
        (@:checkr _req ?? throw "null pointer dereference").header.set(("Content-Type" : go.GoString), _contentType?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L857"
        return ({
            @:explicitConversion final __tmp__ = _c.do_(_req);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function _makeHeadersCopier( _c:go.Ref<go._internal.net.http.Http_client.Client>, _ireq:go.Ref<go._internal.net.http.Http_request.Request>):go.Ref<go._internal.net.http.Http_request.Request> -> Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _ireqhdr = go._internal.net.http.Http__cloneormakeheader._cloneOrMakeHeader((@:checkr _ireq ?? throw "null pointer dereference").header), _icookies:go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>> = (null : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L756"
        if ((((@:checkr _c ?? throw "null pointer dereference").jar != null) && ((@:checkr _ireq ?? throw "null pointer dereference").header.get(("Cookie" : go.GoString)) != (go.Go.str() : go.GoString)) : Bool)) {
            _icookies = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>>) : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L758"
            if (_ireq.cookies() != null) for (__12 => _c in _ireq.cookies()) {
                _icookies[(@:checkr _c ?? throw "null pointer dereference").name] = ((_icookies[(@:checkr _c ?? throw "null pointer dereference").name] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>)).__append__(_c) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
            };
        };
        var _preq = _ireq;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L764"
        return function(_req:go.Ref<go._internal.net.http.Http_request.Request>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L776"
            if ((((@:checkr _c ?? throw "null pointer dereference").jar != null) && (_icookies != null) : Bool)) {
                var _changed:Bool = false;
                var _resp = (@:checkr _req ?? throw "null pointer dereference").response;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L779"
                if (_resp.cookies() != null) for (__12 => _c in _resp.cookies()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L780"
                    {
                        var __tmp__ = (_icookies != null && _icookies.__exists__((@:checkr _c ?? throw "null pointer dereference").name?.__copy__()) ? { _0 : _icookies[(@:checkr _c ?? throw "null pointer dereference").name?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>), _1 : false }), __13:go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> = __tmp__._0, _ok:Bool = __tmp__._1;
                        if (_ok) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L781"
                            if (_icookies != null) _icookies.__remove__((@:checkr _c ?? throw "null pointer dereference").name);
                            _changed = true;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L785"
                if (_changed) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L786"
                    _ireqhdr.del(("Cookie" : go.GoString));
                    var _ss:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L788"
                    if (_icookies != null) for (__13 => _cs in _icookies) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L789"
                        if (_cs != null) for (__14 => _c in _cs) {
                            _ss = (_ss.__append__((((@:checkr _c ?? throw "null pointer dereference").name + ("=" : go.GoString)?.__copy__() : go.GoString) + (@:checkr _c ?? throw "null pointer dereference").value?.__copy__() : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L793"
                    go._internal.sort.Sort_strings.strings(_ss);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L794"
                    _ireqhdr.set(("Cookie" : go.GoString), go._internal.strings.Strings_join.join(_ss, ("; " : go.GoString))?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L800"
            if (_ireqhdr != null) for (_k => _vv in _ireqhdr) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L801"
                if (go._internal.net.http.Http__shouldcopyheaderonredirect._shouldCopyHeaderOnRedirect(_k?.__copy__(), (@:checkr _preq ?? throw "null pointer dereference").uRL, (@:checkr _req ?? throw "null pointer dereference").uRL)) {
                    (@:checkr _req ?? throw "null pointer dereference").header[_k] = _vv;
                };
            };
            _preq = _req;
        };
    }
    @:keep
    @:tdfield
    static public function _do( _c:go.Ref<go._internal.net.http.Http_client.Client>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _retres = (null : go.Ref<go._internal.net.http.Http_response.Response>), _reterr = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L596"
            if (go._internal.net.http.Http__testhookclientdoresult._testHookClientDoResult != null) {
                {
                    __deferstack__.unshift({ ran : false, f : () -> ({
                        var a = function():Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L597"
                            go._internal.net.http.Http__testhookclientdoresult._testHookClientDoResult(_retres, _reterr);
                        };
                        a();
                    }) });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L599"
            if (({
                final value = (@:checkr _req ?? throw "null pointer dereference").uRL;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L600"
                _req._closeBody();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L601"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : go._internal.net.http.Http__urlerrorop._urlErrorOp((@:checkr _req ?? throw "null pointer dereference").method?.__copy__())?.__copy__(), err : go._internal.errors.Errors_new_.new_(("http: nil Request.URL" : go.GoString)) } : go._internal.net.url.Url_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) : go.Ref<go._internal.net.url.Url_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) };
                        _retres = __tmp__._0;
                        _reterr = __tmp__._1;
                        __tmp__;
                    };
                    _retres = __ret__._0;
                    _reterr = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _deadline = _c._deadline()?.__copy__(), _reqs:go.Slice<go.Ref<go._internal.net.http.Http_request.Request>> = (null : go.Slice<go.Ref<go._internal.net.http.Http_request.Request>>), _resp:go.Ref<go._internal.net.http.Http_response.Response> = (null : go.Ref<go._internal.net.http.Http_response.Response>), _copyHeaders = _c._makeHeadersCopier(_req), _reqBodyClosed = false, _redirectMethod:go.GoString = ("" : go.GoString), _includeBody:Bool = false;
            var _uerr = (function(_err:go.Error):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L620"
                if (!_reqBodyClosed) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L621"
                    _req._closeBody();
                };
                var _urlStr:go.GoString = ("" : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L624"
                if ((({
                    final value = _resp;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ({
                    final value = (@:checkr _resp ?? throw "null pointer dereference").request;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) : Bool)) {
                    _urlStr = go._internal.net.http.Http__strippassword._stripPassword((@:checkr (@:checkr _resp ?? throw "null pointer dereference").request ?? throw "null pointer dereference").uRL)?.__copy__();
                } else {
                    _urlStr = go._internal.net.http.Http__strippassword._stripPassword((@:checkr _req ?? throw "null pointer dereference").uRL)?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L629"
                return go.Go.asInterface((go.Go.setRef(({ op : go._internal.net.http.Http__urlerrorop._urlErrorOp((@:checkr _reqs[(0 : go.GoInt)] ?? throw "null pointer dereference").method?.__copy__())?.__copy__(), uRL : _urlStr?.__copy__(), err : _err } : go._internal.net.url.Url_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) : go.Ref<go._internal.net.url.Url_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError }));
            } : go.Error -> go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L635"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L638"
                if (((_reqs.length) > (0 : go.GoInt) : Bool)) {
                    var _loc = ((@:checkr _resp ?? throw "null pointer dereference").header.get(("Location" : go.GoString))?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L640"
                    if (_loc == ((go.Go.str() : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L644"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : _resp, _1 : (null : go.Error) };
                                _retres = __tmp__._0;
                                _reterr = __tmp__._1;
                                __tmp__;
                            };
                            _retres = __ret__._0;
                            _reterr = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    var __tmp__ = (@:checkr _req ?? throw "null pointer dereference").uRL.parse(_loc?.__copy__()), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L647"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L648"
                        _resp._closeBody();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L649"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _uerr(go._internal.fmt.Fmt_errorf.errorf(("failed to parse Location header %q: %v" : go.GoString), new go.AnyInterface(_loc, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
                                    final __t__ = _err;
                                    if (__t__ == null) {
                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                    } else {
                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                    };
                                }))) };
                                _retres = __tmp__._0;
                                _reterr = __tmp__._1;
                                __tmp__;
                            };
                            _retres = __ret__._0;
                            _reterr = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    var _host = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L652"
                    if ((((@:checkr _req ?? throw "null pointer dereference").host != (go.Go.str() : go.GoString)) && ((@:checkr _req ?? throw "null pointer dereference").host != (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L656"
                        {
                            var __tmp__ = go._internal.net.url.Url_parse.parse(_loc?.__copy__()), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, __12:go.Error = __tmp__._1;
                            if ((({
                                final value = _u;
                                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                            }) && !_u.isAbs() : Bool)) {
                                _host = (@:checkr _req ?? throw "null pointer dereference").host?.__copy__();
                            };
                        };
                    };
                    var _ireq = _reqs[(0 : go.GoInt)];
                    _req = (go.Go.setRef(({ method : _redirectMethod?.__copy__(), response : _resp, uRL : _u, header : (({
                        final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                        x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                        {};
                        x;
                    } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header), host : _host?.__copy__(), cancel : (@:checkr _ireq ?? throw "null pointer dereference").cancel, _ctx : (@:checkr _ireq ?? throw "null pointer dereference")._ctx } : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L670"
                    if ((_includeBody && ((@:checkr _ireq ?? throw "null pointer dereference").getBody != null) : Bool)) {
                        {
                            var __tmp__ = (@:checkr _ireq ?? throw "null pointer dereference").getBody();
                            (@:checkr _req ?? throw "null pointer dereference").body = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L672"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L673"
                            _resp._closeBody();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L674"
                            {
                                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _uerr(_err) };
                                    _retres = __tmp__._0;
                                    _reterr = __tmp__._1;
                                    __tmp__;
                                };
                                _retres = __ret__._0;
                                _reterr = __ret__._1;
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                        (@:checkr _req ?? throw "null pointer dereference").contentLength = (@:checkr _ireq ?? throw "null pointer dereference").contentLength;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L683"
                    _copyHeaders(_req);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L687"
                    {
                        var _ref = (go._internal.net.http.Http__refererforurl._refererForURL((@:checkr _reqs[((_reqs.length) - (1 : go.GoInt) : go.GoInt)] ?? throw "null pointer dereference").uRL, (@:checkr _req ?? throw "null pointer dereference").uRL, (@:checkr _req ?? throw "null pointer dereference").header.get(("Referer" : go.GoString))?.__copy__())?.__copy__() : go.GoString);
                        if (_ref != ((go.Go.str() : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L688"
                            (@:checkr _req ?? throw "null pointer dereference").header.set(("Referer" : go.GoString), _ref?.__copy__());
                        };
                    };
                    _err = _c._checkRedirect(_req, _reqs);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L695"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.net.http.Http_erruselastresponse.errUseLastResponse;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L696"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : _resp, _1 : (null : go.Error) };
                                _retres = __tmp__._0;
                                _reterr = __tmp__._1;
                                __tmp__;
                            };
                            _retres = __ret__._0;
                            _reterr = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    {};
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L705"
                    if ((((@:checkr _resp ?? throw "null pointer dereference").contentLength == (-1i64 : go.GoInt64)) || ((@:checkr _resp ?? throw "null pointer dereference").contentLength <= (2048i64 : go.GoInt64) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L706"
                        go._internal.io.Io_copyn.copyN(go._internal.io.Io_discard.discard, (@:checkr _resp ?? throw "null pointer dereference").body, (2048i64 : go.GoInt64));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L708"
                    (@:checkr _resp ?? throw "null pointer dereference").body.close();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L710"
                    if (_err != null) {
                        var _ue = (_uerr(_err) : go.Error);
                        (@:checkr (go.Go.typeAssert(({
                            final __t__ = _ue;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) : go.Ref<go._internal.net.url.Url_error.Error>) ?? throw "null pointer dereference").uRL = _loc?.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L717"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : _resp, _1 : _ue };
                                _retres = __tmp__._0;
                                _reterr = __tmp__._1;
                                __tmp__;
                            };
                            _retres = __ret__._0;
                            _reterr = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
                _reqs = (_reqs.__append__(_req) : go.Slice<go.Ref<go._internal.net.http.Http_request.Request>>);
                var _err:go.Error = (null : go.Error);
                var _didTimeout:() -> Bool = null;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L724"
                {
                    {
                        var __tmp__ = _c._send(_req, _deadline?.__copy__());
                        _resp = @:tmpset0 __tmp__._0;
                        _didTimeout = @:tmpset0 __tmp__._1;
                        _err = @:tmpset0 __tmp__._2;
                    };
                    if (_err != null) {
                        _reqBodyClosed = true;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L727"
                        if ((!_deadline.isZero() && _didTimeout() : Bool)) {
                            _err = go.Go.asInterface((go.Go.setRef(({ _err : (_err.error() + (" (Client.Timeout exceeded while awaiting headers)" : go.GoString)?.__copy__() : go.GoString)?.__copy__(), _timeout : true } : go._internal.net.http.Http_t_httperror.T_httpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_httperrordott_httperror.__type__godot_internaldotnetdothttpdotHttp_t_httperrordotT_httpError })) : go.Ref<go._internal.net.http.Http_t_httperror.T_httpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_httperrordott_httperror.__type__godot_internaldotnetdothttpdotHttp_t_httperrordotT_httpError }));
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L733"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _uerr(_err) };
                                _retres = __tmp__._0;
                                _reterr = __tmp__._1;
                                __tmp__;
                            };
                            _retres = __ret__._0;
                            _reterr = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
                var _shouldRedirect:Bool = false;
                {
                    var __tmp__ = go._internal.net.http.Http__redirectbehavior._redirectBehavior((@:checkr _req ?? throw "null pointer dereference").method?.__copy__(), _resp, _reqs[(0 : go.GoInt)]);
                    _redirectMethod = @:tmpset0 __tmp__._0?.__copy__();
                    _shouldRedirect = @:tmpset0 __tmp__._1;
                    _includeBody = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L738"
                if (!_shouldRedirect) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L739"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : _resp, _1 : (null : go.Error) };
                            _retres = __tmp__._0;
                            _reterr = __tmp__._1;
                            __tmp__;
                        };
                        _retres = __ret__._0;
                        _reterr = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L742"
                _req._closeBody();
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
                return { _0 : _retres, _1 : _reterr };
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
                return { _0 : _retres, _1 : _reterr };
            };
        };
    }
    @:keep
    @:tdfield
    static public function do_( _c:go.Ref<go._internal.net.http.Http_client.Client>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L590"
        return _c._do(_req);
    }
    @:keep
    @:tdfield
    static public function _checkRedirect( _c:go.Ref<go._internal.net.http.Http_client.Client>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _via:go.Slice<go.Ref<go._internal.net.http.Http_request.Request>>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _fn = (@:checkr _c ?? throw "null pointer dereference").checkRedirect;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L503"
        if (_fn == null) {
            _fn = go._internal.net.http.Http__defaultcheckredirect._defaultCheckRedirect;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L506"
        return _fn(_req, _via);
    }
    @:keep
    @:tdfield
    static public function get( _c:go.Ref<go._internal.net.http.Http_client.Client>, _url:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        var __tmp__ = go._internal.net.http.Http_newrequest.newRequest(("GET" : go.GoString), _url?.__copy__(), (null : go._internal.io.Io_reader.Reader)), _req:go.Ref<go._internal.net.http.Http_request.Request> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L485"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L486"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                _resp = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L488"
        return ({
            @:explicitConversion final __tmp__ = _c.do_(_req);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function _transport( _c:go.Ref<go._internal.net.http.Http_client.Client>):go._internal.net.http.Http_roundtripper.RoundTripper {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L201"
        if ((@:checkr _c ?? throw "null pointer dereference").transport != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L202"
            return (@:checkr _c ?? throw "null pointer dereference").transport;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L204"
        return go._internal.net.http.Http_defaulttransport.defaultTransport;
    }
    @:keep
    @:tdfield
    static public function _deadline( _c:go.Ref<go._internal.net.http.Http_client.Client>):go._internal.time.Time_time.Time {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L194"
        if (((@:checkr _c ?? throw "null pointer dereference").timeout > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L195"
            return go._internal.time.Time_now.now().add((@:checkr _c ?? throw "null pointer dereference").timeout)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L197"
        return (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time);
    }
    @:keep
    @:tdfield
    static public function _send( _c:go.Ref<go._internal.net.http.Http_client.Client>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _deadline:go._internal.time.Time_time.Time):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_client.Client> = _c;
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _didTimeout = null, _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L176"
        if ((@:checkr _c ?? throw "null pointer dereference").jar != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L177"
            if ((@:checkr _c ?? throw "null pointer dereference").jar.cookies((@:checkr _req ?? throw "null pointer dereference").uRL) != null) for (__12 => _cookie in (@:checkr _c ?? throw "null pointer dereference").jar.cookies((@:checkr _req ?? throw "null pointer dereference").uRL)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L178"
                _req.addCookie(_cookie);
            };
        };
        {
            var __tmp__ = go._internal.net.http.Http__send._send(_req, _c._transport(), _deadline?.__copy__());
            _resp = @:tmpset0 __tmp__._0;
            _didTimeout = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L182"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L183"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : _didTimeout, _2 : _err };
                _resp = __tmp__._0;
                _didTimeout = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L185"
        if ((@:checkr _c ?? throw "null pointer dereference").jar != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L186"
            {
                var _rc = _resp.cookies();
                if (((_rc.length) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L187"
                    (@:checkr _c ?? throw "null pointer dereference").jar.setCookies((@:checkr _req ?? throw "null pointer dereference").uRL, _rc);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L190"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : _resp, _1 : null, _2 : (null : go.Error) };
            _resp = __tmp__._0;
            _didTimeout = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
}

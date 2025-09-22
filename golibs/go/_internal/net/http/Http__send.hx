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
function _send(_ireq:go.Ref<go._internal.net.http.Http_request.Request>, _rt:go._internal.net.http.Http_roundtripper.RoundTripper, _deadline:go._internal.time.Time_time.Time):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } {
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _didTimeout = null, _err = (null : go.Error);
        var _req = _ireq;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L215"
        if (_rt == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L216"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L217"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__alwaysfalse._alwaysFalse, _2 : go._internal.errors.Errors_new_.new_(("http: no Client.Transport or DefaultTransport" : go.GoString)) };
                _resp = __tmp__._0;
                _didTimeout = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L220"
        if (({
            final value = (@:checkr _req ?? throw "null pointer dereference").uRL;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L221"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L222"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__alwaysfalse._alwaysFalse, _2 : go._internal.errors.Errors_new_.new_(("http: nil Request.URL" : go.GoString)) };
                _resp = __tmp__._0;
                _didTimeout = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L225"
        if ((@:checkr _req ?? throw "null pointer dereference").requestURI != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L226"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L227"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__alwaysfalse._alwaysFalse, _2 : go._internal.errors.Errors_new_.new_(("http: Request.RequestURI can\'t be set in client requests" : go.GoString)) };
                _resp = __tmp__._0;
                _didTimeout = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _forkReq = (function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L233"
            if (_ireq == (_req)) {
                _req = (go.Go.setRef(({} : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
                {
                    var __tmp__ = (_ireq : go._internal.net.http.Http_request.Request)?.__copy__();
                    var x = (_req : go._internal.net.http.Http_request.Request);
                    x.method = __tmp__?.method;
                    x.uRL = __tmp__?.uRL;
                    x.proto = __tmp__?.proto;
                    x.protoMajor = __tmp__?.protoMajor;
                    x.protoMinor = __tmp__?.protoMinor;
                    x.header = __tmp__?.header;
                    x.body = __tmp__?.body;
                    x.getBody = __tmp__?.getBody;
                    x.contentLength = __tmp__?.contentLength;
                    x.transferEncoding = __tmp__?.transferEncoding;
                    x.close = __tmp__?.close;
                    x.host = __tmp__?.host;
                    x.form = __tmp__?.form;
                    x.postForm = __tmp__?.postForm;
                    x.multipartForm = __tmp__?.multipartForm;
                    x.trailer = __tmp__?.trailer;
                    x.remoteAddr = __tmp__?.remoteAddr;
                    x.requestURI = __tmp__?.requestURI;
                    x.tLS = __tmp__?.tLS;
                    x.cancel = __tmp__?.cancel;
                    x.response = __tmp__?.response;
                    x._ctx = __tmp__?._ctx;
                };
            };
        } : () -> Void);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L242"
        if ((@:checkr _req ?? throw "null pointer dereference").header == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L243"
            _forkReq();
            (@:checkr _req ?? throw "null pointer dereference").header = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L247"
        {
            var _u = (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").user;
            if ((({
                final value = _u;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _req ?? throw "null pointer dereference").header.get(("Authorization" : go.GoString)) == (go.Go.str() : go.GoString)) : Bool)) {
                var _username = (_u.username()?.__copy__() : go.GoString);
                var __tmp__ = _u.password(), _password:go.GoString = __tmp__._0, __12:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L250"
                _forkReq();
                (@:checkr _req ?? throw "null pointer dereference").header = go._internal.net.http.Http__cloneormakeheader._cloneOrMakeHeader((@:checkr _ireq ?? throw "null pointer dereference").header);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L252"
                (@:checkr _req ?? throw "null pointer dereference").header.set(("Authorization" : go.GoString), (("Basic " : go.GoString) + go._internal.net.http.Http__basicauth._basicAuth(_username?.__copy__(), _password?.__copy__())?.__copy__() : go.GoString)?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L255"
        if (!_deadline.isZero()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L256"
            _forkReq();
        };
        var __tmp__ = go._internal.net.http.Http__setrequestcancel._setRequestCancel(_req, _rt, _deadline?.__copy__()), _stopTimer:() -> Void = __tmp__._0, _didTimeout:() -> Bool = __tmp__._1;
        {
            var __tmp__ = _rt.roundTrip(_req);
            _resp = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L261"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L262"
            _stopTimer();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L263"
            if (({
                final value = _resp;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L264"
                go._internal.log.Log_printf.printf(("RoundTripper returned a response & error; ignoring response" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L266"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_recordheadererrordotrecordheadererror.__type__godot_internaldotcryptodottlsdotTls_recordheadererrordotRecordHeaderError) : go._internal.crypto.tls.Tls_recordheadererror.RecordHeaderError), _1 : true };
                } catch(__exception__) {
                    { _0 : ({} : go._internal.crypto.tls.Tls_recordheadererror.RecordHeaderError), _1 : false };
                }, _tlsErr = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L270"
                    if (((_tlsErr.recordHeader.__slice__(0) : go.Slice<go.GoUInt8>) : go.GoString) == (("HTTP/" : go.GoString))) {
                        _err = go._internal.net.http.Http_errschememismatch.errSchemeMismatch;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L274"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : _didTimeout, _2 : _err };
                _resp = __tmp__._0;
                _didTimeout = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L276"
        if (({
            final value = _resp;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L277"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : _didTimeout, _2 : go._internal.fmt.Fmt_errorf.errorf(("http: RoundTripper implementation (%T) returned a nil *Response with a nil error" : go.GoString), ({
                    final __t__ = _rt;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) };
                _resp = __tmp__._0;
                _didTimeout = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L279"
        if ((@:checkr _resp ?? throw "null pointer dereference").body == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L290"
            if ((((@:checkr _resp ?? throw "null pointer dereference").contentLength > (0i64 : go.GoInt64) : Bool) && ((@:checkr _req ?? throw "null pointer dereference").method != ("HEAD" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L291"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : null, _1 : _didTimeout, _2 : go._internal.fmt.Fmt_errorf.errorf(("http: RoundTripper implementation (%T) returned a *Response with content length %d but a nil Body" : go.GoString), ({
                        final __t__ = _rt;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), new go.AnyInterface((@:checkr _resp ?? throw "null pointer dereference").contentLength, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind)))) };
                    _resp = __tmp__._0;
                    _didTimeout = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            (@:checkr _resp ?? throw "null pointer dereference").body = go._internal.io.Io_nopcloser.nopCloser(go.Go.asInterface(go._internal.strings.Strings_newreader.newReader((go.Go.str() : go.GoString)?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L295"
        if (!_deadline.isZero()) {
            (@:checkr _resp ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _stop : _stopTimer, _rc : (@:checkr _resp ?? throw "null pointer dereference").body, _reqDidTimeout : _didTimeout } : go._internal.net.http.Http_t_canceltimerbody.T_cancelTimerBody), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_canceltimerbodydott_canceltimerbody.__type__godot_internaldotnetdothttpdotHttp_t_canceltimerbodydotT_cancelTimerBody })) : go.Ref<go._internal.net.http.Http_t_canceltimerbody.T_cancelTimerBody>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_canceltimerbodydott_canceltimerbody.__type__godot_internaldotnetdothttpdotHttp_t_canceltimerbodydotT_cancelTimerBody }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L302"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : () -> Bool; var _2 : go.Error; } = { _0 : _resp, _1 : null, _2 : (null : go.Error) };
            _resp = __tmp__._0;
            _didTimeout = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }

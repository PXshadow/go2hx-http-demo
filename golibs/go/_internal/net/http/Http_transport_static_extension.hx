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
@:keep @:allow(go._internal.net.http.Http.Transport_asInterface) class Transport_static_extension {
    @:keep
    @:tdfield
    static public function _dialConn( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _ctx:go._internal.context.Context_context.Context, _cm:go._internal.net.http.Http_t_connectmethod.T_connectMethod):{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _pconn = (null : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>), _err = (null : go.Error);
        try {
            _pconn = (go.Go.setRef(({ _t : _t, _cacheKey : _cm._key()?.__copy__(), _reqch : (new go.Chan<go._internal.net.http.Http_t_requestandchan.T_requestAndChan>((1 : go.GoInt).toBasic(), () -> ({} : go._internal.net.http.Http_t_requestandchan.T_requestAndChan)) : go.Chan<go._internal.net.http.Http_t_requestandchan.T_requestAndChan>), _writech : (new go.Chan<go._internal.net.http.Http_t_writerequest.T_writeRequest>((1 : go.GoInt).toBasic(), () -> ({} : go._internal.net.http.Http_t_writerequest.T_writeRequest)) : go.Chan<go._internal.net.http.Http_t_writerequest.T_writeRequest>), _closech : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _writeErrCh : (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>), _writeLoopDone : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>) } : go._internal.net.http.Http_t_persistconn.T_persistConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn })) : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>);
            var _trace = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_ctx);
            var _wrapErr = (function(_err:go.Error):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1593"
                if (({
                    final value = _cm._proxyURL;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1595"
                    return go.Go.asInterface((go.Go.setRef(({ op : ("proxyconnect" : go.GoString), net : ("tcp" : go.GoString), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1597"
                return _err;
            } : go.Error -> go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1599"
            if (((_cm._scheme() == ("https" : go.GoString)) && _t._hasCustomTLSDialer() : Bool)) {
                var _err:go.Error = (null : go.Error);
                {
                    var __tmp__ = _t._customDialTLS(_ctx, ("tcp" : go.GoString), _cm._addr()?.__copy__());
                    (@:checkr _pconn ?? throw "null pointer dereference")._conn = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1602"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1603"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _wrapErr(_err) };
                        _pconn = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1605"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = (@:checkr _pconn ?? throw "null pointer dereference")._conn;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })) : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : false };
                    }, _tc = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1608"
                        if ((({
                            final value = _trace;
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        }) && ((@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeStart != null) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1609"
                            (@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeStart();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1611"
                        {
                            var _err = (_tc.handshakeContext(_ctx) : go.Error);
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1612"
                                {
                                    {};
                                    go.Go.routine(() -> (@:checkr _pconn ?? throw "null pointer dereference")._conn.close());
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1613"
                                if ((({
                                    final value = _trace;
                                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                }) && ((@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone != null) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1614"
                                    (@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone((new go._internal.crypto.tls.Tls_connectionstate.ConnectionState() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState), _err);
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1616"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                    _pconn = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                        var _cs = (_tc.connectionState()?.__copy__() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1619"
                        if ((({
                            final value = _trace;
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        }) && ((@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone != null) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1620"
                            (@:checkr _trace ?? throw "null pointer dereference").tLSHandshakeDone(_cs?.__copy__(), (null : go.Error));
                        };
                        (@:checkr _pconn ?? throw "null pointer dereference")._tlsState = (go.Go.setRef(_cs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState })) : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
                    };
                };
            } else {
                var __tmp__ = _t._dial(_ctx, ("tcp" : go.GoString), _cm._addr()?.__copy__()), _conn:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1626"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1627"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _wrapErr(_err) };
                        _pconn = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                (@:checkr _pconn ?? throw "null pointer dereference")._conn = _conn;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1630"
                if (_cm._scheme() == (("https" : go.GoString))) {
                    var _firstTLSHost:go.GoString = ("" : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1632"
                    {
                        {
                            var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_cm._addr()?.__copy__());
                            _firstTLSHost = @:tmpset0 __tmp__._0?.__copy__();
                            _err = @:tmpset0 __tmp__._2;
                        };
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1633"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _wrapErr(_err) };
                                _pconn = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1635"
                    {
                        _err = _pconn._addTLS(_ctx, _firstTLSHost?.__copy__(), _trace);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1636"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _wrapErr(_err) };
                                _pconn = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1642"
            if (({
                final value = _cm._proxyURL;
                (value == null || (value : Dynamic).__nil__);
            })) {} else if ((@:checkr _cm._proxyURL ?? throw "null pointer dereference").scheme == (("socks5" : go.GoString))) {
                var _conn = ((@:checkr _pconn ?? throw "null pointer dereference")._conn : go._internal.net.Net_conn.Conn);
                var _d = go._internal.net.http.Http__socksnewdialer._socksNewDialer(("tcp" : go.GoString), (_conn.remoteAddr().string() : go.GoString)?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1648"
                {
                    var _u = (@:checkr _cm._proxyURL ?? throw "null pointer dereference").user;
                    if (({
                        final value = _u;
                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                    })) {
                        var _auth = (go.Go.setRef(({ username : _u.username()?.__copy__() } : go._internal.net.http.Http_t_socksusernamepassword.T_socksUsernamePassword), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_socksusernamepassworddott_socksusernamepassword.__type__godot_internaldotnetdothttpdotHttp_t_socksusernamepassworddotT_socksUsernamePassword })) : go.Ref<go._internal.net.http.Http_t_socksusernamepassword.T_socksUsernamePassword>);
                        {
                            var __tmp__ = _u.password();
                            (@:checkr _auth ?? throw "null pointer dereference").password = @:tmpset0 __tmp__._0?.__copy__();
                        };
                        (@:checkr _d ?? throw "null pointer dereference").authMethods = (new go.Slice<go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod>(2, 2, ...[(0 : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod), (2 : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod)]).__setNumber32__() : go.Slice<go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod>);
                        (@:checkr _d ?? throw "null pointer dereference").authenticate = _auth.authenticate;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1659"
                {
                    var __tmp__ = _d.dialWithConn(_ctx, _conn, ("tcp" : go.GoString), _cm._targetAddr?.__copy__()), __12:go._internal.net.Net_addr.Addr = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1660"
                        _conn.close();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1661"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _pconn = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
            } else if (_cm._targetScheme == (("http" : go.GoString))) {
                (@:checkr _pconn ?? throw "null pointer dereference")._isProxy = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1665"
                {
                    var _pa = (_cm._proxyAuth()?.__copy__() : go.GoString);
                    if (_pa != ((go.Go.str() : go.GoString))) {
                        (@:checkr _pconn ?? throw "null pointer dereference")._mutateHeaderFunc = function(_h:go._internal.net.http.Http_header.Header):Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1667"
                            _h.set(("Proxy-Authorization" : go.GoString), _pa?.__copy__());
                        };
                    };
                };
            } else if (_cm._targetScheme == (("https" : go.GoString))) {
                var _conn = ((@:checkr _pconn ?? throw "null pointer dereference")._conn : go._internal.net.Net_conn.Conn);
                var _hdr:go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1673"
                if ((@:checkr _t ?? throw "null pointer dereference").getProxyConnectHeader != null) {
                    var _err:go.Error = (null : go.Error);
                    {
                        var __tmp__ = (@:checkr _t ?? throw "null pointer dereference").getProxyConnectHeader(_ctx, _cm._proxyURL, _cm._targetAddr?.__copy__());
                        _hdr = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1676"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1677"
                        _conn.close();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1678"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _pconn = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                } else {
                    _hdr = (@:checkr _t ?? throw "null pointer dereference").proxyConnectHeader;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1683"
                if (_hdr == null) {
                    _hdr = (({
                        final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                        x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                        {};
                        x;
                    } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1686"
                {
                    var _pa = (_cm._proxyAuth()?.__copy__() : go.GoString);
                    if (_pa != ((go.Go.str() : go.GoString))) {
                        _hdr = _hdr.clone();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1688"
                        _hdr.set(("Proxy-Authorization" : go.GoString), _pa?.__copy__());
                    };
                };
                var _connectReq = (go.Go.setRef(({ method : ("CONNECT" : go.GoString), uRL : (go.Go.setRef(({ opaque : _cm._targetAddr?.__copy__() } : go._internal.net.url.Url_url.URL), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>), host : _cm._targetAddr?.__copy__(), header : _hdr } : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
                var _connectCtx = (_ctx : go._internal.context.Context_context.Context);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1703"
                if (_ctx.done() == null) {
                    var __tmp__ = go._internal.context.Context_withtimeout.withTimeout(_ctx, (60000000000i64 : go._internal.time.Time_duration.Duration)), _newCtx:go._internal.context.Context_context.Context = __tmp__._0, _cancel:go._internal.context.Context_cancelfunc.CancelFunc = __tmp__._1;
                    {
                        final __f__ = _cancel;
                        __deferstack__.unshift({ ran : false, f : () -> __f__() });
                    };
                    _connectCtx = _newCtx;
                };
                var _didReadResponse = (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
                var _resp:go.Ref<go._internal.net.http.Http_response.Response> = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err:go.Error = (null : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1715"
                go.Go.routine(() -> ({
                    var a = function():Void {
                        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
                        try {
                            {
                                var _a0 = _didReadResponse;
                                __deferstack__.unshift({ ran : false, f : () -> if (_a0 != null) _a0.__close__() });
                            };
                            _err = _connectReq.write(_conn);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1718"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1719"
                                {
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return;
                                };
                            };
                            var _br = go._internal.bufio.Bufio_newreader.newReader(_conn);
                            {
                                var __tmp__ = go._internal.net.http.Http_readresponse.readResponse(_br, _connectReq);
                                _resp = @:tmpset0 __tmp__._0;
                                _err = @:tmpset0 __tmp__._1;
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1726"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _connectCtx.done();
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1728"
                                    _conn.close();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1729"
                                    _didReadResponse.__get__();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1730"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _connectCtx.err() };
                                            _pconn = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _pconn = __ret__._0;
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
                                __c__1 = _didReadResponse;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {};
                            };
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1734"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1735"
                    _conn.close();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1736"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _pconn = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _pconn = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1739"
                if ((@:checkr _t ?? throw "null pointer dereference").onProxyConnectResponse != null) {
                    _err = (@:checkr _t ?? throw "null pointer dereference").onProxyConnectResponse(_ctx, _cm._proxyURL, _connectReq, _resp);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1741"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1742"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                _pconn = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _pconn = __ret__._0;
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1746"
                if ((@:checkr _resp ?? throw "null pointer dereference").statusCode != ((200 : go.GoInt))) {
                    var __tmp__ = go._internal.strings.Strings_cut.cut((@:checkr _resp ?? throw "null pointer dereference").status?.__copy__(), (" " : go.GoString)), __12:go.GoString = __tmp__._0, _text:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1748"
                    _conn.close();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1749"
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1750"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("unknown status code" : go.GoString)) };
                                _pconn = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _pconn = __ret__._0;
                            _err = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1752"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.errors.Errors_new_.new_(_text?.__copy__()) };
                            _pconn = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _pconn = __ret__._0;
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1756"
            if ((({
                final value = _cm._proxyURL;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (_cm._targetScheme == ("https" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1757"
                {
                    var _err = (_pconn._addTLS(_ctx, _cm._tlsHost()?.__copy__(), _trace) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1758"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                _pconn = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _pconn = __ret__._0;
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1762"
            {
                var _s = (@:checkr _pconn ?? throw "null pointer dereference")._tlsState;
                if (((({
                    final value = _s;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && (@:checkr _s ?? throw "null pointer dereference").negotiatedProtocolIsMutual : Bool) && ((@:checkr _s ?? throw "null pointer dereference").negotiatedProtocol != (go.Go.str() : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1763"
                    {
                        var __tmp__ = ((@:checkr _t ?? throw "null pointer dereference").tLSNextProto != null && (@:checkr _t ?? throw "null pointer dereference").tLSNextProto.__exists__((@:checkr _s ?? throw "null pointer dereference").negotiatedProtocol?.__copy__()) ? { _0 : (@:checkr _t ?? throw "null pointer dereference").tLSNextProto[(@:checkr _s ?? throw "null pointer dereference").negotiatedProtocol?.__copy__()], _1 : true } : { _0 : null, _1 : false }), _next:(go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper = __tmp__._0, _ok:Bool = __tmp__._1;
                        if (_ok) {
                            var _alt = (_next(_cm._targetAddr?.__copy__(), (go.Go.typeAssert(({
                                final __t__ = (@:checkr _pconn ?? throw "null pointer dereference")._conn;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })) : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>)) : go._internal.net.http.Http_roundtripper.RoundTripper);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1765"
                            {
                                var __tmp__ = @:castTranslate try {
                                    { _0 : (go.Go.typeAssert(({
                                        final __t__ = _alt;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_erringroundtripperdott_erringroundtripper.__type__godot_internaldotnetdothttpdotHttp_t_erringroundtripperdotT_erringRoundTripper) : go._internal.net.http.Http_t_erringroundtripper.T_erringRoundTripper), _1 : true };
                                } catch(__exception__) {
                                    { _0 : (null : go._internal.net.http.Http_t_erringroundtripper.T_erringRoundTripper), _1 : false };
                                }, _e = __tmp__._0, _ok = __tmp__._1;
                                if (_ok) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1767"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _e.roundTripErr() };
                                            _pconn = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _pconn = __ret__._0;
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
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1769"
                            {
                                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : (go.Go.setRef(({ _t : _t, _cacheKey : (@:checkr _pconn ?? throw "null pointer dereference")._cacheKey?.__copy__(), _alt : _alt } : go._internal.net.http.Http_t_persistconn.T_persistConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn })) : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>), _1 : (null : go.Error) };
                                    _pconn = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                                _pconn = __ret__._0;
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
            };
            (@:checkr _pconn ?? throw "null pointer dereference")._br = go._internal.bufio.Bufio_newreadersize.newReaderSize(go.Go.asInterface(_pconn, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn })), _t._readBufferSize());
            (@:checkr _pconn ?? throw "null pointer dereference")._bw = go._internal.bufio.Bufio_newwritersize.newWriterSize(go.Go.asInterface((new go._internal.net.http.Http_t_persistconnwriter.T_persistConnWriter(_pconn) : go._internal.net.http.Http_t_persistconnwriter.T_persistConnWriter), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconnwriterdott_persistconnwriter.__type__godot_internaldotnetdothttpdotHttp_t_persistconnwriterdotT_persistConnWriter), _t._writeBufferSize());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1776"
            {
                {};
                go.Go.routine(() -> _pconn._readLoop());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1777"
            {
                {};
                go.Go.routine(() -> _pconn._writeLoop());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1778"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : _pconn, _1 : (null : go.Error) };
                    _pconn = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
                _pconn = __ret__._0;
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
                return { _0 : _pconn, _1 : _err };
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
                return { _0 : _pconn, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _decConnsPerHost( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _key:go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1483"
            if (((@:checkr _t ?? throw "null pointer dereference").maxConnsPerHost <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1484"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1487"
            (@:checkr _t ?? throw "null pointer dereference")._connsPerHostMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._connsPerHostMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _n = ((@:checkr _t ?? throw "null pointer dereference")._connsPerHost[_key] ?? (0 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1490"
            if (_n == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1493"
                throw new go.AnyInterface(("net/http: internal error: connCount underflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1500"
            {
                var _q = (((@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait[_key] ?? ({} : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue))?.__copy__() : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue);
                if ((_q._len() > (0 : go.GoInt) : Bool)) {
                    var _done = (false : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1502"
                    while ((_q._len() > (0 : go.GoInt) : Bool)) {
                        var _w = _q._popFront();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1504"
                        if (_w._waiting()) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1505"
                            {
                                final __tmp__0 = _w;
                                go.Go.routine(() -> _t._dialConnFor(__tmp__0));
                            };
                            _done = true;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1507"
                            break;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1510"
                    if (_q._len() == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1511"
                        if ((@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait != null) (@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait.__remove__(_key);
                    } else {
                        (@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait[_key] = _q?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1517"
                    if (_done) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1518"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1523"
            {
                _n--;
                if (_n == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1524"
                    if ((@:checkr _t ?? throw "null pointer dereference")._connsPerHost != null) (@:checkr _t ?? throw "null pointer dereference")._connsPerHost.__remove__(_key);
                } else {
                    (@:checkr _t ?? throw "null pointer dereference")._connsPerHost[_key] = _n;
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
    static public function _dialConnFor( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            {
                final __f__ = (@:checkr _w ?? throw "null pointer dereference")._afterDial;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = _t._dialConn((@:checkr _w ?? throw "null pointer dereference")._ctx, (@:checkr _w ?? throw "null pointer dereference")._cm?.__copy__()), _pc:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = __tmp__._0, _err:go.Error = __tmp__._1;
            var _delivered = (_w._tryDeliver(_pc, _err) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1469"
            if (((_err == null) && ((!_delivered || ((@:checkr _pc ?? throw "null pointer dereference")._alt != null) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1473"
                _t._putOrCloseIdleConn(_pc);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1475"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1476"
                _t._decConnsPerHost((@:checkr _w ?? throw "null pointer dereference")._key?.__copy__());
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
    static public function _queueForDial( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1434"
            (@:checkr _w ?? throw "null pointer dereference")._beforeDial();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1435"
            if (((@:checkr _t ?? throw "null pointer dereference").maxConnsPerHost <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1436"
                {
                    final __tmp__0 = _w;
                    go.Go.routine(() -> _t._dialConnFor(__tmp__0));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1437"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1440"
            (@:checkr _t ?? throw "null pointer dereference")._connsPerHostMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._connsPerHostMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1443"
            {
                var _n = ((@:checkr _t ?? throw "null pointer dereference")._connsPerHost[(@:checkr _w ?? throw "null pointer dereference")._key] ?? (0 : go.GoInt) : go.GoInt);
                if ((_n < (@:checkr _t ?? throw "null pointer dereference").maxConnsPerHost : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1444"
                    if ((@:checkr _t ?? throw "null pointer dereference")._connsPerHost == null) {
                        (@:checkr _t ?? throw "null pointer dereference")._connsPerHost = (({
                            final x = new go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt>();
                            x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey);
                            x.__defaultValue__ = () -> (0 : go.GoInt);
                            {};
                            cast x;
                        } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt>) : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.GoInt>);
                    };
                    (@:checkr _t ?? throw "null pointer dereference")._connsPerHost[(@:checkr _w ?? throw "null pointer dereference")._key] = (_n + (1 : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1448"
                    {
                        final __tmp__0 = _w;
                        go.Go.routine(() -> _t._dialConnFor(__tmp__0));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1449"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1452"
            if ((@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait == null) {
                (@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait = (({
                    final x = new go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>();
                    x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey);
                    x.__defaultValue__ = () -> ({} : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue);
                    {};
                    cast x;
                } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>) : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>);
            };
            var _q = (((@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait[(@:checkr _w ?? throw "null pointer dereference")._key] ?? ({} : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue))?.__copy__() : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1456"
            _q._cleanFront();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1457"
            _q._pushBack(_w);
            (@:checkr _t ?? throw "null pointer dereference")._connsPerHostWait[(@:checkr _w ?? throw "null pointer dereference")._key] = _q?.__copy__();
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
    static public function _getConn( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _treq:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, _cm:go._internal.net.http.Http_t_connectmethod.T_connectMethod):{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _pc = (null : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>), _err = (null : go.Error);
        try {
            var _req = (@:checkr _treq ?? throw "null pointer dereference").request;
            var _trace = (@:checkr _treq ?? throw "null pointer dereference")._trace;
            var _ctx = (_req.context() : go._internal.context.Context_context.Context);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1353"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").getConn != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1354"
                (@:checkr _trace ?? throw "null pointer dereference").getConn(_cm._addr()?.__copy__());
            };
            var _w = (go.Go.setRef(({ _cm : _cm?.__copy__(), _key : _cm._key()?.__copy__(), _ctx : _ctx, _ready : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>((1 : go.GoInt).toBasic(), () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _beforeDial : go._internal.net.http.Http__testhookprependingdial._testHookPrePendingDial, _afterDial : go._internal.net.http.Http__testhookpostpendingdial._testHookPostPendingDial } : go._internal.net.http.Http_t_wantconn.T_wantConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_wantconndott_wantconn.__type__godot_internaldotnetdothttpdotHttp_t_wantconndotT_wantConn })) : go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1366"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1367"
                            _w._cancel(_t, _err);
                        };
                    };
                    a();
                }) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1372"
            {
                var _delivered = (_t._queueForIdleConn(_w) : Bool);
                if (_delivered) {
                    var _pc = (@:checkr _w ?? throw "null pointer dereference")._pc;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1376"
                    if ((((@:checkr _pc ?? throw "null pointer dereference")._alt == null && ({
                        final value = _trace;
                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                    }) : Bool) && ((@:checkr _trace ?? throw "null pointer dereference").gotConn != null) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1377"
                        (@:checkr _trace ?? throw "null pointer dereference").gotConn(_pc._gotIdleConnTrace((@:checkr _pc ?? throw "null pointer dereference")._idleAt?.__copy__())?.__copy__());
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1382"
                    _t._setReqCanceler((@:checkr _treq ?? throw "null pointer dereference")._cancelKey?.__copy__(), function(_0:go.Error):Void {});
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1383"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : _pc, _1 : (null : go.Error) };
                            _pc = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _pc = __ret__._0;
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
            var _cancelc = (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1387"
            _t._setReqCanceler((@:checkr _treq ?? throw "null pointer dereference")._cancelKey?.__copy__(), function(_err:go.Error):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1387"
                _cancelc.__send__(_err);
            });
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1390"
            _t._queueForDial(_w);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1393"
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
                                __c__0 = (@:checkr _w ?? throw "null pointer dereference")._ready;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1397"
                                    if ((((({
                                        final value = (@:checkr _w ?? throw "null pointer dereference")._pc;
                                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                    }) && (@:checkr (@:checkr _w ?? throw "null pointer dereference")._pc ?? throw "null pointer dereference")._alt == null : Bool) && ({
                                        final value = _trace;
                                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                    }) : Bool) && ((@:checkr _trace ?? throw "null pointer dereference").gotConn != null) : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1398"
                                        (@:checkr _trace ?? throw "null pointer dereference").gotConn(({ conn : (@:checkr (@:checkr _w ?? throw "null pointer dereference")._pc ?? throw "null pointer dereference")._conn, reused : (@:checkr _w ?? throw "null pointer dereference")._pc._isReused() } : go._internal.net.http.httptrace.Httptrace_gotconninfo.GotConnInfo));
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1400"
                                    if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1404"
                                        {
                                            var __select__ = true;
                                            var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
                                            while (__select__) {
                                                if ({
                                                    if (__c__0 == null) {
                                                        __c__0 = (@:checkr _req ?? throw "null pointer dereference").cancel;
                                                    };
                                                    __c__0 != null && __c__0.__isGet__(true);
                                                }) {
                                                    __select__ = false;
                                                    {
                                                        __c__0.__get__();
                                                        {
                                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1406"
                                                            {
                                                                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__errrequestcanceledconn._errRequestCanceledConn };
                                                                    _pc = __tmp__._0;
                                                                    _err = __tmp__._1;
                                                                    __tmp__;
                                                                };
                                                                _pc = __ret__._0;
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
                                                        __c__1 = _req.context().done();
                                                    };
                                                    __c__1 != null && __c__1.__isGet__(true);
                                                }) {
                                                    __select__ = false;
                                                    {
                                                        __c__1.__get__();
                                                        {
                                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1408"
                                                            {
                                                                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _req.context().err() };
                                                                    _pc = __tmp__._0;
                                                                    _err = __tmp__._1;
                                                                    __tmp__;
                                                                };
                                                                _pc = __ret__._0;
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
                                                        __c__2 = _cancelc;
                                                    };
                                                    __c__2 != null && __c__2.__isGet__(true);
                                                }) {
                                                    __select__ = false;
                                                    {
                                                        var _err = __c__2.__get__();
                                                        {
                                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1410"
                                                            if (({
                                                                final __t__ = _err;
                                                                if (__t__ == null) {
                                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                                } else {
                                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                                };
                                                            }) == (({
                                                                final __t__ = go._internal.net.http.Http__errrequestcanceled._errRequestCanceled;
                                                                if (__t__ == null) {
                                                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                                } else {
                                                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                                };
                                                            }))) {
                                                                _err = go._internal.net.http.Http__errrequestcanceledconn._errRequestCanceledConn;
                                                            };
                                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1413"
                                                            {
                                                                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                                                    _pc = __tmp__._0;
                                                                    _err = __tmp__._1;
                                                                    __tmp__;
                                                                };
                                                                _pc = __ret__._0;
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
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1418"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : (@:checkr _w ?? throw "null pointer dereference")._pc, _1 : (@:checkr _w ?? throw "null pointer dereference")._err };
                                            _pc = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _pc = __ret__._0;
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
                                __c__1 = (@:checkr _req ?? throw "null pointer dereference").cancel;
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1420"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__errrequestcanceledconn._errRequestCanceledConn };
                                            _pc = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _pc = __ret__._0;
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
                                __c__2 = _req.context().done();
                            };
                            __c__2 != null && __c__2.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__2.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1422"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _req.context().err() };
                                            _pc = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _pc = __ret__._0;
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
                                __c__3 = _cancelc;
                            };
                            __c__3 != null && __c__3.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                var _err = __c__3.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1424"
                                    if (({
                                        final __t__ = _err;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }) == (({
                                        final __t__ = go._internal.net.http.Http__errrequestcanceled._errRequestCanceled;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    }))) {
                                        _err = go._internal.net.http.Http__errrequestcanceledconn._errRequestCanceledConn;
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1427"
                                    {
                                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                            _pc = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                        _pc = __ret__._0;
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
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
__c__2.__reset__();
__c__3.__reset__();
                };
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return { _0 : _pc, _1 : _err };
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
                return { _0 : _pc, _1 : _err };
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
                return { _0 : _pc, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _customDialTLS( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var _conn = (null : go._internal.net.Net_conn.Conn), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1334"
        if ((@:checkr _t ?? throw "null pointer dereference").dialTLSContext != null) {
            {
                var __tmp__ = (@:checkr _t ?? throw "null pointer dereference").dialTLSContext(_ctx, _network?.__copy__(), _addr?.__copy__());
                _conn = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        } else {
            {
                var __tmp__ = (@:checkr _t ?? throw "null pointer dereference").dialTLS(_network?.__copy__(), _addr?.__copy__());
                _conn = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1339"
        if (((_conn == null) && (_err == null) : Bool)) {
            _err = go._internal.errors.Errors_new_.new_(("net/http: Transport.DialTLS or DialTLSContext returned (nil, nil)" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1342"
        return { _0 : _conn, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _dial( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1182"
        if ((@:checkr _t ?? throw "null pointer dereference").dialContext != null) {
            var __tmp__ = (@:checkr _t ?? throw "null pointer dereference").dialContext(_ctx, _network?.__copy__(), _addr?.__copy__()), _c:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1184"
            if (((_c == null) && (_err == null) : Bool)) {
                _err = go._internal.errors.Errors_new_.new_(("net/http: Transport.DialContext hook returned (nil, nil)" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1187"
            return { _0 : _c, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1189"
        if ((@:checkr _t ?? throw "null pointer dereference").dial != null) {
            var __tmp__ = (@:checkr _t ?? throw "null pointer dereference").dial(_network?.__copy__(), _addr?.__copy__()), _c:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1191"
            if (((_c == null) && (_err == null) : Bool)) {
                _err = go._internal.errors.Errors_new_.new_(("net/http: Transport.Dial hook returned (nil, nil)" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1194"
            return { _0 : _c, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1196"
        return go._internal.net.http.Http__zerodialer._zeroDialer.dialContext(_ctx, _network?.__copy__(), _addr?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _replaceReqCanceler( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _key:go._internal.net.http.Http_t_cancelkey.T_cancelKey, _fn:go.Error -> Void):Bool {
        return true;
    }
    @:keep
    @:tdfield
    static public function _setReqCanceler( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _key:go._internal.net.http.Http_t_cancelkey.T_cancelKey, _fn:go.Error -> Void):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1148"
            (@:checkr _t ?? throw "null pointer dereference")._reqMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._reqMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1150"
            if ((@:checkr _t ?? throw "null pointer dereference")._reqCanceler == null) {
                (@:checkr _t ?? throw "null pointer dereference")._reqCanceler = (({
                    final x = new go.GoMap.GoObjectMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void>();
                    x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_cancelkeydott_cancelkey.__type__godot_internaldotnetdothttpdotHttp_t_cancelkeydotT_cancelKey);
                    x.__defaultValue__ = () -> null;
                    {};
                    cast x;
                } : go.GoMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void>) : go.GoMap<go._internal.net.http.Http_t_cancelkey.T_cancelKey, go.Error -> Void>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1153"
            if (_fn != null) {
                (@:checkr _t ?? throw "null pointer dereference")._reqCanceler[_key] = _fn;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1156"
                if ((@:checkr _t ?? throw "null pointer dereference")._reqCanceler != null) (@:checkr _t ?? throw "null pointer dereference")._reqCanceler.__remove__(_key);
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
    static public function _removeIdleConnLocked( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1116"
        if (({
            final value = (@:checkr _pconn ?? throw "null pointer dereference")._idleTimer;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1117"
            (@:checkr _pconn ?? throw "null pointer dereference")._idleTimer.stop();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1119"
        (@:checkr _t ?? throw "null pointer dereference")._idleLRU._remove(_pconn);
        var _key = ((@:checkr _pconn ?? throw "null pointer dereference")._cacheKey?.__copy__() : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey);
        var _pconns = ((@:checkr _t ?? throw "null pointer dereference")._idleConn[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>));
        var _removed:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1123"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = (_pconns.length);
                    if (__value__ == ((0 : go.GoInt))) {
                        break;
                    } else if (__value__ == ((1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1127"
                        if (_pconns[(0 : go.GoInt)] == (_pconn)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1128"
                            if ((@:checkr _t ?? throw "null pointer dereference")._idleConn != null) (@:checkr _t ?? throw "null pointer dereference")._idleConn.__remove__(_key);
                            _removed = true;
                        };
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1132"
                        if (_pconns != null) for (_i => _v in _pconns) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1133"
                            if (_v != (_pconn)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1134"
                                continue;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1138"
                            (_pconns.__slice__(_i) : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>).__copyTo__((_pconns.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>));
                            (@:checkr _t ?? throw "null pointer dereference")._idleConn[_key] = (_pconns.__slice__(0, ((_pconns.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>);
                            _removed = true;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1141"
                            break;
                        };
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1144"
        return _removed;
    }
    @:keep
    @:tdfield
    static public function _removeIdleConn( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1109"
            (@:checkr _t ?? throw "null pointer dereference")._idleMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._idleMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1111"
            {
                final __ret__:Bool = _t._removeIdleConnLocked(_pconn);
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
    static public function _queueForIdleConn( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _delivered = false;
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1022"
            if ((@:checkr _t ?? throw "null pointer dereference").disableKeepAlives) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1023"
                return _delivered = false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1026"
            (@:checkr _t ?? throw "null pointer dereference")._idleMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._idleMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _t ?? throw "null pointer dereference")._closeIdle = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1033"
            if (({
                final value = _w;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1035"
                {
                    final __ret__:Bool = _delivered = false;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _oldTime:go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1042"
            if (((@:checkr _t ?? throw "null pointer dereference").idleConnTimeout > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                _oldTime = go._internal.time.Time_now.now().add(-(@:checkr _t ?? throw "null pointer dereference").idleConnTimeout)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1047"
            {
                var __tmp__ = ((@:checkr _t ?? throw "null pointer dereference")._idleConn != null && (@:checkr _t ?? throw "null pointer dereference")._idleConn.__exists__((@:checkr _w ?? throw "null pointer dereference")._key?.__copy__()) ? { _0 : (@:checkr _t ?? throw "null pointer dereference")._idleConn[(@:checkr _w ?? throw "null pointer dereference")._key?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>), _1 : false }), _list:go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    var _stop = (false : Bool);
                    var _delivered = (false : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1050"
                    while ((((_list.length) > (0 : go.GoInt) : Bool) && !_stop : Bool)) {
                        var _pconn = _list[((_list.length) - (1 : go.GoInt) : go.GoInt)];
                        var _tooOld = (!_oldTime.isZero() && (@:checkr _pconn ?? throw "null pointer dereference")._idleAt.round((0i64 : go._internal.time.Time_duration.Duration)).before(_oldTime?.__copy__()) : Bool);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1057"
                        if (_tooOld) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1061"
                            {
                                {};
                                go.Go.routine(() -> _pconn._closeConnIfStillIdle());
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1063"
                        if ((_pconn._isBroken() || _tooOld : Bool)) {
                            _list = (_list.__slice__(0, ((_list.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1070"
                            continue;
                        };
                        _delivered = _w._tryDeliver(_pconn, (null : go.Error));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1073"
                        if (_delivered) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1074"
                            if ((@:checkr _pconn ?? throw "null pointer dereference")._alt != null) {} else {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1080"
                                (@:checkr _t ?? throw "null pointer dereference")._idleLRU._remove(_pconn);
                                _list = (_list.__slice__(0, ((_list.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>);
                            };
                        };
                        _stop = true;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1086"
                    if (((_list.length) > (0 : go.GoInt) : Bool)) {
                        (@:checkr _t ?? throw "null pointer dereference")._idleConn[(@:checkr _w ?? throw "null pointer dereference")._key] = _list;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1089"
                        if ((@:checkr _t ?? throw "null pointer dereference")._idleConn != null) (@:checkr _t ?? throw "null pointer dereference")._idleConn.__remove__((@:checkr _w ?? throw "null pointer dereference")._key);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1091"
                    if (_stop) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1092"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _delivered;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1097"
            if ((@:checkr _t ?? throw "null pointer dereference")._idleConnWait == null) {
                (@:checkr _t ?? throw "null pointer dereference")._idleConnWait = (({
                    final x = new go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>();
                    x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey);
                    x.__defaultValue__ = () -> ({} : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue);
                    {};
                    cast x;
                } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>) : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>);
            };
            var _q = (((@:checkr _t ?? throw "null pointer dereference")._idleConnWait[(@:checkr _w ?? throw "null pointer dereference")._key] ?? ({} : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue))?.__copy__() : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1101"
            _q._cleanFront();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1102"
            _q._pushBack(_w);
            (@:checkr _t ?? throw "null pointer dereference")._idleConnWait[(@:checkr _w ?? throw "null pointer dereference")._key] = _q?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1104"
            {
                final __ret__:Bool = _delivered = false;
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
                return _delivered;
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
                return _delivered;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _tryPutIdleConn( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):go.Error {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L926"
            if (((@:checkr _t ?? throw "null pointer dereference").disableKeepAlives || ((@:checkr _t ?? throw "null pointer dereference").maxIdleConnsPerHost < (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L927"
                return go._internal.net.http.Http__errkeepalivesdisabled._errKeepAlivesDisabled;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L929"
            if (_pconn._isBroken()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L930"
                return go._internal.net.http.Http__errconnbroken._errConnBroken;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L932"
            _pconn._markReused();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L934"
            (@:checkr _t ?? throw "null pointer dereference")._idleMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._idleMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L940"
            if ((((@:checkr _pconn ?? throw "null pointer dereference")._alt != null) && ({
                final value = ((@:checkr _t ?? throw "null pointer dereference")._idleLRU._m[_pconn] ?? (null : go.Ref<go._internal.container.list.List_element.Element>));
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L941"
                {
                    final __ret__:go.Error = (null : go.Error);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _key = ((@:checkr _pconn ?? throw "null pointer dereference")._cacheKey?.__copy__() : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L949"
            {
                var __tmp__ = ((@:checkr _t ?? throw "null pointer dereference")._idleConnWait != null && (@:checkr _t ?? throw "null pointer dereference")._idleConnWait.__exists__(_key?.__copy__()) ? { _0 : (@:checkr _t ?? throw "null pointer dereference")._idleConnWait[_key?.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue), _1 : false }), _q:go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    var _done = (false : Bool);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L951"
                    if ((@:checkr _pconn ?? throw "null pointer dereference")._alt == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L954"
                        while ((_q._len() > (0 : go.GoInt) : Bool)) {
                            var _w = _q._popFront();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L956"
                            if (_w._tryDeliver(_pconn, (null : go.Error))) {
                                _done = true;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L958"
                                break;
                            };
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L966"
                        while ((_q._len() > (0 : go.GoInt) : Bool)) {
                            var _w = _q._popFront();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L968"
                            _w._tryDeliver(_pconn, (null : go.Error));
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L971"
                    if (_q._len() == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L972"
                        if ((@:checkr _t ?? throw "null pointer dereference")._idleConnWait != null) (@:checkr _t ?? throw "null pointer dereference")._idleConnWait.__remove__(_key);
                    } else {
                        (@:checkr _t ?? throw "null pointer dereference")._idleConnWait[_key] = _q?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L976"
                    if (_done) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L977"
                        {
                            final __ret__:go.Error = (null : go.Error);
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L981"
            if ((@:checkr _t ?? throw "null pointer dereference")._closeIdle) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L982"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return go._internal.net.http.Http__errcloseidle._errCloseIdle;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L984"
            if ((@:checkr _t ?? throw "null pointer dereference")._idleConn == null) {
                (@:checkr _t ?? throw "null pointer dereference")._idleConn = (({
                    final x = new go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>>();
                    x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connectmethodkeydott_connectmethodkey.__type__godot_internaldotnetdothttpdotHttp_t_connectmethodkeydotT_connectMethodKey);
                    x.__defaultValue__ = () -> (null : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>);
                    {};
                    cast x;
                } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>>) : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>>);
            };
            var _idles = ((@:checkr _t ?? throw "null pointer dereference")._idleConn[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L988"
            if (((_idles.length) >= _t._maxIdleConnsPerHost() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L989"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return go._internal.net.http.Http__errtoomanyidlehost._errTooManyIdleHost;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L991"
            if (_idles != null) for (__12 => _exist in _idles) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L992"
                if (_exist == (_pconn)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L993"
                    go._internal.log.Log_fatalf.fatalf(("dup idle pconn %p in freelist" : go.GoString), new go.AnyInterface(go.Go.asInterface(_pconn, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn }))));
                };
            };
            (@:checkr _t ?? throw "null pointer dereference")._idleConn[_key] = (_idles.__append__(_pconn) : go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L997"
            (@:checkr _t ?? throw "null pointer dereference")._idleLRU._add(_pconn);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L998"
            if ((((@:checkr _t ?? throw "null pointer dereference").maxIdleConns != (0 : go.GoInt)) && ((@:checkr _t ?? throw "null pointer dereference")._idleLRU._len() > (@:checkr _t ?? throw "null pointer dereference").maxIdleConns : Bool) : Bool)) {
                var _oldest = (@:checkr _t ?? throw "null pointer dereference")._idleLRU._removeOldest();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1000"
                _oldest._close(go._internal.net.http.Http__errtoomanyidle._errTooManyIdle);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1001"
                _t._removeIdleConnLocked(_oldest);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1007"
            if ((((@:checkr _t ?? throw "null pointer dereference").idleConnTimeout > (0i64 : go._internal.time.Time_duration.Duration) : Bool) && ((@:checkr _pconn ?? throw "null pointer dereference")._alt == null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1008"
                if (({
                    final value = (@:checkr _pconn ?? throw "null pointer dereference")._idleTimer;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1009"
                    (@:checkr _pconn ?? throw "null pointer dereference")._idleTimer.reset((@:checkr _t ?? throw "null pointer dereference").idleConnTimeout);
                } else {
                    (@:checkr _pconn ?? throw "null pointer dereference")._idleTimer = go._internal.time.Time_afterfunc.afterFunc((@:checkr _t ?? throw "null pointer dereference").idleConnTimeout, _pconn._closeConnIfStillIdle);
                };
            };
            (@:checkr _pconn ?? throw "null pointer dereference")._idleAt = go._internal.time.Time_now.now()?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1015"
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
    static public function _maxIdleConnsPerHost( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L914"
        {
            var _v = ((@:checkr _t ?? throw "null pointer dereference").maxIdleConnsPerHost : go.GoInt);
            if (_v != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L915"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L917"
        return (2 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _putOrCloseIdleConn( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L908"
        {
            var _err = (_t._tryPutIdleConn(_pconn) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L909"
                _pconn._close(_err);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _connectMethodForRequest( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _treq:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>):{ var _0 : go._internal.net.http.Http_t_connectmethod.T_connectMethod; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var _cm = ({} : go._internal.net.http.Http_t_connectmethod.T_connectMethod), _err = (null : go.Error);
        _cm._targetScheme = (@:checkr (@:checkr _treq ?? throw "null pointer dereference").request.uRL ?? throw "null pointer dereference").scheme?.__copy__();
        _cm._targetAddr = go._internal.net.http.Http__canonicaladdr._canonicalAddr((@:checkr _treq ?? throw "null pointer dereference").request.uRL)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L850"
        if ((@:checkr _t ?? throw "null pointer dereference").proxy != null) {
            {
                var __tmp__ = (@:checkr _t ?? throw "null pointer dereference").proxy((@:checkr _treq ?? throw "null pointer dereference").request);
                _cm._proxyURL = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        _cm._onlyH1 = _treq._requiresHTTP1();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L854"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_connectmethod.T_connectMethod; var _1 : go.Error; } = { _0 : _cm?.__copy__(), _1 : _err };
            _cm = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _cancelRequest( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _key:go._internal.net.http.Http_t_cancelkey.T_cancelKey, _err:go.Error):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L812"
            (@:checkr _t ?? throw "null pointer dereference")._reqMu.lock();
            {
                final __f__ = (@:checkr _t ?? throw "null pointer dereference")._reqMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _cancel = ((@:checkr _t ?? throw "null pointer dereference")._reqCanceler[_key] ?? null : go.Error -> Void);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L815"
            if ((@:checkr _t ?? throw "null pointer dereference")._reqCanceler != null) (@:checkr _t ?? throw "null pointer dereference")._reqCanceler.__remove__(_key);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L816"
            if (_cancel != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L817"
                _cancel(_err);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L820"
            {
                final __ret__:Bool = _cancel != null;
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
    static public function cancelRequest( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L804"
        _t._cancelRequest((new go._internal.net.http.Http_t_cancelkey.T_cancelKey(_req) : go._internal.net.http.Http_t_cancelkey.T_cancelKey), go._internal.net.http.Http__errrequestcanceled._errRequestCanceled);
    }
    @:keep
    @:tdfield
    static public function closeIdleConnections( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L780"
        (@:checkr _t ?? throw "null pointer dereference")._nextProtoOnce.do_(_t._onceSetNextProtoDefaults);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L781"
        (@:checkr _t ?? throw "null pointer dereference")._idleMu.lock();
        var _m = (@:checkr _t ?? throw "null pointer dereference")._idleConn;
        (@:checkr _t ?? throw "null pointer dereference")._idleConn = (({
            final x:go.GoMap.GoObjectMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>> = null;
            cast x;
        } : go.GoMap<go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey, go.Slice<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>>>));
        (@:checkr _t ?? throw "null pointer dereference")._closeIdle = true;
        (@:checkr _t ?? throw "null pointer dereference")._idleLRU = (new go._internal.net.http.Http_t_connlru.T_connLRU() : go._internal.net.http.Http_t_connlru.T_connLRU);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L786"
        (@:checkr _t ?? throw "null pointer dereference")._idleMu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L787"
        if (_m != null) for (__12 => _conns in _m) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L788"
            if (_conns != null) for (__13 => _pconn in _conns) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L789"
                _pconn._close(go._internal.net.http.Http__errcloseidleconns._errCloseIdleConns);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L792"
        {
            var _t2 = ((@:checkr _t ?? throw "null pointer dereference")._h2transport : go._internal.net.http.Http_t_h2transport.T_h2Transport);
            if (_t2 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L793"
                _t2.closeIdleConnections();
            };
        };
    }
    @:keep
    @:tdfield
    static public function registerProtocol( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _scheme:go.GoString, _rt:go._internal.net.http.Http_roundtripper.RoundTripper):Void {}
    @:keep
    @:tdfield
    static public function _roundTrip( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L514"
        (@:checkr _t ?? throw "null pointer dereference")._nextProtoOnce.do_(_t._onceSetNextProtoDefaults);
        var _ctx = (_req.context() : go._internal.context.Context_context.Context);
        var _trace = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_ctx);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L518"
        if (({
            final value = (@:checkr _req ?? throw "null pointer dereference").uRL;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L519"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L520"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http: nil Request.URL" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L522"
        if ((@:checkr _req ?? throw "null pointer dereference").header == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L523"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L524"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http: nil Request.Header" : go.GoString)) };
        };
        var _scheme = ((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme?.__copy__() : go.GoString);
        var _isHTTP = ((_scheme == ("http" : go.GoString)) || (_scheme == ("https" : go.GoString)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L528"
        if (_isHTTP) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L529"
            if ((@:checkr _req ?? throw "null pointer dereference").header != null) for (_k => _vv in (@:checkr _req ?? throw "null pointer dereference").header) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L530"
                if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldname.validHeaderFieldName(_k?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L531"
                    _req._closeBody();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L532"
                    return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("net/http: invalid header field name %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L534"
                if (_vv != null) for (__12 => _v in _vv) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L535"
                    if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldvalue.validHeaderFieldValue(_v?.__copy__())) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L536"
                        _req._closeBody();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L538"
                        return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("net/http: invalid header field value for %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                    };
                };
            };
        };
        var _origReq = _req;
        var _cancelKey = (new go._internal.net.http.Http_t_cancelkey.T_cancelKey(_origReq) : go._internal.net.http.Http_t_cancelkey.T_cancelKey);
        _req = go._internal.net.http.Http__setuprewindbody._setupRewindBody(_req);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L548"
        {
            var _altRT = (_t._alternateRoundTripper(_req) : go._internal.net.http.Http_roundtripper.RoundTripper);
            if (_altRT != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L549"
                {
                    var __tmp__ = _altRT.roundTrip(_req), _resp:go.Ref<go._internal.net.http.Http_response.Response> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) != (({
                        final __t__ = go._internal.net.http.Http_errskipaltprotocol.errSkipAltProtocol;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L550"
                        return { _0 : _resp, _1 : _err };
                    };
                };
                var _err:go.Error = (null : go.Error);
                {
                    var __tmp__ = go._internal.net.http.Http__rewindbody._rewindBody(_req);
                    _req = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L554"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L555"
                    return { _0 : null, _1 : _err };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L558"
        if (!_isHTTP) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L559"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L560"
            return { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("unsupported protocol scheme" : go.GoString), _scheme?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L562"
        if ((((@:checkr _req ?? throw "null pointer dereference").method != (go.Go.str() : go.GoString)) && !go._internal.net.http.Http__validmethod._validMethod((@:checkr _req ?? throw "null pointer dereference").method?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L563"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L564"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("net/http: invalid method %q" : go.GoString), new go.AnyInterface((@:checkr _req ?? throw "null pointer dereference").method, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L566"
        if ((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L567"
            _req._closeBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L568"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http: no Host in request URL" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L571"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L572"
            {
                var __select__ = true;
                var __c__0 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = _ctx.done();
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L574"
                                _req._closeBody();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L575"
                                return { _0 : null, _1 : _ctx.err() };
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
            var _treq = (go.Go.setRef(({ request : _req, _trace : _trace, _cancelKey : _cancelKey?.__copy__() } : go._internal.net.http.Http_t_transportrequest.T_transportRequest), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transportrequestdott_transportrequest.__type__godot_internaldotnetdothttpdotHttp_t_transportrequestdotT_transportRequest })) : go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>);
            var __tmp__ = _t._connectMethodForRequest(_treq), _cm:go._internal.net.http.Http_t_connectmethod.T_connectMethod = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L582"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L583"
                _req._closeBody();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L584"
                return { _0 : null, _1 : _err };
            };
            var __tmp__ = _t._getConn(_treq, _cm?.__copy__()), _pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L592"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L593"
                _t._setReqCanceler(_cancelKey?.__copy__(), null);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L594"
                _req._closeBody();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L595"
                return { _0 : null, _1 : _err };
            };
            var _resp:go.Ref<go._internal.net.http.Http_response.Response> = (null : go.Ref<go._internal.net.http.Http_response.Response>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L599"
            if ((@:checkr _pconn ?? throw "null pointer dereference")._alt != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L601"
                _t._setReqCanceler(_cancelKey?.__copy__(), null);
                {
                    var __tmp__ = (@:checkr _pconn ?? throw "null pointer dereference")._alt.roundTrip(_req);
                    _resp = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
            } else {
                {
                    var __tmp__ = _pconn._roundTrip(_treq);
                    _resp = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L606"
            if (_err == null) {
                (@:checkr _resp ?? throw "null pointer dereference").request = _origReq;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L608"
                return { _0 : _resp, _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L612"
            if (go._internal.net.http.Http__http2isnocachedconnerror._http2isNoCachedConnError(_err)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L613"
                if (_t._removeIdleConn(_pconn)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L614"
                    _t._decConnsPerHost((@:checkr _pconn ?? throw "null pointer dereference")._cacheKey?.__copy__());
                };
            } else if (!_pconn._shouldRetryRequest(_req, _err)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L619"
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
                    }, _e = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        _err = _e._error;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L622"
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
                    }, _e = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        _err = _e._err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L625"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>), _1 : false };
                    }, _b = __tmp__._0, _ok = __tmp__._1;
                    if ((_ok && !(@:checkr _b ?? throw "null pointer dereference")._didClose : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L629"
                        _req._closeBody();
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L631"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L633"
            go._internal.net.http.Http__testhookroundtripretried._testHookRoundTripRetried();
            {
                var __tmp__ = go._internal.net.http.Http__rewindbody._rewindBody(_req);
                _req = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L637"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L638"
                return { _0 : null, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _alternateRoundTripper( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>):go._internal.net.http.Http_roundtripper.RoundTripper {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L505"
        if (!_t._useRegisteredProtocol(_req)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L506"
            return (null : go._internal.net.http.Http_roundtripper.RoundTripper);
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _t ?? throw "null pointer dereference")._altProto.load(), go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_roundtripperdotroundtripper.__type__godot_internaldotnetdothttpdotHttp_roundtripperdotRoundTripper })) : go.GoMap<go.GoString, go._internal.net.http.Http_roundtripper.RoundTripper>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.GoMap<go.GoString, go._internal.net.http.Http_roundtripper.RoundTripper>), _1 : false };
        }, _altProto = __tmp__._0, __12 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L509"
        return (_altProto[(@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme] ?? (null : go._internal.net.http.Http_roundtripper.RoundTripper));
    }
    @:keep
    @:tdfield
    static public function _useRegisteredProtocol( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L491"
        if ((((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme == ("https" : go.GoString)) && _req._requiresHTTP1() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L496"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L498"
        return true;
    }
    @:keep
    @:tdfield
    static public function _onceSetNextProtoDefaults( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):Void {}
    @:keep
    @:tdfield
    static public function _hasCustomTLSDialer( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L362"
        return (((@:checkr _t ?? throw "null pointer dereference").dialTLS != null) || ((@:checkr _t ?? throw "null pointer dereference").dialTLSContext != null) : Bool);
    }
    @:keep
    @:tdfield
    static public function clone( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):go.Ref<go._internal.net.http.Http_transport.Transport> {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L314"
        (@:checkr _t ?? throw "null pointer dereference")._nextProtoOnce.do_(_t._onceSetNextProtoDefaults);
        var _t2 = (go.Go.setRef(({ proxy : (@:checkr _t ?? throw "null pointer dereference").proxy, onProxyConnectResponse : (@:checkr _t ?? throw "null pointer dereference").onProxyConnectResponse, dialContext : (@:checkr _t ?? throw "null pointer dereference").dialContext, dial : (@:checkr _t ?? throw "null pointer dereference").dial, dialTLS : (@:checkr _t ?? throw "null pointer dereference").dialTLS, dialTLSContext : (@:checkr _t ?? throw "null pointer dereference").dialTLSContext, tLSHandshakeTimeout : (@:checkr _t ?? throw "null pointer dereference").tLSHandshakeTimeout, disableKeepAlives : (@:checkr _t ?? throw "null pointer dereference").disableKeepAlives, disableCompression : (@:checkr _t ?? throw "null pointer dereference").disableCompression, maxIdleConns : (@:checkr _t ?? throw "null pointer dereference").maxIdleConns, maxIdleConnsPerHost : (@:checkr _t ?? throw "null pointer dereference").maxIdleConnsPerHost, maxConnsPerHost : (@:checkr _t ?? throw "null pointer dereference").maxConnsPerHost, idleConnTimeout : (@:checkr _t ?? throw "null pointer dereference").idleConnTimeout, responseHeaderTimeout : (@:checkr _t ?? throw "null pointer dereference").responseHeaderTimeout, expectContinueTimeout : (@:checkr _t ?? throw "null pointer dereference").expectContinueTimeout, proxyConnectHeader : (@:checkr _t ?? throw "null pointer dereference").proxyConnectHeader.clone(), getProxyConnectHeader : (@:checkr _t ?? throw "null pointer dereference").getProxyConnectHeader, maxResponseHeaderBytes : (@:checkr _t ?? throw "null pointer dereference").maxResponseHeaderBytes, forceAttemptHTTP2 : (@:checkr _t ?? throw "null pointer dereference").forceAttemptHTTP2, writeBufferSize : (@:checkr _t ?? throw "null pointer dereference").writeBufferSize, readBufferSize : (@:checkr _t ?? throw "null pointer dereference").readBufferSize } : go._internal.net.http.Http_transport.Transport), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_transportdottransport.__type__godot_internaldotnetdothttpdotHttp_transportdotTransport })) : go.Ref<go._internal.net.http.Http_transport.Transport>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L338"
        if (({
            final value = (@:checkr _t ?? throw "null pointer dereference").tLSClientConfig;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            (@:checkr _t2 ?? throw "null pointer dereference").tLSClientConfig = (@:checkr _t ?? throw "null pointer dereference").tLSClientConfig.clone();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L341"
        if (!(@:checkr _t ?? throw "null pointer dereference")._tlsNextProtoWasNil) {
            var _npm = ({
                final x = new go.GoMap.GoStringMap<(go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper>();
                x.__defaultValue__ = () -> null;
                {};
                x;
            } : go.GoMap<go.GoString, (go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L343"
            if ((@:checkr _t ?? throw "null pointer dereference").tLSNextProto != null) for (_k => _v in (@:checkr _t ?? throw "null pointer dereference").tLSNextProto) {
                _npm[_k] = _v;
            };
            (@:checkr _t2 ?? throw "null pointer dereference").tLSNextProto = _npm;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L348"
        return _t2;
    }
    @:keep
    @:tdfield
    static public function _readBufferSize( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L306"
        if (((@:checkr _t ?? throw "null pointer dereference").readBufferSize > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L307"
            return (@:checkr _t ?? throw "null pointer dereference").readBufferSize;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L309"
        return (4096 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _writeBufferSize( _t:go.Ref<go._internal.net.http.Http_transport.Transport>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L299"
        if (((@:checkr _t ?? throw "null pointer dereference").writeBufferSize > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L300"
            return (@:checkr _t ?? throw "null pointer dereference").writeBufferSize;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L302"
        return (4096 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function roundTrip( _t:go.Ref<go._internal.net.http.Http_transport.Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_transport.Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L66"
        if (((((((@:checkr _t ?? throw "null pointer dereference").dial != null || (@:checkr _t ?? throw "null pointer dereference").dialContext != null : Bool) || (@:checkr _t ?? throw "null pointer dereference").dialTLS != null : Bool) || (@:checkr _t ?? throw "null pointer dereference").dialTLSContext != null : Bool) || go._internal.net.http.Http__jsfetchmissing._jsFetchMissing : Bool) || go._internal.net.http.Http__jsfetchdisabled._jsFetchDisabled : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L67"
            return _t._roundTrip(_req);
        };
        var _ac = (go._internal.syscall.js.Js_global.global().get(("AbortController" : go.GoString))?.__copy__() : go._internal.syscall.js.Js_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L71"
        if (!_ac.isUndefined()) {
            _ac = _ac.new_()?.__copy__();
        };
        var _opt = (go._internal.syscall.js.Js_global.global().get(("Object" : go.GoString)).new_()?.__copy__() : go._internal.syscall.js.Js_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L81"
        _opt.set(("method" : go.GoString), new go.AnyInterface((@:checkr _req ?? throw "null pointer dereference").method, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L82"
        _opt.set(("credentials" : go.GoString), new go.AnyInterface(("same-origin" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L83"
        {
            var _h = ((@:checkr _req ?? throw "null pointer dereference").header.get(("js.fetch:credentials" : go.GoString))?.__copy__() : go.GoString);
            if (_h != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L84"
                _opt.set(("credentials" : go.GoString), new go.AnyInterface(_h, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L85"
                (@:checkr _req ?? throw "null pointer dereference").header.del(("js.fetch:credentials" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L87"
        {
            var _h = ((@:checkr _req ?? throw "null pointer dereference").header.get(("js.fetch:mode" : go.GoString))?.__copy__() : go.GoString);
            if (_h != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L88"
                _opt.set(("mode" : go.GoString), new go.AnyInterface(_h, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L89"
                (@:checkr _req ?? throw "null pointer dereference").header.del(("js.fetch:mode" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L91"
        {
            var _h = ((@:checkr _req ?? throw "null pointer dereference").header.get(("js.fetch:redirect" : go.GoString))?.__copy__() : go.GoString);
            if (_h != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L92"
                _opt.set(("redirect" : go.GoString), new go.AnyInterface(_h, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L93"
                (@:checkr _req ?? throw "null pointer dereference").header.del(("js.fetch:redirect" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L95"
        if (!_ac.isUndefined()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L96"
            _opt.set(("signal" : go.GoString), new go.AnyInterface(go.Go.asInterface(_ac.get(("signal" : go.GoString)), _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue)));
        };
        var _headers = (go._internal.syscall.js.Js_global.global().get(("Headers" : go.GoString)).new_()?.__copy__() : go._internal.syscall.js.Js_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L99"
        if ((@:checkr _req ?? throw "null pointer dereference").header != null) for (_key => _values in (@:checkr _req ?? throw "null pointer dereference").header) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L100"
            if (_values != null) for (__12 => _value in _values) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L101"
                _headers.call(("append" : go.GoString), new go.AnyInterface(_key, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L104"
        _opt.set(("headers" : go.GoString), new go.AnyInterface(go.Go.asInterface(_headers, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L106"
        if ((@:checkr _req ?? throw "null pointer dereference").body != null) {
            var __tmp__ = go._internal.io.Io_readall.readAll((@:checkr _req ?? throw "null pointer dereference").body), _body:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L116"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L117"
                (@:checkr _req ?? throw "null pointer dereference").body.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L118"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L120"
            (@:checkr _req ?? throw "null pointer dereference").body.close();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L121"
            if ((_body.length) != ((0 : go.GoInt))) {
                var _buf = (go._internal.net.http.Http__uint8array._uint8Array.new_(new go.AnyInterface((_body.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__() : go._internal.syscall.js.Js_value.Value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L123"
                go._internal.syscall.js.Js_copybytestojs.copyBytesToJS(_buf?.__copy__(), _body);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L124"
                _opt.set(("body" : go.GoString), new go.AnyInterface(go.Go.asInterface(_buf, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue)));
            };
        };
        var _fetchPromise = (go._internal.syscall.js.Js_global.global().call(("fetch" : go.GoString), new go.AnyInterface(((@:checkr _req ?? throw "null pointer dereference").uRL.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go.Go.asInterface(_opt, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_valuedotvalue.__type__godot_internaldotsyscalldotjsdotJs_valuedotValue)))?.__copy__() : go._internal.syscall.js.Js_value.Value);
        var _respCh = (new go.Chan<go.Ref<go._internal.net.http.Http_response.Response>>((1 : go.GoInt).toBasic(), () -> (null : go.Ref<go._internal.net.http.Http_response.Response>)) : go.Chan<go.Ref<go._internal.net.http.Http_response.Response>>), _errCh = (new go.Chan<go.Error>((1 : go.GoInt).toBasic(), () -> (null : go.Error)) : go.Chan<go.Error>), _success:go._internal.syscall.js.Js_func.Func = ({} : go._internal.syscall.js.Js_func.Func), _failure:go._internal.syscall.js.Js_func.Func = ({} : go._internal.syscall.js.Js_func.Func);
        _success = go._internal.syscall.js.Js_funcof.funcOf(function(_this:go._internal.syscall.js.Js_value.Value, _args:go.Slice<go._internal.syscall.js.Js_value.Value>):go.AnyInterface {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L135"
            _success.release();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L136"
            _failure.release();
            var _result = (_args[(0 : go.GoInt)] : go._internal.syscall.js.Js_value.Value);
            var _header = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
            var _headersIt = (_result.get(("headers" : go.GoString)).call(("entries" : go.GoString))?.__copy__() : go._internal.syscall.js.Js_value.Value);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L142"
            while (true) {
                var _n = (_headersIt.call(("next" : go.GoString))?.__copy__() : go._internal.syscall.js.Js_value.Value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L144"
                if (_n.get(("done" : go.GoString)).bool_()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L145"
                    break;
                };
                var _pair = (_n.get(("value" : go.GoString))?.__copy__() : go._internal.syscall.js.Js_value.Value);
                var __tv0 = ((_pair.index((0 : go.GoInt)).string() : go.GoString)?.__copy__() : go.GoString), __tv1 = ((_pair.index((1 : go.GoInt)).string() : go.GoString)?.__copy__() : go.GoString);
var _value = __tv1, _key = __tv0;
                var _ck = (go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_key?.__copy__())?.__copy__() : go.GoString);
                _header[_ck] = ((_header[_ck] ?? (null : go.Slice<go.GoString>)).__append__(_value?.__copy__()) : go.Slice<go.GoString>);
            };
            var _contentLength = ((0i64 : go.GoInt64) : go.GoInt64);
            var _clHeader = (_header.get(("Content-Length" : go.GoString))?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L155"
            if (_clHeader != ((go.Go.str() : go.GoString))) {
                var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_clHeader?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _cl:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L158"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L159"
                    _errCh.__send__(go._internal.fmt.Fmt_errorf.errorf(("net/http: ill-formed Content-Length header: %v" : go.GoString), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L160"
                    return (null : go.AnyInterface);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L162"
                if ((_cl < (0i64 : go.GoInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L165"
                    _errCh.__send__(go._internal.fmt.Fmt_errorf.errorf(("net/http: invalid Content-Length header: %q" : go.GoString), new go.AnyInterface(_clHeader, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L166"
                    return (null : go.AnyInterface);
                };
                _contentLength = _cl;
            } else {
                _contentLength = (-1i64 : go.GoInt64);
            };
            var _b = (_result.get(("body" : go.GoString))?.__copy__() : go._internal.syscall.js.Js_value.Value);
            var _body:go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L178"
            if ((!_b.isUndefined() && !_b.isNull() : Bool)) {
                _body = go.Go.asInterface((go.Go.setRef(({ _stream : _b.call(("getReader" : go.GoString))?.__copy__() } : go._internal.net.http.Http_t_streamreader.T_streamReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_streamreaderdott_streamreader.__type__godot_internaldotnetdothttpdotHttp_t_streamreaderdotT_streamReader })) : go.Ref<go._internal.net.http.Http_t_streamreader.T_streamReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_streamreaderdott_streamreader.__type__godot_internaldotnetdothttpdotHttp_t_streamreaderdotT_streamReader }));
            } else {
                _body = go.Go.asInterface((go.Go.setRef(({ _arrayPromise : _result.call(("arrayBuffer" : go.GoString))?.__copy__() } : go._internal.net.http.Http_t_arrayreader.T_arrayReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_arrayreaderdott_arrayreader.__type__godot_internaldotnetdothttpdotHttp_t_arrayreaderdotT_arrayReader })) : go.Ref<go._internal.net.http.Http_t_arrayreader.T_arrayReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_arrayreaderdott_arrayreader.__type__godot_internaldotnetdothttpdotHttp_t_arrayreaderdotT_arrayReader }));
            };
            var _code = (_result.get(("status" : go.GoString)).int_() : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L187"
            _respCh.__send__((go.Go.setRef(({ status : go._internal.fmt.Fmt_sprintf.sprintf(("%d %s" : go.GoString), new go.AnyInterface(_code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(go._internal.net.http.Http_statustext.statusText(_code), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__(), statusCode : _code, header : _header, contentLength : _contentLength, body : _body, request : _req } : go._internal.net.http.Http_response.Response), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse })) : go.Ref<go._internal.net.http.Http_response.Response>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L196"
            return (null : go.AnyInterface);
        })?.__copy__();
        _failure = go._internal.syscall.js.Js_funcof.funcOf(function(_this:go._internal.syscall.js.Js_value.Value, _args:go.Slice<go._internal.syscall.js.Js_value.Value>):go.AnyInterface {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L199"
            _success.release();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L200"
            _failure.release();
            var _err = (_args[(0 : go.GoInt)] : go._internal.syscall.js.Js_value.Value);
            var _errMsg = ((_err.call(("toString" : go.GoString)).string() : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L208"
            {
                var _cause = (_err.get(("cause" : go.GoString))?.__copy__() : go._internal.syscall.js.Js_value.Value);
                if (!_cause.isUndefined()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L211"
                    if (!_cause.get(("toString" : go.GoString)).isUndefined()) {
                        _errMsg = (_errMsg + (((": " : go.GoString) + (_cause.call(("toString" : go.GoString)).string() : go.GoString)?.__copy__() : go.GoString))?.__copy__() : go.GoString);
                    } else if (_cause.type() == ((4 : go._internal.syscall.js.Js_type_.Type_))) {
                        _errMsg = (_errMsg + (((": " : go.GoString) + (_cause.string() : go.GoString)?.__copy__() : go.GoString))?.__copy__() : go.GoString);
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L217"
            _errCh.__send__(go._internal.fmt.Fmt_errorf.errorf(("net/http: fetch() failed: %s" : go.GoString), new go.AnyInterface(_errMsg, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L218"
            return (null : go.AnyInterface);
        })?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L221"
        _fetchPromise.call(("then" : go.GoString), new go.AnyInterface(go.Go.asInterface(_success, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc)), new go.AnyInterface(go.Go.asInterface(_failure, _internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotsyscalldotjsdotjs_funcdotfunc.__type__godot_internaldotsyscalldotjsdotJs_funcdotFunc)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L222"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = _req.context().done();
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L224"
                                if (!_ac.isUndefined()) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L226"
                                    _ac.call(("abort" : go.GoString));
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L228"
                                return { _0 : null, _1 : _req.context().err() };
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = _respCh;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _resp = __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L230"
                                return { _0 : _resp, _1 : (null : go.Error) };
                            };
                        };
                    } else if ({
                        if (__c__2 == null) {
                            __c__2 = _errCh;
                        };
                        __c__2 != null && __c__2.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _err = __c__2.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/roundtrip_js.go#L232"
                                return { _0 : null, _1 : _err };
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
            return { _0 : (null : go.Ref<go._internal.net.http.Http_response.Response>), _1 : (null : go.Error) };
        };
    }
}

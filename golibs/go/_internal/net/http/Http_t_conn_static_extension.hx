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
@:keep @:allow(go._internal.net.http.Http.T_conn_asInterface) class T_conn_static_extension {
    @:keep
    @:tdfield
    static public function _serve( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, _ctx:go._internal.context.Context_context.Context):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1859"
            {
                var _ra = ((@:checkr _c ?? throw "null pointer dereference")._rwc.remoteAddr() : go._internal.net.Net_addr.Addr);
                if (_ra != null) {
                    (@:checkr _c ?? throw "null pointer dereference")._remoteAddr = (_ra.string() : go.GoString)?.__copy__();
                };
            };
            _ctx = go._internal.context.Context_withvalue.withValue(_ctx, new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_localaddrcontextkey.localAddrContextKey, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey }))), ({
                final __t__ = (@:checkr _c ?? throw "null pointer dereference")._rwc.localAddr();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
            var _inFlightResponse:go.Ref<go._internal.net.http.Http_t_response.T_response> = (null : go.Ref<go._internal.net.http.Http_t_response.T_response>);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1865"
                        {
                            var _err = ({
                                final r = go.Go.recover_exception;
                                go.Go.recover_exception = null;
                                r;
                            } : go.AnyInterface);
                            if ((({
                                final value = _err;
                                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                            }) && (_err != ({
                                final __t__ = go._internal.net.http.Http_erraborthandler.errAbortHandler;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            })) : Bool)) {
                                {};
                                var _buf = (new go.Slice<go.GoUInt8>((65536 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                                _buf = (_buf.__slice__(0, go._internal.runtime.Runtime_stack.stack(_buf, false)) : go.Slice<go.GoUInt8>);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1869"
                                (@:checkr _c ?? throw "null pointer dereference")._server._logf(("http: panic serving %v: %v\n%s" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference")._remoteAddr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), _err, new go.AnyInterface(_buf, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1871"
                        if (({
                            final value = _inFlightResponse;
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        })) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1872"
                            (@:checkr _inFlightResponse ?? throw "null pointer dereference")._cancelCtx();
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1874"
                        if (!_c._hijacked()) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1875"
                            if (({
                                final value = _inFlightResponse;
                                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                            })) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1876"
                                (@:checkr (@:checkr _inFlightResponse ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._r._abortPendingRead();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1877"
                                (@:checkr _inFlightResponse ?? throw "null pointer dereference")._reqBody.close();
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1879"
                            _c._close();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1880"
                            _c._setState((@:checkr _c ?? throw "null pointer dereference")._rwc, (4 : go._internal.net.http.Http_connstate.ConnState), true);
                        };
                    };
                    a();
                }) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1884"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = (@:checkr _c ?? throw "null pointer dereference")._rwc;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })) : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>), _1 : false };
                }, _tlsConn = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    var _tlsTO = ((@:checkr _c ?? throw "null pointer dereference")._server._tlsHandshakeTimeout() : go._internal.time.Time_duration.Duration);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1886"
                    if ((_tlsTO > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                        var _dl = (go._internal.time.Time_now.now().add(_tlsTO)?.__copy__() : go._internal.time.Time_time.Time);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1888"
                        (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline(_dl?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1889"
                        (@:checkr _c ?? throw "null pointer dereference")._rwc.setWriteDeadline(_dl?.__copy__());
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1891"
                    {
                        var _err = (_tlsConn.handshakeContext(_ctx) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1895"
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
                                }, _re = __tmp__._0, _ok = __tmp__._1;
                                if (((_ok && _re.conn != null : Bool) && go._internal.net.http.Http__tlsrecordheaderlookslikehttp._tlsRecordHeaderLooksLikeHTTP(_re.recordHeader?.__copy__()) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1896"
                                    go._internal.io.Io_writestring.writeString(_re.conn, ("HTTP/1.0 400 Bad Request\r\n\r\nClient sent an HTTP request to an HTTPS server.\n" : go.GoString));
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1897"
                                    _re.conn.close();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1898"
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
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1900"
                            (@:checkr _c ?? throw "null pointer dereference")._server._logf(("http: TLS handshake error from %s: %v" : go.GoString), ({
                                final __t__ = (@:checkr _c ?? throw "null pointer dereference")._rwc.remoteAddr();
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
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
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1901"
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1904"
                    if ((_tlsTO > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1905"
                        (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1906"
                        (@:checkr _c ?? throw "null pointer dereference")._rwc.setWriteDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
                    };
                    (@:checkr _c ?? throw "null pointer dereference")._tlsState = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_connectionstate.ConnectionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState })) : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
                    {
                        var __tmp__ = _tlsConn.connectionState()?.__copy__();
                        var x = ((@:checkr _c ?? throw "null pointer dereference")._tlsState : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
                        x.version = __tmp__?.version;
                        x.handshakeComplete = __tmp__?.handshakeComplete;
                        x.didResume = __tmp__?.didResume;
                        x.cipherSuite = __tmp__?.cipherSuite;
                        x.negotiatedProtocol = __tmp__?.negotiatedProtocol;
                        x.negotiatedProtocolIsMutual = __tmp__?.negotiatedProtocolIsMutual;
                        x.serverName = __tmp__?.serverName;
                        x.peerCertificates = __tmp__?.peerCertificates;
                        x.verifiedChains = __tmp__?.verifiedChains;
                        x.signedCertificateTimestamps = __tmp__?.signedCertificateTimestamps;
                        x.oCSPResponse = __tmp__?.oCSPResponse;
                        x.tLSUnique = __tmp__?.tLSUnique;
                        x._ekm = __tmp__?._ekm;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1910"
                    {
                        var _proto = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._tlsState ?? throw "null pointer dereference").negotiatedProtocol?.__copy__() : go.GoString);
                        if (go._internal.net.http.Http__validnextproto._validNextProto(_proto?.__copy__())) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1911"
                            {
                                var _fn = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._server ?? throw "null pointer dereference").tLSNextProto[_proto] ?? null);
                                if (_fn != null) {
                                    var _h = (new go._internal.net.http.Http_t_initalpnrequest.T_initALPNRequest(_ctx, _tlsConn, (new go._internal.net.http.Http_t_serverhandler.T_serverHandler((@:checkr _c ?? throw "null pointer dereference")._server) : go._internal.net.http.Http_t_serverhandler.T_serverHandler)) : go._internal.net.http.Http_t_initalpnrequest.T_initALPNRequest);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1916"
                                    _c._setState((@:checkr _c ?? throw "null pointer dereference")._rwc, (1 : go._internal.net.http.Http_connstate.ConnState), false);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1917"
                                    _fn((@:checkr _c ?? throw "null pointer dereference")._server, _tlsConn, go.Go.asInterface(_h, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_initalpnrequestdott_initalpnrequest.__type__godot_internaldotnetdothttpdotHttp_t_initalpnrequestdotT_initALPNRequest));
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1919"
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
            };
            var __tmp__ = go._internal.context.Context_withcancel.withCancel(_ctx), _ctx:go._internal.context.Context_context.Context = __tmp__._0, _cancelCtx:go._internal.context.Context_cancelfunc.CancelFunc = __tmp__._1;
            (@:checkr _c ?? throw "null pointer dereference")._cancelCtx = _cancelCtx;
            {
                final __f__ = _cancelCtx;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _c ?? throw "null pointer dereference")._r = (go.Go.setRef(({ _conn : _c } : go._internal.net.http.Http_t_connreader.T_connReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connreaderdott_connreader.__type__godot_internaldotnetdothttpdotHttp_t_connreaderdotT_connReader })) : go.Ref<go._internal.net.http.Http_t_connreader.T_connReader>);
            (@:checkr _c ?? throw "null pointer dereference")._bufr = go._internal.net.http.Http__newbufioreader._newBufioReader(go.Go.asInterface((@:checkr _c ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_connreaderdott_connreader.__type__godot_internaldotnetdothttpdotHttp_t_connreaderdotT_connReader })));
            (@:checkr _c ?? throw "null pointer dereference")._bufw = go._internal.net.http.Http__newbufiowritersize._newBufioWriterSize(go.Go.asInterface((new go._internal.net.http.Http_t_checkconnerrorwriter.T_checkConnErrorWriter(_c) : go._internal.net.http.Http_t_checkconnerrorwriter.T_checkConnErrorWriter), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_checkconnerrorwriterdott_checkconnerrorwriter.__type__godot_internaldotnetdothttpdotHttp_t_checkconnerrorwriterdotT_checkConnErrorWriter), (4096 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1933"
            while (true) {
                var __tmp__ = _c._readRequest(_ctx), _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1935"
                if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._r ?? throw "null pointer dereference")._remain != ((@:checkr _c ?? throw "null pointer dereference")._server._initialReadLimitSize())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1937"
                    _c._setState((@:checkr _c ?? throw "null pointer dereference")._rwc, (1 : go._internal.net.http.Http_connstate.ConnState), true);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1939"
                if (_err != null) {
                    {};
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1942"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.net.http.Http__errtoolarge._errTooLarge;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        {};
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1950"
                        go._internal.fmt.Fmt_fprintf.fprintf((@:checkr _c ?? throw "null pointer dereference")._rwc, ("HTTP/1.1 431 Request Header Fields Too Large\r\nContent-Type: text/plain; charset=utf-8\r\nConnection: close\r\n\r\n431 Request Header Fields Too Large" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1951"
                        _c._closeWriteAndWait();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1952"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    } else if (go._internal.net.http.Http__isunsupportedteerror._isUnsupportedTEError(_err)) {
                        var _code = (501 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1963"
                        go._internal.fmt.Fmt_fprintf.fprintf((@:checkr _c ?? throw "null pointer dereference")._rwc, ("HTTP/1.1 %d %s%sUnsupported transfer encoding" : go.GoString), new go.AnyInterface(_code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(go._internal.net.http.Http_statustext.statusText(_code), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(("\r\nContent-Type: text/plain; charset=utf-8\r\nConnection: close\r\n\r\n" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1964"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    } else if (go._internal.net.http.Http__iscommonnetreaderror._isCommonNetReadError(_err)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1967"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1970"
                        {
                            var __tmp__ = @:castTranslate try {
                                { _0 : (go.Go.typeAssert(({
                                    final __t__ = _err;
                                    if (__t__ == null) {
                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                    } else {
                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                    };
                                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_statuserrordott_statuserror.__type__godot_internaldotnetdothttpdotHttp_t_statuserrordotT_statusError) : go._internal.net.http.Http_t_statuserror.T_statusError), _1 : true };
                            } catch(__exception__) {
                                { _0 : ({} : go._internal.net.http.Http_t_statuserror.T_statusError), _1 : false };
                            }, _v = __tmp__._0, _ok = __tmp__._1;
                            if (_ok) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1971"
                                go._internal.fmt.Fmt_fprintf.fprintf((@:checkr _c ?? throw "null pointer dereference")._rwc, ("HTTP/1.1 %d %s: %s%s%d %s: %s" : go.GoString), new go.AnyInterface(_v._code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(go._internal.net.http.Http_statustext.statusText(_v._code), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_v._text, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(("\r\nContent-Type: text/plain; charset=utf-8\r\nConnection: close\r\n\r\n" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_v._code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(go._internal.net.http.Http_statustext.statusText(_v._code), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_v._text, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1972"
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
                        var _publicErr = (("400 Bad Request" : go.GoString) : go.GoString);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1975"
                        go._internal.fmt.Fmt_fprintf.fprintf((@:checkr _c ?? throw "null pointer dereference")._rwc, (((("HTTP/1.1 " : go.GoString) + _publicErr?.__copy__() : go.GoString) + ("\r\nContent-Type: text/plain; charset=utf-8\r\nConnection: close\r\n\r\n" : go.GoString)?.__copy__() : go.GoString) + _publicErr?.__copy__() : go.GoString)?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1976"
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
                var _req = (@:checkr _w ?? throw "null pointer dereference")._req;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1982"
                if (_req._expectsContinue()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1983"
                    if ((_req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)) && ((@:checkr _req ?? throw "null pointer dereference").contentLength != (0i64 : go.GoInt64)) : Bool)) {
                        (@:checkr _req ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _readCloser : (@:checkr _req ?? throw "null pointer dereference").body, _resp : _w } : go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_expectcontinuereaderdott_expectcontinuereader.__type__godot_internaldotnetdothttpdotHttp_t_expectcontinuereaderdotT_expectContinueReader })) : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_expectcontinuereaderdott_expectcontinuereader.__type__godot_internaldotnetdothttpdotHttp_t_expectcontinuereaderdotT_expectContinueReader }));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1986"
                        (@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.store(true);
                    };
                } else if ((@:checkr _req ?? throw "null pointer dereference").header._get(("Expect" : go.GoString)) != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1989"
                    _w._sendExpectationFailed();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1990"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1993"
                (@:checkr _c ?? throw "null pointer dereference")._curReq.store(go.Go.pointer(_w));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1995"
                if (go._internal.net.http.Http__requestbodyremains._requestBodyRemains((@:checkr _req ?? throw "null pointer dereference").body)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1996"
                    go._internal.net.http.Http__registeronhiteof._registerOnHitEOF((@:checkr _req ?? throw "null pointer dereference").body, (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._r._startBackgroundRead);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1998"
                    (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._r._startBackgroundRead();
                };
                _inFlightResponse = _w;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2009"
                (new go._internal.net.http.Http_t_serverhandler.T_serverHandler((@:checkr _c ?? throw "null pointer dereference")._server) : go._internal.net.http.Http_t_serverhandler.T_serverHandler).serveHTTP(go.Go.asInterface(_w, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response })), (@:checkr _w ?? throw "null pointer dereference")._req);
                _inFlightResponse = null;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2011"
                (@:checkr _w ?? throw "null pointer dereference")._cancelCtx();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2012"
                if (_c._hijacked()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2013"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2015"
                _w._finishRequest();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2016"
                (@:checkr _c ?? throw "null pointer dereference")._rwc.setWriteDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2017"
                if (!_w._shouldReuseConnection()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2018"
                    if (((@:checkr _w ?? throw "null pointer dereference")._requestBodyLimitHit || _w._closedRequestBodyEarly() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2019"
                        _c._closeWriteAndWait();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2021"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2023"
                _c._setState((@:checkr _c ?? throw "null pointer dereference")._rwc, (2 : go._internal.net.http.Http_connstate.ConnState), true);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2024"
                (@:checkr _c ?? throw "null pointer dereference")._curReq.store(null);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2026"
                if (!(@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._doKeepAlives()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2031"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2034"
                {
                    var _d = ((@:checkr _c ?? throw "null pointer dereference")._server._idleTimeout() : go._internal.time.Time_duration.Duration);
                    if (_d != ((0i64 : go._internal.time.Time_duration.Duration))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2035"
                        (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline(go._internal.time.Time_now.now().add(_d)?.__copy__());
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2037"
                        (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2044"
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._bufr.peek((4 : go.GoInt)), __12:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2045"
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2048"
                (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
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
    static public function _getState( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>):{ var _0 : go._internal.net.http.Http_connstate.ConnState; var _1 : go.GoInt64; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        var _state = ((0 : go.GoInt) : go._internal.net.http.Http_connstate.ConnState), _unixSec = (0 : go.GoInt64);
        var _packedState = ((@:checkr _c ?? throw "null pointer dereference")._curState.load() : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1817"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_connstate.ConnState; var _1 : go.GoInt64; } = { _0 : ((_packedState & (255i64 : go.GoUInt64) : go.GoUInt64) : go._internal.net.http.Http_connstate.ConnState), _1 : ((_packedState >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64) };
            _state = __tmp__._0;
            _unixSec = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _setState( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, _nc:go._internal.net.Net_conn.Conn, _state:go._internal.net.http.Http_connstate.ConnState, _runHook:Bool):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        var _srv = (@:checkr _c ?? throw "null pointer dereference")._server;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1796"
        {
            final __value__ = _state;
            if (__value__ == ((0 : go._internal.net.http.Http_connstate.ConnState))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1798"
                _srv._trackConn(_c, true);
            } else if (__value__ == ((3 : go._internal.net.http.Http_connstate.ConnState)) || __value__ == ((4 : go._internal.net.http.Http_connstate.ConnState))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1800"
                _srv._trackConn(_c, false);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1802"
        if (((_state > (255 : go._internal.net.http.Http_connstate.ConnState) : Bool) || (_state < (0 : go._internal.net.http.Http_connstate.ConnState) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1803"
            throw new go.AnyInterface(("internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _packedState = (((go._internal.time.Time_now.now().unix() << (8i64 : go.GoUInt64) : go.GoInt64) : go.GoUInt64) | (_state : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1806"
        (@:checkr _c ?? throw "null pointer dereference")._curState.store(_packedState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1807"
        if (!_runHook) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1808"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1810"
        {
            var _hook = ((@:checkr _srv ?? throw "null pointer dereference").connState : (go._internal.net.Net_conn.Conn, go._internal.net.http.Http_connstate.ConnState) -> Void);
            if (_hook != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1811"
                _hook(_nc, _state);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _closeWriteAndWait( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1771"
        _c._finalFlush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1772"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _c ?? throw "null pointer dereference")._rwc;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_closewriterdott_closewriter.__type__godot_internaldotnetdothttpdotHttp_t_closewriterdotT_closeWriter) : go._internal.net.http.Http_t_closewriter.T_closeWriter), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.http.Http_t_closewriter.T_closeWriter), _1 : false };
            }, _tcp = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1773"
                _tcp.closeWrite();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1775"
        go._internal.time.Time_sleep.sleep((500000000i64 : go._internal.time.Time_duration.Duration));
    }
    @:keep
    @:tdfield
    static public function _close( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1745"
        _c._finalFlush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1746"
        (@:checkr _c ?? throw "null pointer dereference")._rwc.close();
    }
    @:keep
    @:tdfield
    static public function _finalFlush( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>):Void {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1727"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._bufr;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1730"
            go._internal.net.http.Http__putbufioreader._putBufioReader((@:checkr _c ?? throw "null pointer dereference")._bufr);
            (@:checkr _c ?? throw "null pointer dereference")._bufr = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1734"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._bufw;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1735"
            (@:checkr _c ?? throw "null pointer dereference")._bufw.flush();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1738"
            go._internal.net.http.Http__putbufiowriter._putBufioWriter((@:checkr _c ?? throw "null pointer dereference")._bufw);
            (@:checkr _c ?? throw "null pointer dereference")._bufw = null;
        };
    }
    @:keep
    @:tdfield
    static public function _readRequest( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, _ctx:go._internal.context.Context_context.Context):{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _w = (null : go.Ref<go._internal.net.http.Http_t_response.T_response>), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L971"
            if (_c._hijacked()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L972"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http_errhijacked.errHijacked };
                    _w = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            var _wholeReqDeadline:go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time), _hdrDeadline:go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
            var _t0 = (go._internal.time.Time_now.now()?.__copy__() : go._internal.time.Time_time.Time);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L980"
            {
                var _d = ((@:checkr _c ?? throw "null pointer dereference")._server._readHeaderTimeout() : go._internal.time.Time_duration.Duration);
                if ((_d > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                    _hdrDeadline = _t0.add(_d)?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L983"
            {
                var _d = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._server ?? throw "null pointer dereference").readTimeout : go._internal.time.Time_duration.Duration);
                if ((_d > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                    _wholeReqDeadline = _t0.add(_d)?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L986"
            (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline(_hdrDeadline?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L987"
            {
                var _d = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._server ?? throw "null pointer dereference").writeTimeout : go._internal.time.Time_duration.Duration);
                if ((_d > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                    {
                        __deferstack__.unshift({ ran : false, f : () -> ({
                            var a = function():Void {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L989"
                                (@:checkr _c ?? throw "null pointer dereference")._rwc.setWriteDeadline(go._internal.time.Time_now.now().add(_d)?.__copy__());
                            };
                            a();
                        }) });
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L993"
            (@:checkr _c ?? throw "null pointer dereference")._r._setReadLimit((@:checkr _c ?? throw "null pointer dereference")._server._initialReadLimitSize());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L994"
            if ((@:checkr _c ?? throw "null pointer dereference")._lastMethod == (("POST" : go.GoString))) {
                var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._bufr.peek((4 : go.GoInt)), _peek:go.Slice<go.GoUInt8> = __tmp__._0, __12:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L997"
                (@:checkr _c ?? throw "null pointer dereference")._bufr.discard(go._internal.net.http.Http__numleadingcrorlf._numLeadingCRorLF(_peek));
            };
            var __tmp__ = go._internal.net.http.Http__readrequest._readRequest((@:checkr _c ?? throw "null pointer dereference")._bufr), _req:go.Ref<go._internal.net.http.Http_request.Request> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1000"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1001"
                if ((@:checkr _c ?? throw "null pointer dereference")._r._hitReadLimit()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1002"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__errtoolarge._errTooLarge };
                            _w = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _w = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1004"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                        _w = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _w = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1007"
            if (!go._internal.net.http.Http__http1serversupportsrequest._http1ServerSupportsRequest(_req)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1008"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((new go._internal.net.http.Http_t_statuserror.T_statusError((505 : go.GoInt), ("unsupported protocol version" : go.GoString)) : go._internal.net.http.Http_t_statuserror.T_statusError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_statuserrordott_statuserror.__type__godot_internaldotnetdothttpdotHttp_t_statuserrordotT_statusError) };
                        _w = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _w = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            (@:checkr _c ?? throw "null pointer dereference")._lastMethod = (@:checkr _req ?? throw "null pointer dereference").method?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1012"
            (@:checkr _c ?? throw "null pointer dereference")._r._setInfiniteReadLimit();
            var __tmp__ = ((@:checkr _req ?? throw "null pointer dereference").header != null && (@:checkr _req ?? throw "null pointer dereference").header.__exists__(("Host" : go.GoString)) ? { _0 : (@:checkr _req ?? throw "null pointer dereference").header[("Host" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), _hosts:go.Slice<go.GoString> = __tmp__._0, _haveHost:Bool = __tmp__._1;
            var _isH2Upgrade = (_req._isH2Upgrade() : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1016"
            if ((((_req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)) && ((!_haveHost || (_hosts.length == (0 : go.GoInt)) : Bool)) : Bool) && !_isH2Upgrade : Bool) && ((@:checkr _req ?? throw "null pointer dereference").method != ("CONNECT" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1017"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badrequesterror._badRequestError(("missing required Host header" : go.GoString)) };
                        _w = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _w = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1019"
            if (((_hosts.length == (1 : go.GoInt)) && !_internal.golangdotorg.x.net.http.httpguts.Httpguts_validhostheader.validHostHeader(_hosts[(0 : go.GoInt)]?.__copy__()) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1020"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badrequesterror._badRequestError(("malformed Host header" : go.GoString)) };
                        _w = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _w = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1022"
            if ((@:checkr _req ?? throw "null pointer dereference").header != null) for (_k => _vv in (@:checkr _req ?? throw "null pointer dereference").header) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1023"
                if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldname.validHeaderFieldName(_k?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1024"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badrequesterror._badRequestError(("invalid header name" : go.GoString)) };
                            _w = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _w = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1026"
                if (_vv != null) for (__12 => _v in _vv) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1027"
                    if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldvalue.validHeaderFieldValue(_v?.__copy__())) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1028"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.net.http.Http__badrequesterror._badRequestError(("invalid header value" : go.GoString)) };
                                _w = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _w = __ret__._0;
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1032"
            if ((@:checkr _req ?? throw "null pointer dereference").header != null) (@:checkr _req ?? throw "null pointer dereference").header.__remove__(("Host" : go.GoString));
            var __tmp__ = go._internal.context.Context_withcancel.withCancel(_ctx), _ctx:go._internal.context.Context_context.Context = __tmp__._0, _cancelCtx:go._internal.context.Context_cancelfunc.CancelFunc = __tmp__._1;
            (@:checkr _req ?? throw "null pointer dereference")._ctx = _ctx;
            (@:checkr _req ?? throw "null pointer dereference").remoteAddr = (@:checkr _c ?? throw "null pointer dereference")._remoteAddr?.__copy__();
            (@:checkr _req ?? throw "null pointer dereference").tLS = (@:checkr _c ?? throw "null pointer dereference")._tlsState;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1038"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = (@:checkr _req ?? throw "null pointer dereference").body;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body })) : go.Ref<go._internal.net.http.Http_t_body.T_body>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.net.http.Http_t_body.T_body>), _1 : false };
                }, _body = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    (@:checkr _body ?? throw "null pointer dereference")._doEarlyClose = true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1043"
            if (!_hdrDeadline.equal(_wholeReqDeadline?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1044"
                (@:checkr _c ?? throw "null pointer dereference")._rwc.setReadDeadline(_wholeReqDeadline?.__copy__());
            };
            _w = (go.Go.setRef(({ _conn : _c, _cancelCtx : _cancelCtx, _req : _req, _reqBody : (@:checkr _req ?? throw "null pointer dereference").body, _handlerHeader : (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header), _contentLength : (-1i64 : go.GoInt64), _closeNotifyCh : (new go.Chan<Bool>((1 : go.GoInt).toBasic(), () -> false) : go.Chan<Bool>), _wants10KeepAlive : _req._wantsHttp10KeepAlive(), _wantsClose : _req._wantsClose() } : go._internal.net.http.Http_t_response.T_response), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response })) : go.Ref<go._internal.net.http.Http_t_response.T_response>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1062"
            if (_isH2Upgrade) {
                (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
            };
            (@:checkr _w ?? throw "null pointer dereference")._cw._res = _w;
            (@:checkr _w ?? throw "null pointer dereference")._w = go._internal.net.http.Http__newbufiowritersize._newBufioWriterSize(go.Go.asInterface((go.Go.setRef((@:checkr _w ?? throw "null pointer dereference")._cw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_chunkwriterdott_chunkwriter.__type__godot_internaldotnetdothttpdotHttp_t_chunkwriterdotT_chunkWriter })) : go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_chunkwriterdott_chunkwriter.__type__godot_internaldotnetdothttpdotHttp_t_chunkwriterdotT_chunkWriter })), (2048 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1067"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_response.T_response>; var _1 : go.Error; } = { _0 : _w, _1 : (null : go.Error) };
                    _w = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
                _w = __ret__._0;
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
                return { _0 : _w, _1 : _err };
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
                return { _0 : _w, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _hijackLocked( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        var _rwc = (null : go._internal.net.Net_conn.Conn), _buf = (null : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L317"
        if ((@:checkr _c ?? throw "null pointer dereference")._hijackedv) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L318"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } = { _0 : (null : go._internal.net.Net_conn.Conn), _1 : null, _2 : go._internal.net.http.Http_errhijacked.errHijacked };
                _rwc = __tmp__._0;
                _buf = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L320"
        (@:checkr _c ?? throw "null pointer dereference")._r._abortPendingRead();
        (@:checkr _c ?? throw "null pointer dereference")._hijackedv = true;
        _rwc = (@:checkr _c ?? throw "null pointer dereference")._rwc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L324"
        _rwc.setDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
        _buf = go._internal.bufio.Bufio_newreadwriter.newReadWriter((@:checkr _c ?? throw "null pointer dereference")._bufr, go._internal.bufio.Bufio_newwriter.newWriter(_rwc));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L327"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._r ?? throw "null pointer dereference")._hasByte) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L328"
            {
                var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._bufr.peek(((@:checkr _c ?? throw "null pointer dereference")._bufr.buffered() + (1 : go.GoInt) : go.GoInt)), __12:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L329"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } = { _0 : (null : go._internal.net.Net_conn.Conn), _1 : null, _2 : go._internal.fmt.Fmt_errorf.errorf(("unexpected Peek failure reading buffered byte: %v" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })) };
                        _rwc = __tmp__._0;
                        _buf = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L332"
        _c._setState(_rwc, (3 : go._internal.net.http.Http_connstate.ConnState), true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L333"
        return { _0 : _rwc, _1 : _buf, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function _hijacked( _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn>):Bool {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_conn.T_conn> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L310"
            (@:checkr _c ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L312"
            {
                final __ret__:Bool = (@:checkr _c ?? throw "null pointer dereference")._hijackedv;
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
}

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
function _http2ConfigureServer(_s:go.Ref<go._internal.net.http.Http_server.Server>, _conf:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4061"
        if (({
            final value = _s;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4062"
            throw new go.AnyInterface(("nil *http.Server" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4064"
        if (({
            final value = _conf;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _conf = (go.Go.setRef(({} : go._internal.net.http.Http_t_http2server.T_http2Server), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverdott_http2server.__type__godot_internaldotnetdothttpdotHttp_t_http2serverdotT_http2Server })) : go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>);
        };
        (@:checkr _conf ?? throw "null pointer dereference")._state = (go.Go.setRef(({ _activeConns : ({
            final x = new go.GoMap.GoRefMap<go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>, go._internal.net.http.Http_t__struct_0.T__struct_0>();
            {};
            cast x;
        } : go.GoMap<go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>, go._internal.net.http.Http_t__struct_0.T__struct_0>) } : go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverinternalstatedott_http2serverinternalstate.__type__godot_internaldotnetdothttpdotHttp_t_http2serverinternalstatedotT_http2serverInternalState })) : go.Ref<go._internal.net.http.Http_t_http2serverinternalstate.T_http2serverInternalState>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4068"
        {
            var __tv0 = _s, __tv1 = _conf;
var _h2 = __tv1, _h1 = __tv0;
            if ((@:checkr _h2 ?? throw "null pointer dereference").idleTimeout == ((0i64 : go._internal.time.Time_duration.Duration))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4069"
                if ((@:checkr _h1 ?? throw "null pointer dereference").idleTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                    (@:checkr _h2 ?? throw "null pointer dereference").idleTimeout = (@:checkr _h1 ?? throw "null pointer dereference").idleTimeout;
                } else {
                    (@:checkr _h2 ?? throw "null pointer dereference").idleTimeout = (@:checkr _h1 ?? throw "null pointer dereference").readTimeout;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4075"
        _s.registerOnShutdown((@:checkr _conf ?? throw "null pointer dereference")._state._startGracefulShutdown);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4077"
        if (({
            final value = (@:checkr _s ?? throw "null pointer dereference").tLSConfig;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _s ?? throw "null pointer dereference").tLSConfig = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_config.Config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })) : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
        } else if ((((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").cipherSuites != null) && ((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").minVersion < (772 : go.GoUInt16) : Bool) : Bool)) {
            var _haveRequired = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4084"
            if ((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").cipherSuites != null) for (__12 => _cs in (@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").cipherSuites) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4085"
                {
                    final __value__ = _cs;
                    if (__value__ == ((49199 : go.GoUInt16)) || __value__ == ((49195 : go.GoUInt16))) {
                        _haveRequired = true;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4093"
            if (!_haveRequired) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4094"
                return go._internal.fmt.Fmt_errorf.errorf(("http2: TLSConfig.CipherSuites is missing an HTTP/2-required AES_128_GCM_SHA256 cipher (need at least one of TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 or TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256)" : go.GoString));
            };
        };
        (@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").preferServerCipherSuites = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4107"
        if (!go._internal.net.http.Http__http2strslicecontains._http2strSliceContains((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos, ("h2" : go.GoString))) {
            (@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos = ((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos.__append__(("h2" : go.GoString)) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4110"
        if (!go._internal.net.http.Http__http2strslicecontains._http2strSliceContains((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos, ("http/1.1" : go.GoString))) {
            (@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos = ((@:checkr (@:checkr _s ?? throw "null pointer dereference").tLSConfig ?? throw "null pointer dereference").nextProtos.__append__(("http/1.1" : go.GoString)) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4114"
        if ((@:checkr _s ?? throw "null pointer dereference").tLSNextProto == null) {
            (@:checkr _s ?? throw "null pointer dereference").tLSNextProto = ({
                final x = new go.GoMap.GoStringMap<(go.Ref<go._internal.net.http.Http_server.Server>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, go._internal.net.http.Http_handler.Handler) -> Void>();
                x.__defaultValue__ = () -> null;
                {};
                x;
            } : go.GoMap<go.GoString, (go.Ref<go._internal.net.http.Http_server.Server>, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, go._internal.net.http.Http_handler.Handler) -> Void>);
        };
        var _protoHandler = function(_hs:go.Ref<go._internal.net.http.Http_server.Server>, _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>, _h:go._internal.net.http.Http_handler.Handler):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4118"
            if (go._internal.net.http.Http__http2testhookonconn._http2testHookOnConn != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4119"
                go._internal.net.http.Http__http2testhookonconn._http2testHookOnConn();
            };
            var _ctx:go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
            {};
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4130"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _h;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_handlerdothandler.__type__godot_internaldotnetdothttpdotHttp_handlerdotHandler)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t__http2configureserver___localname___basecontexter_139945dott__http2configureserver___localname___basecontexter_139945.__type__godot_internaldotnetdothttpdotHttp_t__http2configureserver___localname___basecontexter_139945dotT__http2ConfigureServer___localname___baseContexter_139945) : go._internal.net.http.Http_t__http2configureserver___localname___basecontexter_139945.T__http2ConfigureServer___localname___baseContexter_139945), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.net.http.Http_t__http2configureserver___localname___basecontexter_139945.T__http2ConfigureServer___localname___baseContexter_139945), _1 : false };
                }, _bc = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    _ctx = _bc.baseContext();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4133"
            _conf.serveConn(go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })), (go.Go.setRef(({ context : _ctx, handler : _h, baseConfig : _hs } : go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serveconnoptsdott_http2serveconnopts.__type__godot_internaldotnetdothttpdotHttp_t_http2serveconnoptsdotT_http2ServeConnOpts })) : go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>));
        };
        (@:checkr _s ?? throw "null pointer dereference").tLSNextProto[("h2" : go.GoString)] = _protoHandler;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4140"
        return (null : go.Error);
    }

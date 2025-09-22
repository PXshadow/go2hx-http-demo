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
function _http2ConfigureTransports(_t1:go.Ref<go._internal.net.http.Http_transport.Transport>):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7313"
        return go._internal.net.http.Http__http2configuretransports._http2configureTransports(_t1);
    }
function _http2configureTransports(_t1:go.Ref<go._internal.net.http.Http_transport.Transport>):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>; var _1 : go.Error; } {
        var _connPool = (go.Go.setRef(({} : go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2clientConnPool })) : go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>);
        var _t2 = (go.Go.setRef(({ connPool : go.Go.asInterface((new go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool(_connPool) : go._internal.net.http.Http_t_http2nodialclientconnpool.T_http2noDialClientConnPool), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2nodialclientconnpooldott_http2nodialclientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2nodialclientconnpooldotT_http2noDialClientConnPool), _t1 : _t1 } : go._internal.net.http.Http_t_http2transport.T_http2Transport), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportdott_http2transport.__type__godot_internaldotnetdothttpdotHttp_t_http2transportdotT_http2Transport })) : go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>);
        (@:checkr _connPool ?? throw "null pointer dereference")._t = _t2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7323"
        {
            var _err = (go._internal.net.http.Http__http2registerhttpsprotocol._http2registerHTTPSProtocol(_t1, (new go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper(_t2) : go._internal.net.http.Http_t_http2nodialh2roundtripper.T_http2noDialH2RoundTripper)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7324"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7326"
        if (({
            final value = (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_config.Config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })) : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7329"
        if (!go._internal.net.http.Http__http2strslicecontains._http2strSliceContains((@:checkr (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig ?? throw "null pointer dereference").nextProtos, ("h2" : go.GoString))) {
            (@:checkr (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig ?? throw "null pointer dereference").nextProtos = ((new go.Slice<go.GoString>(1, 1, ...[("h2" : go.GoString)]).__setString__() : go.Slice<go.GoString>).__append__(...((@:checkr (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig ?? throw "null pointer dereference").nextProtos : Array<go.GoString>)) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7332"
        if (!go._internal.net.http.Http__http2strslicecontains._http2strSliceContains((@:checkr (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig ?? throw "null pointer dereference").nextProtos, ("http/1.1" : go.GoString))) {
            (@:checkr (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig ?? throw "null pointer dereference").nextProtos = ((@:checkr (@:checkr _t1 ?? throw "null pointer dereference").tLSClientConfig ?? throw "null pointer dereference").nextProtos.__append__(("http/1.1" : go.GoString)) : go.Slice<go.GoString>);
        };
        var _upgradeFn = function(_authority:go.GoString, _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):go._internal.net.http.Http_roundtripper.RoundTripper {
            var _addr = (go._internal.net.http.Http__http2authorityaddr._http2authorityAddr(("https" : go.GoString), _authority?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7337"
            {
                var __tmp__ = _connPool._addConnIfNeeded(_addr?.__copy__(), _t2, _c), _used:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7338"
                    {
                        {};
                        go.Go.routine(() -> _c.close());
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7339"
                    return go.Go.asInterface((new go._internal.net.http.Http_t_http2erringroundtripper.T_http2erringRoundTripper(_err) : go._internal.net.http.Http_t_http2erringroundtripper.T_http2erringRoundTripper), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2erringroundtripperdott_http2erringroundtripper.__type__godot_internaldotnetdothttpdotHttp_t_http2erringroundtripperdotT_http2erringRoundTripper);
                } else if (!_used) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7345"
                    {
                        {};
                        go.Go.routine(() -> _c.close());
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7347"
            return go.Go.asInterface(_t2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportdott_http2transport.__type__godot_internaldotnetdothttpdotHttp_t_http2transportdotT_http2Transport }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7349"
        {
            var _m = (@:checkr _t1 ?? throw "null pointer dereference").tLSNextProto;
            if ((_m.length) == ((0 : go.GoInt))) {
                (@:checkr _t1 ?? throw "null pointer dereference").tLSNextProto = ({
                    final x = new go.GoMap.GoStringMap<(go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper>();
                    x.__defaultValue__ = () -> null;
                    x.set(("h2" : go.GoString), _upgradeFn);
                    x;
                } : go.GoMap<go.GoString, (go.GoString, go.Ref<go._internal.crypto.tls.Tls_conn.Conn>) -> go._internal.net.http.Http_roundtripper.RoundTripper>);
            } else {
                _m[("h2" : go.GoString)] = _upgradeFn;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7356"
        return { _0 : _t2, _1 : (null : go.Error) };
    }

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
function _http2serverConnBaseContext(_c:go._internal.net.Net_conn.Conn, _opts:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>):{ var _0 : go._internal.context.Context_context.Context; var _1 : () -> Void; } {
        var _ctx = (null : go._internal.context.Context_context.Context), _cancel = null;
        {
            var __tmp__ = go._internal.context.Context_withcancel.withCancel(_opts._context());
            _ctx = @:tmpset0 __tmp__._0;
            _cancel = @:tmpset0 __tmp__._1;
        };
        _ctx = go._internal.context.Context_withvalue.withValue(_ctx, new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_localaddrcontextkey.localAddrContextKey, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey }))), ({
            final __t__ = _c.localAddr();
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4349"
        {
            var _hs = _opts._baseConfig();
            if (({
                final value = _hs;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                _ctx = go._internal.context.Context_withvalue.withValue(_ctx, new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_servercontextkey.serverContextKey, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_contextkeydott_contextkey.__type__godot_internaldotnetdothttpdotHttp_t_contextkeydotT_contextKey }))), new go.AnyInterface(go.Go.asInterface(_hs, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer }))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4352"
        return { _0 : _ctx, _1 : _cancel };
    }

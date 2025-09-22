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
function _http2h1ServerKeepAlivesDisabled(_hs:go.Ref<go._internal.net.http.Http_server.Server>):Bool {
        var _x:go.AnyInterface = new go.AnyInterface(go.Go.asInterface(_hs, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer })));
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7089"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_x, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t__http2h1serverkeepalivesdisabled___localname___i_235671dott__http2h1serverkeepalivesdisabled___localname___i_235671.__type__godot_internaldotnetdothttpdotHttp_t__http2h1serverkeepalivesdisabled___localname___i_235671dotT__http2h1ServerKeepAlivesDisabled___localname___I_235671) : go._internal.net.http.Http_t__http2h1serverkeepalivesdisabled___localname___i_235671.T__http2h1ServerKeepAlivesDisabled___localname___I_235671), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.http.Http_t__http2h1serverkeepalivesdisabled___localname___i_235671.T__http2h1ServerKeepAlivesDisabled___localname___I_235671), _1 : false };
            }, _hs = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7090"
                return !_hs._doKeepAlives();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7092"
        return false;
    }

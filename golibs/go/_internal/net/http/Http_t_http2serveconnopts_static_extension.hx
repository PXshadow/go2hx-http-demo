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
@:keep @:allow(go._internal.net.http.Http.T_http2ServeConnOpts_asInterface) class T_http2ServeConnOpts_static_extension {
    @:keep
    @:tdfield
    static public function _handler( _o:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>):go._internal.net.http.Http_handler.Handler {
        @:recv var _o:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4188"
        if (({
            final value = _o;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4189"
            if ((@:checkr _o ?? throw "null pointer dereference").handler != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4190"
                return (@:checkr _o ?? throw "null pointer dereference").handler;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4192"
            if ((({
                final value = (@:checkr _o ?? throw "null pointer dereference").baseConfig;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr (@:checkr _o ?? throw "null pointer dereference").baseConfig ?? throw "null pointer dereference").handler != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4193"
                return (@:checkr (@:checkr _o ?? throw "null pointer dereference").baseConfig ?? throw "null pointer dereference").handler;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4196"
        return go.Go.asInterface(go._internal.net.http.Http_defaultservemux.defaultServeMux, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_servemuxdotservemux.__type__godot_internaldotnetdothttpdotHttp_servemuxdotServeMux }));
    }
    @:keep
    @:tdfield
    static public function _baseConfig( _o:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>):go.Ref<go._internal.net.http.Http_server.Server> {
        @:recv var _o:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4181"
        if ((({
            final value = _o;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr _o ?? throw "null pointer dereference").baseConfig;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4182"
            return (@:checkr _o ?? throw "null pointer dereference").baseConfig;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4184"
        return (go.Go.setRef(({} : go._internal.net.http.Http_server.Server), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer })) : go.Ref<go._internal.net.http.Http_server.Server>);
    }
    @:keep
    @:tdfield
    static public function _context( _o:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>):go._internal.context.Context_context.Context {
        @:recv var _o:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4174"
        if ((({
            final value = _o;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr _o ?? throw "null pointer dereference").context != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4175"
            return (@:checkr _o ?? throw "null pointer dereference").context;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4177"
        return go._internal.context.Context_background.background();
    }
}

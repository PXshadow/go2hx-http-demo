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
@:structInit @:using(go._internal.net.http.Http_t_http2serveconnopts_static_extension.T_http2ServeConnOpts_static_extension) @:using(go._internal.net.http.Http_t_http2serveconnopts_static_extension.T_http2ServeConnOpts_static_extension) class T_http2ServeConnOpts {
    public var context : go._internal.context.Context_context.Context = (null : go._internal.context.Context_context.Context);
    public var baseConfig : go.Ref<go._internal.net.http.Http_server.Server> = (null : go.Ref<go._internal.net.http.Http_server.Server>);
    public var handler : go._internal.net.http.Http_handler.Handler = (null : go._internal.net.http.Http_handler.Handler);
    public var upgradeRequest : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var settings : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var sawClientPreface : Bool = false;
    public function new(?context:go._internal.context.Context_context.Context, ?baseConfig:go.Ref<go._internal.net.http.Http_server.Server>, ?handler:go._internal.net.http.Http_handler.Handler, ?upgradeRequest:go.Ref<go._internal.net.http.Http_request.Request>, ?settings:go.Slice<go.GoUInt8>, ?sawClientPreface:Bool) {
        if (context != null) this.context = context;
        if (baseConfig != null) this.baseConfig = baseConfig;
        if (handler != null) this.handler = handler;
        if (upgradeRequest != null) this.upgradeRequest = upgradeRequest;
        if (settings != null) this.settings = settings;
        if (sawClientPreface != null) this.sawClientPreface = sawClientPreface;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "context", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext }, optional : false }, { name : "baseConfig", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_serverdotserver.__type__godot_internaldotnetdothttpdotHttp_serverdotServer }) }, optional : false }, { name : "handler", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_handlerdothandler.__type__godot_internaldotnetdothttpdotHttp_handlerdotHandler }, optional : false }, { name : "upgradeRequest", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false }, { name : "settings", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "sawClientPreface", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_http2ServeConnOpts(context, baseConfig, handler, upgradeRequest, settings, sawClientPreface);
    }
}

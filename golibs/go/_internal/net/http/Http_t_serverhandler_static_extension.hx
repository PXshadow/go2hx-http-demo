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
@:keep @:allow(go._internal.net.http.Http.T_serverHandler_asInterface) class T_serverHandler_static_extension {
    @:keep
    @:tdfield
    static public function serveHTTP( _sh:go._internal.net.http.Http_t_serverhandler.T_serverHandler, _rw:go._internal.net.http.Http_responsewriter.ResponseWriter, _req:go.Ref<go._internal.net.http.Http_request.Request>):Void {
        @:recv var _sh:go._internal.net.http.Http_t_serverhandler.T_serverHandler = _sh?.__copy__();
        var _handler = ((@:checkr _sh._srv ?? throw "null pointer dereference").handler : go._internal.net.http.Http_handler.Handler);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2931"
        if (_handler == null) {
            _handler = go.Go.asInterface(go._internal.net.http.Http_defaultservemux.defaultServeMux, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_servemuxdotservemux.__type__godot_internaldotnetdothttpdotHttp_servemuxdotServeMux }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2934"
        if (((!(@:checkr _sh._srv ?? throw "null pointer dereference").disableGeneralOptionsHandler && (@:checkr _req ?? throw "null pointer dereference").requestURI == (("*" : go.GoString)) : Bool) && ((@:checkr _req ?? throw "null pointer dereference").method == ("OPTIONS" : go.GoString)) : Bool)) {
            _handler = go.Go.asInterface((new go._internal.net.http.Http_t_globaloptionshandler.T_globalOptionsHandler() : go._internal.net.http.Http_t_globaloptionshandler.T_globalOptionsHandler), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_globaloptionshandlerdott_globaloptionshandler.__type__godot_internaldotnetdothttpdotHttp_t_globaloptionshandlerdotT_globalOptionsHandler);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2938"
        _handler.serveHTTP(_rw, _req);
    }
}

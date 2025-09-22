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
@:keep @:allow(go._internal.net.http.Http.T_fileTransport_asInterface) class T_fileTransport_static_extension {
    @:keep
    @:tdfield
    static public function roundTrip( _t:go._internal.net.http.Http_t_filetransport.T_fileTransport, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _t:go._internal.net.http.Http_t_filetransport.T_fileTransport = _t?.__copy__();
        var _resp = (null : go.Ref<go._internal.net.http.Http_response.Response>), _err = (null : go.Error);
        var __tmp__ = go._internal.net.http.Http__newpopulateresponsewriter._newPopulateResponseWriter(), _rw:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse> = __tmp__._0, _resc:go.Chan<go.Ref<go._internal.net.http.Http_response.Response>> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L42"
        go.Go.routine(() -> ({
            var a = function():Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L43"
                _t._fh.serveHTTP(go.Go.asInterface(_rw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_populateresponsedott_populateresponse.__type__godot_internaldotnetdothttpdotHttp_t_populateresponsedotT_populateResponse })), _req);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L44"
                _rw._finish();
            };
            a();
        }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L46"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } = { _0 : _resc.__get__(), _1 : (null : go.Error) };
            _resp = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}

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
@:keep @:allow(go._internal.net.http.Http.T_http2writeGoAway_asInterface) class T_http2writeGoAway_static_extension {
    @:keep
    @:tdfield
    static public function _staysWithinBuffer( _:go.Ref<go._internal.net.http.Http_t_http2writegoaway.T_http2writeGoAway>, _max:go.GoInt):Bool {
        @:recv var _:go.Ref<go._internal.net.http.Http_t_http2writegoaway.T_http2writeGoAway> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10349"
        return false;
    }
    @:keep
    @:tdfield
    static public function _writeFrame( _p:go.Ref<go._internal.net.http.Http_t_http2writegoaway.T_http2writeGoAway>, _ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Error {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2writegoaway.T_http2writeGoAway> = _p;
        var _err = (_ctx.framer().writeGoAway((@:checkr _p ?? throw "null pointer dereference")._maxStreamID, (@:checkr _p ?? throw "null pointer dereference")._code, (null : go.Slice<go.GoUInt8>)) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10345"
        _ctx.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10346"
        return _err;
    }
}

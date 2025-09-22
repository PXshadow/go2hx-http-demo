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
@:keep @:allow(go._internal.net.http.Http.T_tlsHandshakeTimeoutError_asInterface) class T_tlsHandshakeTimeoutError_static_extension {
    @:keep
    @:tdfield
    static public function error( _:go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError):go.GoString {
        @:recv var _:go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2885"
        return ("net/http: TLS handshake timeout" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function temporary( _:go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError):Bool {
        @:recv var _:go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2884"
        return true;
    }
    @:keep
    @:tdfield
    static public function timeout( _:go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError):Bool {
        @:recv var _:go._internal.net.http.Http_t_tlshandshaketimeouterror.T_tlsHandshakeTimeoutError = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2883"
        return true;
    }
}

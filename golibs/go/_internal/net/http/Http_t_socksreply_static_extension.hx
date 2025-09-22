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
@:keep @:allow(go._internal.net.http.Http.T_socksReply_asInterface) class T_socksReply_static_extension {
    @:keep
    @:tdfield
    static public function string( _code:go._internal.net.http.Http_t_socksreply.T_socksReply):go.GoString {
        @:recv var _code:go._internal.net.http.Http_t_socksreply.T_socksReply = _code;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L197"
        {
            final __value__ = _code;
            if (__value__ == ((0 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L199"
                return ("succeeded" : go.GoString);
            } else if (__value__ == ((1 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L201"
                return ("general SOCKS server failure" : go.GoString);
            } else if (__value__ == ((2 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L203"
                return ("connection not allowed by ruleset" : go.GoString);
            } else if (__value__ == ((3 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L205"
                return ("network unreachable" : go.GoString);
            } else if (__value__ == ((4 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L207"
                return ("host unreachable" : go.GoString);
            } else if (__value__ == ((5 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L209"
                return ("connection refused" : go.GoString);
            } else if (__value__ == ((6 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L211"
                return ("TTL expired" : go.GoString);
            } else if (__value__ == ((7 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L213"
                return ("command not supported" : go.GoString);
            } else if (__value__ == ((8 : go._internal.net.http.Http_t_socksreply.T_socksReply))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L215"
                return ("address type not supported" : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L217"
                return (("unknown code: " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_code : go.GoInt))?.__copy__() : go.GoString)?.__copy__();
            };
        };
    }
}

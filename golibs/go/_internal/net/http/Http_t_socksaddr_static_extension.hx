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
@:keep @:allow(go._internal.net.http.Http.T_socksAddr_asInterface) class T_socksAddr_static_extension {
    @:keep
    @:tdfield
    static public function string( _a:go.Ref<go._internal.net.http.Http_t_socksaddr.T_socksAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.http.Http_t_socksaddr.T_socksAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L250"
        if (({
            final value = _a;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L251"
            return ("<nil>" : go.GoString);
        };
        var _port = (go._internal.strconv.Strconv_itoa.itoa((@:checkr _a ?? throw "null pointer dereference").port)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L254"
        if ((@:checkr _a ?? throw "null pointer dereference").iP == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L255"
            return go._internal.net.Net_joinhostport.joinHostPort((@:checkr _a ?? throw "null pointer dereference").name?.__copy__(), _port?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L257"
        return go._internal.net.Net_joinhostport.joinHostPort(((@:checkr _a ?? throw "null pointer dereference").iP.string() : go.GoString)?.__copy__(), _port?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function network( _a:go.Ref<go._internal.net.http.Http_t_socksaddr.T_socksAddr>):go.GoString {
        @:recv var _a:go.Ref<go._internal.net.http.Http_t_socksaddr.T_socksAddr> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L247"
        return ("socks" : go.GoString);
    }
}

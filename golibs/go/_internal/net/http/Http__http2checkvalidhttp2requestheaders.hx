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
function _http2checkValidHTTP2RequestHeaders(_h:go._internal.net.http.Http_header.Header):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7063"
        if (go._internal.net.http.Http__http2connheaders._http2connHeaders != null) for (__12 => _k in go._internal.net.http.Http__http2connheaders._http2connHeaders) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7064"
            {
                var __tmp__ = (_h != null && _h.__exists__(_k?.__copy__()) ? { _0 : _h[_k?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __13:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7065"
                    return go._internal.fmt.Fmt_errorf.errorf(("request header %q is not valid in HTTP/2" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                };
            };
        };
        var _te = (_h[("Te" : go.GoString)] ?? (null : go.Slice<go.GoString>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7069"
        if ((((_te.length) > (0 : go.GoInt) : Bool) && ((((_te.length) > (1 : go.GoInt) : Bool) || (((_te[(0 : go.GoInt)] != ("trailers" : go.GoString)) && (_te[(0 : go.GoInt)] != (go.Go.str() : go.GoString)) : Bool)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7070"
            return go._internal.errors.Errors_new_.new_(("request header \"TE\" may only be \"trailers\" in HTTP/2" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7072"
        return (null : go.Error);
    }

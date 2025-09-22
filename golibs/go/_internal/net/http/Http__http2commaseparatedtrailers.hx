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
function _http2commaSeparatedTrailers(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _keys = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), ((@:checkr _req ?? throw "null pointer dereference").trailer.length)).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8234"
        if ((@:checkr _req ?? throw "null pointer dereference").trailer != null) for (_k => _ in (@:checkr _req ?? throw "null pointer dereference").trailer) {
            _k = go._internal.net.http.Http__http2canonicalheader._http2canonicalHeader(_k?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8236"
            {
                final __value__ = _k;
                if (__value__ == (("Transfer-Encoding" : go.GoString)) || __value__ == (("Trailer" : go.GoString)) || __value__ == (("Content-Length" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8238"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid Trailer key %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                };
            };
            _keys = (_keys.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8242"
        if (((_keys.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8243"
            go._internal.sort.Sort_strings.strings(_keys);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8244"
            return { _0 : go._internal.strings.Strings_join.join(_keys, ("," : go.GoString))?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8246"
        return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }

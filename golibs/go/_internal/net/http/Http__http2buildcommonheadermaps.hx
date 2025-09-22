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
function _http2buildCommonHeaderMaps():Void {
        var _common = (new go.Slice<go.GoString>(57, 57, ...[
("accept" : go.GoString),
("accept-charset" : go.GoString),
("accept-encoding" : go.GoString),
("accept-language" : go.GoString),
("accept-ranges" : go.GoString),
("age" : go.GoString),
("access-control-allow-credentials" : go.GoString),
("access-control-allow-headers" : go.GoString),
("access-control-allow-methods" : go.GoString),
("access-control-allow-origin" : go.GoString),
("access-control-expose-headers" : go.GoString),
("access-control-max-age" : go.GoString),
("access-control-request-headers" : go.GoString),
("access-control-request-method" : go.GoString),
("allow" : go.GoString),
("authorization" : go.GoString),
("cache-control" : go.GoString),
("content-disposition" : go.GoString),
("content-encoding" : go.GoString),
("content-language" : go.GoString),
("content-length" : go.GoString),
("content-location" : go.GoString),
("content-range" : go.GoString),
("content-type" : go.GoString),
("cookie" : go.GoString),
("date" : go.GoString),
("etag" : go.GoString),
("expect" : go.GoString),
("expires" : go.GoString),
("from" : go.GoString),
("host" : go.GoString),
("if-match" : go.GoString),
("if-modified-since" : go.GoString),
("if-none-match" : go.GoString),
("if-unmodified-since" : go.GoString),
("last-modified" : go.GoString),
("link" : go.GoString),
("location" : go.GoString),
("max-forwards" : go.GoString),
("origin" : go.GoString),
("proxy-authenticate" : go.GoString),
("proxy-authorization" : go.GoString),
("range" : go.GoString),
("referer" : go.GoString),
("refresh" : go.GoString),
("retry-after" : go.GoString),
("server" : go.GoString),
("set-cookie" : go.GoString),
("strict-transport-security" : go.GoString),
("trailer" : go.GoString),
("transfer-encoding" : go.GoString),
("user-agent" : go.GoString),
("vary" : go.GoString),
("via" : go.GoString),
("www-authenticate" : go.GoString),
("x-forwarded-for" : go.GoString),
("x-forwarded-proto" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
        go._internal.net.http.Http__http2commonlowerheader._http2commonLowerHeader = (({
            final x = new go.GoMap.GoStringMap<go.GoString>();
            x.__defaultValue__ = () -> ("" : go.GoString);
            {};
            x;
        } : go.GoMap<go.GoString, go.GoString>) : go.GoMap<go.GoString, go.GoString>);
        go._internal.net.http.Http__http2commoncanonheader._http2commonCanonHeader = (({
            final x = new go.GoMap.GoStringMap<go.GoString>();
            x.__defaultValue__ = () -> ("" : go.GoString);
            {};
            x;
        } : go.GoMap<go.GoString, go.GoString>) : go.GoMap<go.GoString, go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3320"
        if (_common != null) for (__12 => _v in _common) {
            var _chk = (go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_v?.__copy__())?.__copy__() : go.GoString);
            go._internal.net.http.Http__http2commonlowerheader._http2commonLowerHeader[_chk] = _v?.__copy__();
            go._internal.net.http.Http__http2commoncanonheader._http2commonCanonHeader[_v] = _chk?.__copy__();
        };
    }

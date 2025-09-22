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
function _shouldCopyHeaderOnRedirect(_headerKey:go.GoString, _initial:go.Ref<go._internal.net.url.Url_url.URL>, _dest:go.Ref<go._internal.net.url.Url_url.URL>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L986"
        {
            final __value__ = go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_headerKey?.__copy__());
            if (__value__ == (("Authorization" : go.GoString)) || __value__ == (("Www-Authenticate" : go.GoString)) || __value__ == (("Cookie" : go.GoString)) || __value__ == (("Cookie2" : go.GoString))) {
                var _ihost = (go._internal.net.http.Http__idnaasciifromurl._idnaASCIIFromURL(_initial)?.__copy__() : go.GoString);
                var _dhost = (go._internal.net.http.Http__idnaasciifromurl._idnaASCIIFromURL(_dest)?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L1003"
                return go._internal.net.http.Http__isdomainorsubdomain._isDomainOrSubdomain(_dhost?.__copy__(), _ihost?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L1006"
        return true;
    }

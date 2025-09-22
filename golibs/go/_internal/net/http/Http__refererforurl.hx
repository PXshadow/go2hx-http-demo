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
function _refererForURL(_lastReq:go.Ref<go._internal.net.url.Url_url.URL>, _newReq:go.Ref<go._internal.net.url.Url_url.URL>, _explicitRef:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L153"
        if ((((@:checkr _lastReq ?? throw "null pointer dereference").scheme == ("https" : go.GoString)) && ((@:checkr _newReq ?? throw "null pointer dereference").scheme == ("http" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L154"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L156"
        if (_explicitRef != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L157"
            return _explicitRef?.__copy__();
        };
        var _referer = ((_lastReq.string() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L161"
        if (({
            final value = (@:checkr _lastReq ?? throw "null pointer dereference").user;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            var _auth = ((((@:checkr _lastReq ?? throw "null pointer dereference").user.string() : go.GoString) + ("@" : go.GoString)?.__copy__() : go.GoString)?.__copy__() : go.GoString);
            _referer = go._internal.strings.Strings_replace.replace(_referer?.__copy__(), _auth?.__copy__(), (go.Go.str() : go.GoString)?.__copy__(), (1 : go.GoInt))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L171"
        return _referer?.__copy__();
    }

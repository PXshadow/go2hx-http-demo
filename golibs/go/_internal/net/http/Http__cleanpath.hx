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
function _cleanPath(_p:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2342"
        if (_p == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2343"
            return ("/" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2345"
        if (_p[(0 : go.GoInt)] != ((47 : go.GoUInt8))) {
            _p = (("/" : go.GoString) + _p?.__copy__() : go.GoString)?.__copy__();
        };
        var _np = (go._internal.path.Path_clean.clean(_p?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2351"
        if (((_p[((_p.length) - (1 : go.GoInt) : go.GoInt)] == (47 : go.GoUInt8)) && (_np != ("/" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2353"
            if (((_p.length == ((_np.length) + (1 : go.GoInt) : go.GoInt)) && go._internal.strings.Strings_hasprefix.hasPrefix(_p?.__copy__(), _np?.__copy__()) : Bool)) {
                _np = _p?.__copy__();
            } else {
                _np = (_np + (("/" : go.GoString))?.__copy__() : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2359"
        return _np?.__copy__();
    }

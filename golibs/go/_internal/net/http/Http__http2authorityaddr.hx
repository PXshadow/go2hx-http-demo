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
function _http2authorityAddr(_scheme:go.GoString, _authority:go.GoString):go.GoString {
        var _addr = ("" : go.GoString);
        var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_authority?.__copy__()), _host:go.GoString = __tmp__._0, _port:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7604"
        if (_err != null) {
            _host = _authority?.__copy__();
            _port = (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7608"
        if (_port == ((go.Go.str() : go.GoString))) {
            _port = ("443" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7610"
            if (_scheme == (("http" : go.GoString))) {
                _port = ("80" : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7614"
        {
            var __tmp__ = _internal.golangdotorg.x.net.idna.Idna_toascii.toASCII(_host?.__copy__()), _a:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                _host = _a?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7618"
        if ((go._internal.strings.Strings_hasprefix.hasPrefix(_host?.__copy__(), ("[" : go.GoString)) && go._internal.strings.Strings_hassuffix.hasSuffix(_host?.__copy__(), ("]" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7619"
            return _addr = ((_host + (":" : go.GoString)?.__copy__() : go.GoString) + _port?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7621"
        return _addr = go._internal.net.Net_joinhostport.joinHostPort(_host?.__copy__(), _port?.__copy__())?.__copy__();
    }

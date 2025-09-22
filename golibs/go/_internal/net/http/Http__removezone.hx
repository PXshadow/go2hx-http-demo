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
function _removeZone(_host:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L776"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_host?.__copy__(), ("[" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L777"
            return _host?.__copy__();
        };
        var _i = (go._internal.strings.Strings_lastindex.lastIndex(_host?.__copy__(), ("]" : go.GoString)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L780"
        if ((_i < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L781"
            return _host?.__copy__();
        };
        var _j = (go._internal.strings.Strings_lastindex.lastIndex((_host.__slice__(0, _i) : go.GoString)?.__copy__(), ("%" : go.GoString)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L784"
        if ((_j < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L785"
            return _host?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L787"
        return ((_host.__slice__(0, _j) : go.GoString) + (_host.__slice__(_i) : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }

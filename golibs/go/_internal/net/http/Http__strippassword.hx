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
function _stripPassword(_u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        var __tmp__ = (@:checkr _u ?? throw "null pointer dereference").user.password(), __12:go.GoString = __tmp__._0, _passSet:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L1028"
        if (_passSet) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L1029"
            return go._internal.strings.Strings_replace.replace((_u.string() : go.GoString)?.__copy__(), (((@:checkr _u ?? throw "null pointer dereference").user.string() : go.GoString) + ("@" : go.GoString)?.__copy__() : go.GoString)?.__copy__(), ((@:checkr _u ?? throw "null pointer dereference").user.username() + (":***@" : go.GoString)?.__copy__() : go.GoString)?.__copy__(), (1 : go.GoInt))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L1031"
        return (_u.string() : go.GoString)?.__copy__();
    }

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
function serveFile(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _name:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L731"
        if (go._internal.net.http.Http__containsdotdot._containsDotDot((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L737"
            go._internal.net.http.Http_error.error(_w, ("invalid URL path" : go.GoString), (400 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L738"
            return;
        };
        var __tmp__ = go._internal.path.filepath.Filepath_split.split(_name?.__copy__()), _dir:go.GoString = __tmp__._0, _file:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L741"
        go._internal.net.http.Http__servefile._serveFile(_w, _r, go.Go.asInterface((_dir : go._internal.net.http.Http_dir.Dir), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_dirdotdir.__type__godot_internaldotnetdothttpdotHttp_dirdotDir), _file?.__copy__(), false);
    }

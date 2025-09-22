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
function _relevantCaller():go._internal.runtime.Runtime_frame.Frame {
        var _pc = (new go.Slice<go.GoUIntptr>((16 : go.GoInt).toBasic(), 0) : go.Slice<go.GoUIntptr>);
        var _n = (go._internal.runtime.Runtime_callers.callers((1 : go.GoInt), _pc) : go.GoInt);
        var _frames = go._internal.runtime.Runtime_callersframes.callersFrames((_pc.__slice__(0, _n) : go.Slice<go.GoUIntptr>));
        var _frame:go._internal.runtime.Runtime_frame.Frame = ({} : go._internal.runtime.Runtime_frame.Frame);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1132"
        while (true) {
            var __tmp__ = _frames.next(), _frame:go._internal.runtime.Runtime_frame.Frame = __tmp__._0, _more:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1134"
            if (!go._internal.strings.Strings_hasprefix.hasPrefix(_frame.function_?.__copy__(), ("net/http." : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1135"
                return _frame?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1137"
            if (!_more) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1138"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1141"
        return _frame?.__copy__();
    }

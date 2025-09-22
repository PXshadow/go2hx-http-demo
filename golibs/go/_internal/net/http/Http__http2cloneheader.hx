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
function _http2cloneHeader(_h:go._internal.net.http.Http_header.Header):go._internal.net.http.Http_header.Header {
        var _h2 = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header) : go._internal.net.http.Http_header.Header);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6769"
        if (_h != null) for (_k => _vv in _h) {
            var _vv2 = (new go.Slice<go.GoString>((_vv.length : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6771"
            _vv2.__copyTo__(_vv);
            _h2[_k] = _vv2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6774"
        return _h2;
    }

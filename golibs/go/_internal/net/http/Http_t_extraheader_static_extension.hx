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
@:keep @:allow(go._internal.net.http.Http.T_extraHeader_asInterface) class T_extraHeader_static_extension {
    @:keep
    @:tdfield
    static public function write( _h:go._internal.net.http.Http_t_extraheader.T_extraHeader, _w:go.Ref<go._internal.bufio.Bufio_writer.Writer>):Void {
        @:recv var _h:go._internal.net.http.Http_t_extraheader.T_extraHeader = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1226"
        if (_h._date != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1227"
            _w.write(go._internal.net.http.Http__headerdate._headerDate);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1228"
            _w.write(_h._date);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1229"
            _w.write(go._internal.net.http.Http__crlf._crlf);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1231"
        if (_h._contentLength != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1232"
            _w.write(go._internal.net.http.Http__headercontentlength._headerContentLength);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1233"
            _w.write(_h._contentLength);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1234"
            _w.write(go._internal.net.http.Http__crlf._crlf);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1236"
        if ((new go.Slice<go.GoString>(3, 3, ...[_h._contentType?.__copy__(), _h._connection?.__copy__(), _h._transferEncoding?.__copy__()]).__setString__() : go.Slice<go.GoString>) != null) for (_i => _v in (new go.Slice<go.GoString>(3, 3, ...[_h._contentType?.__copy__(), _h._connection?.__copy__(), _h._transferEncoding?.__copy__()]).__setString__() : go.Slice<go.GoString>)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1237"
            if (_v != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1238"
                _w.write(go._internal.net.http.Http__extraheaderkeys._extraHeaderKeys[(_i : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1239"
                _w.write(go._internal.net.http.Http__colonspace._colonSpace);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1240"
                _w.writeString(_v?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1241"
                _w.write(go._internal.net.http.Http__crlf._crlf);
            };
        };
    }
}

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
function serveContent(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _req:go.Ref<go._internal.net.http.Http_request.Request>, _name:go.GoString, _modtime:go._internal.time.Time_time.Time, _content:go._internal.io.Io_readseeker.ReadSeeker):Void {
        var _sizeFunc = (function():{ var _0 : go.GoInt64; var _1 : go.Error; } {
            var __tmp__ = _content.seek((0i64 : go.GoInt64), (2 : go.GoInt)), _size:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L197"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L198"
                return { _0 : (0i64 : go.GoInt64), _1 : go._internal.net.http.Http__errseeker._errSeeker };
            };
            {
                var __tmp__ = _content.seek((0i64 : go.GoInt64), (0 : go.GoInt));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L201"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L202"
                return { _0 : (0i64 : go.GoInt64), _1 : go._internal.net.http.Http__errseeker._errSeeker };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L204"
            return { _0 : _size, _1 : (null : go.Error) };
        } : () -> { var _0 : go.GoInt64; var _1 : go.Error; });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L206"
        go._internal.net.http.Http__servecontent._serveContent(_w, _req, _name?.__copy__(), _modtime?.__copy__(), _sizeFunc, _content);
    }

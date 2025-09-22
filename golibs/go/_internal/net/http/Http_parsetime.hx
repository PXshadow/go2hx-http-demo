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
function parseTime(_text:go.GoString):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        var _t = ({} : go._internal.time.Time_time.Time), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L130"
        if (go._internal.net.http.Http__timeformats._timeFormats != null) for (__12 => _layout in go._internal.net.http.Http__timeformats._timeFormats) {
            {
                var __tmp__ = go._internal.time.Time_parse.parse(_layout?.__copy__(), _text?.__copy__());
                _t = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L132"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L133"
                return { _0 : _t, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L136"
        return { _0 : _t, _1 : _err };
    }

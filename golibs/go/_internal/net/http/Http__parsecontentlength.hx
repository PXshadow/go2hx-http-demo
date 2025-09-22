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
function _parseContentLength(_cl:go.GoString):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        _cl = go._internal.net.textproto.Textproto_trimstring.trimString(_cl?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1045"
        if (_cl == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1046"
            return { _0 : (-1i64 : go.GoInt64), _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint(_cl?.__copy__(), (10 : go.GoInt), (63 : go.GoInt)), _n:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1049"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1050"
            return { _0 : (0i64 : go.GoInt64), _1 : go._internal.net.http.Http__badstringerror._badStringError(("bad Content-Length" : go.GoString), _cl?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1052"
        return { _0 : (_n : go.GoInt64), _1 : (null : go.Error) };
    }

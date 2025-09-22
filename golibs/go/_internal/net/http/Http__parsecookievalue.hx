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
function _parseCookieValue(_raw:go.GoString, _allowDoubleQuote:Bool):{ var _0 : go.GoString; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L452"
        if ((((_allowDoubleQuote && ((_raw.length) > (1 : go.GoInt) : Bool) : Bool) && _raw[(0 : go.GoInt)] == ((34 : go.GoUInt8)) : Bool) && (_raw[((_raw.length) - (1 : go.GoInt) : go.GoInt)] == (34 : go.GoUInt8)) : Bool)) {
            _raw = (_raw.__slice__((1 : go.GoInt), ((_raw.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L455"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_raw.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L456"
                if (!go._internal.net.http.Http__validcookievaluebyte._validCookieValueByte(_raw[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L457"
                    return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : false };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L460"
        return { _0 : _raw?.__copy__(), _1 : true };
    }

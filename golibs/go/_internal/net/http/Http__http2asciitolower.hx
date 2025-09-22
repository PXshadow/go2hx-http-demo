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
function _http2asciiToLower(_s:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } {
        var _lower = ("" : go.GoString), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L96"
        if (!go._internal.net.http.Http__http2isasciiprint._http2isASCIIPrint(_s?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L97"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
                _lower = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L99"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : go._internal.strings.Strings_tolower.toLower(_s?.__copy__())?.__copy__(), _1 : true };
            _lower = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }

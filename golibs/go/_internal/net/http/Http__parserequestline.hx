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
function _parseRequestLine(_line:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; var _3 : Bool; } {
        var _method = ("" : go.GoString), _requestURI = ("" : go.GoString), _proto = ("" : go.GoString), _ok = false;
        var __tmp__ = go._internal.strings.Strings_cut.cut(_line?.__copy__(), (" " : go.GoString)), _method:go.GoString = __tmp__._0, _rest:go.GoString = __tmp__._1, _ok1:Bool = __tmp__._2;
        var __tmp__ = go._internal.strings.Strings_cut.cut(_rest?.__copy__(), (" " : go.GoString)), _requestURI:go.GoString = __tmp__._0, _proto:go.GoString = __tmp__._1, _ok2:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L995"
        if ((!_ok1 || !_ok2 : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L996"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; var _3 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : (go.Go.str() : go.GoString)?.__copy__(), _3 : false };
                _method = __tmp__._0;
                _requestURI = __tmp__._1;
                _proto = __tmp__._2;
                _ok = __tmp__._3;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L998"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.GoString; var _3 : Bool; } = { _0 : _method?.__copy__(), _1 : _requestURI?.__copy__(), _2 : _proto?.__copy__(), _3 : true };
            _method = __tmp__._0;
            _requestURI = __tmp__._1;
            _proto = __tmp__._2;
            _ok = __tmp__._3;
            __tmp__;
        };
    }

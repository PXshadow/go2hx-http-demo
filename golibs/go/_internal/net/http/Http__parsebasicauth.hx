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
function _parseBasicAuth(_auth:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } {
        var _username = ("" : go.GoString), _password = ("" : go.GoString), _ok = false;
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L961"
        if ((((_auth.length) < ((("Basic " : go.GoString) : go.GoString).length) : Bool) || !go._internal.net.http.internal.ascii.Ascii_equalfold.equalFold((_auth.__slice__(0, ((("Basic " : go.GoString) : go.GoString).length)) : go.GoString)?.__copy__(), ("Basic " : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L962"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _username = __tmp__._0;
                _password = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.encoding.base64.Base64_stdencoding.stdEncoding.decodeString((_auth.__slice__(((("Basic " : go.GoString) : go.GoString).length)) : go.GoString)?.__copy__()), _c:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L965"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L966"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _username = __tmp__._0;
                _password = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var _cs = ((_c : go.GoString)?.__copy__() : go.GoString);
        {
            var __tmp__ = go._internal.strings.Strings_cut.cut(_cs?.__copy__(), (":" : go.GoString));
            _username = @:tmpset0 __tmp__._0?.__copy__();
            _password = @:tmpset0 __tmp__._1?.__copy__();
            _ok = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L970"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L971"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _username = __tmp__._0;
                _password = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L973"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : _username?.__copy__(), _1 : _password?.__copy__(), _2 : true };
            _username = __tmp__._0;
            _password = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }

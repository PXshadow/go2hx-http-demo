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
function parseHTTPVersion(_vers:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } {
        var _major = (0 : go.GoInt), _minor = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L794"
        {
            final __value__ = _vers;
            if (__value__ == (("HTTP/1.1" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L796"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (1 : go.GoInt), _1 : (1 : go.GoInt), _2 : true };
                    _major = __tmp__._0;
                    _minor = __tmp__._1;
                    _ok = __tmp__._2;
                    __tmp__;
                };
            } else if (__value__ == (("HTTP/1.0" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L798"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (1 : go.GoInt), _1 : (0 : go.GoInt), _2 : true };
                    _major = __tmp__._0;
                    _minor = __tmp__._1;
                    _ok = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L800"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_vers?.__copy__(), ("HTTP/" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L801"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : false };
                _major = __tmp__._0;
                _minor = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L803"
        if ((_vers.length) != (((("HTTP/X.Y" : go.GoString) : go.GoString).length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L804"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : false };
                _major = __tmp__._0;
                _minor = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L806"
        if (_vers[(6 : go.GoInt)] != ((46 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L807"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : false };
                _major = __tmp__._0;
                _minor = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint((_vers.__slice__((5 : go.GoInt), (6 : go.GoInt)) : go.GoString)?.__copy__(), (10 : go.GoInt), (0 : go.GoInt)), _maj:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L810"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L811"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : false };
                _major = __tmp__._0;
                _minor = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint((_vers.__slice__((7 : go.GoInt), (8 : go.GoInt)) : go.GoString)?.__copy__(), (10 : go.GoInt), (0 : go.GoInt)), _min:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L814"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L815"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : false };
                _major = __tmp__._0;
                _minor = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L817"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (_maj : go.GoInt), _1 : (_min : go.GoInt), _2 : true };
            _major = __tmp__._0;
            _minor = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }

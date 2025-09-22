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
function _scanETag(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _etag = ("" : go.GoString), _remain = ("" : go.GoString);
        _s = go._internal.net.textproto.Textproto_trimstring.trimString(_s?.__copy__())?.__copy__();
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L363"
        if (go._internal.strings.Strings_hasprefix.hasPrefix(_s?.__copy__(), ("W/" : go.GoString))) {
            _start = (2 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L366"
        if (((((_s.__slice__(_start) : go.GoString).length) < (2 : go.GoInt) : Bool) || (_s[(_start : go.GoInt)] != (34 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L367"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__() };
                _etag = __tmp__._0;
                _remain = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L371"
        {
            var _i = (_start + (1 : go.GoInt) : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L373"
                if (((_c == ((33 : go.GoUInt8)) || ((_c >= (35 : go.GoUInt8) : Bool) && (_c <= (126 : go.GoUInt8) : Bool) : Bool) : Bool) || (_c >= (128 : go.GoUInt8) : Bool) : Bool)) {} else if (_c == ((34 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L377"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (_s.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__(), _1 : (_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                        _etag = __tmp__._0;
                        _remain = __tmp__._1;
                        __tmp__;
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L379"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : (go.Go.str() : go.GoString).__copy__() };
                        _etag = __tmp__._0;
                        _remain = __tmp__._1;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L382"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__() };
            _etag = __tmp__._0;
            _remain = __tmp__._1;
            __tmp__;
        };
    }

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
function _parseRange(_s:go.GoString, _size:go.GoInt64):{ var _0 : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L888"
        if (_s == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L889"
            return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : (null : go.Error) };
        };
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L892"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_s?.__copy__(), ("bytes=" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L893"
            return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.errors.Errors_new_.new_(("invalid range" : go.GoString)) };
        };
        var _ranges:go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange> = (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>);
        var _noOverlap = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L897"
        if (go._internal.strings.Strings_split.split((_s.__slice__(((("bytes=" : go.GoString) : go.GoString).length)) : go.GoString)?.__copy__(), ("," : go.GoString)) != null) for (__12 => _ra in go._internal.strings.Strings_split.split((_s.__slice__((("bytes=" : go.GoString).length)) : go.GoString)?.__copy__(), ("," : go.GoString))) {
            _ra = go._internal.net.textproto.Textproto_trimstring.trimString(_ra?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L899"
            if (_ra == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L900"
                continue;
            };
            var __tmp__ = go._internal.strings.Strings_cut.cut(_ra?.__copy__(), ("-" : go.GoString)), _start:go.GoString = __tmp__._0, _end:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L903"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L904"
                return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.errors.Errors_new_.new_(("invalid range" : go.GoString)) };
            };
            {
                final __tmp__0 = go._internal.net.textproto.Textproto_trimstring.trimString(_start?.__copy__())?.__copy__();
                final __tmp__1 = go._internal.net.textproto.Textproto_trimstring.trimString(_end?.__copy__())?.__copy__();
                _start = @:binopAssign __tmp__0;
                _end = @:binopAssign __tmp__1;
            };
            var _r:go._internal.net.http.Http_t_httprange.T_httpRange = ({} : go._internal.net.http.Http_t_httprange.T_httpRange);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L908"
            if (_start == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L914"
                if (((_end == (go.Go.str() : go.GoString)) || (_end[(0 : go.GoInt)] == (45 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L915"
                    return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.errors.Errors_new_.new_(("invalid range" : go.GoString)) };
                };
                var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_end?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _i:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L918"
                if (((_i < (0i64 : go.GoInt64) : Bool) || (_err != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L919"
                    return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.errors.Errors_new_.new_(("invalid range" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L921"
                if ((_i > _size : Bool)) {
                    _i = _size;
                };
                _r._start = (_size - _i : go.GoInt64);
                _r._length = (_size - _r._start : go.GoInt64);
            } else {
                var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_start?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _i:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L928"
                if (((_err != null) || (_i < (0i64 : go.GoInt64) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L929"
                    return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.errors.Errors_new_.new_(("invalid range" : go.GoString)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L931"
                if ((_i >= _size : Bool)) {
                    _noOverlap = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L935"
                    continue;
                };
                _r._start = _i;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L938"
                if (_end == ((go.Go.str() : go.GoString))) {
                    _r._length = (_size - _r._start : go.GoInt64);
                } else {
                    var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_end?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _i:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L943"
                    if (((_err != null) || (_r._start > _i : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L944"
                        return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.errors.Errors_new_.new_(("invalid range" : go.GoString)) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L946"
                    if ((_i >= _size : Bool)) {
                        _i = (_size - (1i64 : go.GoInt64) : go.GoInt64);
                    };
                    _r._length = ((_i - _r._start : go.GoInt64) + (1i64 : go.GoInt64) : go.GoInt64);
                };
            };
            _ranges = (_ranges.__append__(_r?.__copy__()) : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L954"
        if ((_noOverlap && (_ranges.length == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L956"
            return { _0 : (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>), _1 : go._internal.net.http.Http__errnooverlap._errNoOverlap };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L958"
        return { _0 : _ranges, _1 : (null : go.Error) };
    }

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
function _fixLength(_isResponse:Bool, _status:go.GoInt, _requestMethod:go.GoString, _header:go._internal.net.http.Http_header.Header, _chunked:Bool):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _isRequest = (!_isResponse : Bool);
        var _contentLens = (_header[("Content-Length" : go.GoString)] ?? (null : go.Slice<go.GoString>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L674"
        if (((_contentLens.length) > (1 : go.GoInt) : Bool)) {
            var _first = (go._internal.net.textproto.Textproto_trimstring.trimString(_contentLens[(0 : go.GoInt)]?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L680"
            if ((_contentLens.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>) != null) for (__12 => _ct in (_contentLens.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L681"
                if (_first != (go._internal.net.textproto.Textproto_trimstring.trimString(_ct?.__copy__()))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L682"
                    return { _0 : (0i64 : go.GoInt64), _1 : go._internal.fmt.Fmt_errorf.errorf(("http: message cannot contain multiple Content-Length headers; got %q" : go.GoString), new go.AnyInterface(_contentLens, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })))) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L687"
            _header.del(("Content-Length" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L688"
            _header.add(("Content-Length" : go.GoString), _first?.__copy__());
            _contentLens = (_header[("Content-Length" : go.GoString)] ?? (null : go.Slice<go.GoString>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L694"
        if ((_isResponse && go._internal.net.http.Http__noresponsebodyexpected._noResponseBodyExpected(_requestMethod?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L695"
            return { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L697"
        if ((_status / (100 : go.GoInt) : go.GoInt) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L698"
            return { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L700"
        {
            final __value__ = _status;
            if (__value__ == ((204 : go.GoInt)) || __value__ == ((304 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L702"
                return { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L706"
        if (_chunked) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L707"
            return { _0 : (-1i64 : go.GoInt64), _1 : (null : go.Error) };
        };
        var _cl:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L712"
        if ((_contentLens.length) == ((1 : go.GoInt))) {
            _cl = go._internal.net.textproto.Textproto_trimstring.trimString(_contentLens[(0 : go.GoInt)]?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L715"
        if (_cl != ((go.Go.str() : go.GoString))) {
            var __tmp__ = go._internal.net.http.Http__parsecontentlength._parseContentLength(_cl?.__copy__()), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L717"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L718"
                return { _0 : (-1i64 : go.GoInt64), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L720"
            return { _0 : _n, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L722"
        _header.del(("Content-Length" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L724"
        if (_isRequest) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L732"
            return { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L736"
        return { _0 : (-1i64 : go.GoInt64), _1 : (null : go.Error) };
    }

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
function _fixTrailer(_header:go._internal.net.http.Http_header.Header, _chunked:Bool):{ var _0 : go._internal.net.http.Http_header.Header; var _1 : go.Error; } {
        var __tmp__ = (_header != null && _header.__exists__(("Trailer" : go.GoString)) ? { _0 : _header[("Trailer" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), _vv:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L763"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L764"
            return { _0 : null, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L766"
        if (!_chunked) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L774"
            return { _0 : null, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L776"
        _header.del(("Trailer" : go.GoString));
        var _trailer = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header) : go._internal.net.http.Http_header.Header);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L780"
        if (_vv != null) for (__12 => _v in _vv) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L781"
            go._internal.net.http.Http__foreachheaderelement._foreachHeaderElement(_v?.__copy__(), function(_key:go.GoString):Void {
                _key = go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_key?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L783"
                {
                    final __value__ = _key;
                    if (__value__ == (("Transfer-Encoding" : go.GoString)) || __value__ == (("Trailer" : go.GoString)) || __value__ == (("Content-Length" : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L785"
                        if (_err == null) {
                            _err = go._internal.net.http.Http__badstringerror._badStringError(("bad trailer key" : go.GoString), _key?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L787"
                            return;
                        };
                    };
                };
                _trailer[_key] = (null : go.Slice<go.GoString>);
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L793"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L794"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L796"
        if ((_trailer.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L797"
            return { _0 : null, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L799"
        return { _0 : _trailer, _1 : (null : go.Error) };
    }

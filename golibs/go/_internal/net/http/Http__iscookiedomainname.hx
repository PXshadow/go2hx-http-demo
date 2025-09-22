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
function _isCookieDomainName(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L333"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L334"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L336"
        if (((_s.length) > (255 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L337"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L340"
        if (_s[(0 : go.GoInt)] == ((46 : go.GoUInt8))) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var _last = ((46 : go.GoUInt8) : go.GoUInt8);
        var _ok = (false : Bool);
        var _partlen = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L347"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L349"
                if (((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool) || (((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool) : Bool)) {
                    _ok = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L355"
                    _partlen++;
                } else if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L358"
                    _partlen++;
                } else if (_c == ((45 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L361"
                    if (_last == ((46 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L362"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L364"
                    _partlen++;
                } else if (_c == ((46 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L367"
                    if (((_last == (46 : go.GoUInt8)) || (_last == (45 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L368"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L370"
                    if (((_partlen > (63 : go.GoInt) : Bool) || (_partlen == (0 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L371"
                        return false;
                    };
                    _partlen = (0 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L351"
                    return false;
                };
_last = _c;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L377"
        if (((_last == (45 : go.GoUInt8)) || (_partlen > (63 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L378"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L381"
        return _ok;
    }

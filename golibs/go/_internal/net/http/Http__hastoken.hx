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
function _hasToken(_v:go.GoString, _token:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L247"
        if ((((_token.length) > (_v.length) : Bool) || (_token == (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L248"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L250"
        if (_v == (_token)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L251"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L253"
        {
            var _sp = (0 : go.GoInt);
            while ((_sp <= ((_v.length) - (_token.length) : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L260"
                {
                    var _b = (_v[(_sp : go.GoInt)] : go.GoUInt8);
                    if (((_b != _token[(0 : go.GoInt)]) && ((_b | (32 : go.GoUInt8) : go.GoUInt8) != _token[(0 : go.GoInt)]) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L261"
                        {
                            _sp++;
                            continue;
                        };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L264"
                if (((_sp > (0 : go.GoInt) : Bool) && !go._internal.net.http.Http__istokenboundary._isTokenBoundary(_v[(_sp - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L265"
                    {
                        _sp++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L268"
                {
                    var _endPos = (_sp + (_token.length) : go.GoInt);
                    if (((_endPos != (_v.length)) && !go._internal.net.http.Http__istokenboundary._isTokenBoundary(_v[(_endPos : go.GoInt)]) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L269"
                        {
                            _sp++;
                            continue;
                        };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L271"
                if (go._internal.net.http.internal.ascii.Ascii_equalfold.equalFold((_v.__slice__(_sp, (_sp + (_token.length) : go.GoInt)) : go.GoString).__copy__(), _token.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L272"
                    return true;
                };
                _sp++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L275"
        return false;
    }

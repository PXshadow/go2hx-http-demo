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
function _readCookies(_h:go._internal.net.http.Http_header.Header, _filter:go.GoString):go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> {
        var _lines = (_h[("Cookie" : go.GoString)] ?? (null : go.Slice<go.GoString>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L279"
        if ((_lines.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L280"
            return (new go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>(0, 0, ...[]) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
        };
        var _cookies = (new go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>((0 : go.GoInt).toBasic(), ((_lines.length) + go._internal.strings.Strings_count.count(_lines[(0 : go.GoInt)]?.__copy__(), (";" : go.GoString)) : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L284"
        if (_lines != null) for (__12 => _line in _lines) {
            _line = go._internal.net.textproto.Textproto_trimstring.trimString(_line?.__copy__())?.__copy__();
            var _part:go.GoString = ("" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L288"
            while (((_line.length) > (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.strings.Strings_cut.cut(_line?.__copy__(), (";" : go.GoString));
                    _part = @:tmpset0 __tmp__._0?.__copy__();
                    _line = @:tmpset0 __tmp__._1?.__copy__();
                };
                _part = go._internal.net.textproto.Textproto_trimstring.trimString(_part?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L291"
                if (_part == ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L292"
                    continue;
                };
                var __tmp__ = go._internal.strings.Strings_cut.cut(_part?.__copy__(), ("=" : go.GoString)), _name:go.GoString = __tmp__._0, _val:go.GoString = __tmp__._1, __13:Bool = __tmp__._2;
                _name = go._internal.net.textproto.Textproto_trimstring.trimString(_name?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L296"
                if (!go._internal.net.http.Http__iscookienamevalid._isCookieNameValid(_name?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L297"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L299"
                if (((_filter != (go.Go.str() : go.GoString)) && (_filter != _name) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L300"
                    continue;
                };
                var __tmp__ = go._internal.net.http.Http__parsecookievalue._parseCookieValue(_val?.__copy__(), true), _val:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L303"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L304"
                    continue;
                };
                _cookies = (_cookies.__append__((go.Go.setRef(({ name : _name?.__copy__(), value : _val?.__copy__() } : go._internal.net.http.Http_cookie.Cookie), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_cookiedotcookie.__type__godot_internaldotnetdothttpdotHttp_cookiedotCookie })) : go.Ref<go._internal.net.http.Http_cookie.Cookie>)) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L309"
        return _cookies;
    }

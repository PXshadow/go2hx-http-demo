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
function _readSetCookies(_h:go._internal.net.http.Http_header.Header):go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> {
        var _cookieCount = ((_h[("Set-Cookie" : go.GoString)] ?? (null : go.Slice<go.GoString>)).length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L62"
        if (_cookieCount == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L63"
            return (new go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>(0, 0, ...[]) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
        };
        var _cookies = (new go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>((0 : go.GoInt).toBasic(), _cookieCount) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L66"
        if ((_h[("Set-Cookie" : go.GoString)] ?? (null : go.Slice<go.GoString>)) != null) for (__12 => _line in (_h[("Set-Cookie" : go.GoString)] ?? (null : go.Slice<go.GoString>))) {
            var _parts = go._internal.strings.Strings_split.split(go._internal.net.textproto.Textproto_trimstring.trimString(_line?.__copy__())?.__copy__(), (";" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L68"
            if (((_parts.length == (1 : go.GoInt)) && (_parts[(0 : go.GoInt)] == (go.Go.str() : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L69"
                continue;
            };
            _parts[(0 : go.GoInt)] = go._internal.net.textproto.Textproto_trimstring.trimString(_parts[(0 : go.GoInt)]?.__copy__())?.__copy__();
            var __tmp__ = go._internal.strings.Strings_cut.cut(_parts[(0 : go.GoInt)]?.__copy__(), ("=" : go.GoString)), _name:go.GoString = __tmp__._0, _value:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L73"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L74"
                continue;
            };
            _name = go._internal.net.textproto.Textproto_trimstring.trimString(_name?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L77"
            if (!go._internal.net.http.Http__iscookienamevalid._isCookieNameValid(_name?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L78"
                continue;
            };
            {
                var __tmp__ = go._internal.net.http.Http__parsecookievalue._parseCookieValue(_value?.__copy__(), true);
                _value = @:tmpset0 __tmp__._0?.__copy__();
                _ok = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L81"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L82"
                continue;
            };
            var _c = (go.Go.setRef(({ name : _name?.__copy__(), value : _value?.__copy__(), raw : _line?.__copy__() } : go._internal.net.http.Http_cookie.Cookie), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_cookiedotcookie.__type__godot_internaldotnetdothttpdotHttp_cookiedotCookie })) : go.Ref<go._internal.net.http.Http_cookie.Cookie>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L89"
            {
                var _i = (1 : go.GoInt);
                while ((_i < (_parts.length) : Bool)) {
                    _parts[(_i : go.GoInt)] = go._internal.net.textproto.Textproto_trimstring.trimString(_parts[(_i : go.GoInt)].__copy__()).__copy__();
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L91"
                    if ((_parts[(_i : go.GoInt)].length) == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L92"
                        {
                            _i++;
                            continue;
                        };
                    };
var __tmp__ = go._internal.strings.Strings_cut.cut(_parts[(_i : go.GoInt)].__copy__(), ("=" : go.GoString)), _attr:go.GoString = __tmp__._0, _val:go.GoString = __tmp__._1, __13:Bool = __tmp__._2;
var __tmp__ = go._internal.net.http.internal.ascii.Ascii_tolower.toLower(_attr.__copy__()), _lowerAttr:go.GoString = __tmp__._0, _isASCII:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L97"
                    if (!_isASCII) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L98"
                        {
                            _i++;
                            continue;
                        };
                    };
{
                        var __tmp__ = go._internal.net.http.Http__parsecookievalue._parseCookieValue(_val.__copy__(), false);
                        _val = @:tmpset0 __tmp__._0.__copy__();
                        _ok = @:tmpset0 __tmp__._1;
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L101"
                    if (!_ok) {
                        (@:checkr _c ?? throw "null pointer dereference").unparsed = ((@:checkr _c ?? throw "null pointer dereference").unparsed.__append__(_parts[(_i : go.GoInt)].__copy__()) : go.Slice<go.GoString>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L103"
                        {
                            _i++;
                            continue;
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L106"
                    {
                        var __continue__ = false;
                        var __switchIndex__ = -1;
                        var __run__ = true;
                        while (__run__) {
                            __run__ = false;
                            {
                                final __value__ = _lowerAttr;
                                if (__value__ == (("samesite" : go.GoString))) {
                                    var __tmp__ = go._internal.net.http.internal.ascii.Ascii_tolower.toLower(_val?.__copy__()), _lowerVal:go.GoString = __tmp__._0, _ascii:Bool = __tmp__._1;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L109"
                                    if (!_ascii) {
                                        (@:checkr _c ?? throw "null pointer dereference").sameSite = (1 : go._internal.net.http.Http_samesite.SameSite);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L111"
                                        {
                                            __continue__ = true;
                                            break;
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L113"
                                    {
                                        final __value__ = _lowerVal;
                                        if (__value__ == (("lax" : go.GoString))) {
                                            (@:checkr _c ?? throw "null pointer dereference").sameSite = (2 : go._internal.net.http.Http_samesite.SameSite);
                                        } else if (__value__ == (("strict" : go.GoString))) {
                                            (@:checkr _c ?? throw "null pointer dereference").sameSite = (3 : go._internal.net.http.Http_samesite.SameSite);
                                        } else if (__value__ == (("none" : go.GoString))) {
                                            (@:checkr _c ?? throw "null pointer dereference").sameSite = (4 : go._internal.net.http.Http_samesite.SameSite);
                                        } else {
                                            (@:checkr _c ?? throw "null pointer dereference").sameSite = (1 : go._internal.net.http.Http_samesite.SameSite);
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L123"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                } else if (__value__ == (("secure" : go.GoString))) {
                                    (@:checkr _c ?? throw "null pointer dereference").secure = true;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L126"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                } else if (__value__ == (("httponly" : go.GoString))) {
                                    (@:checkr _c ?? throw "null pointer dereference").httpOnly = true;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L129"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                } else if (__value__ == (("domain" : go.GoString))) {
                                    (@:checkr _c ?? throw "null pointer dereference").domain = _val?.__copy__();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L132"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                } else if (__value__ == (("max-age" : go.GoString))) {
                                    var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_val?.__copy__()), _secs:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L135"
                                    if (((_err != null) || (_secs != ((0 : go.GoInt)) && _val[(0 : go.GoInt)] == ((48 : go.GoUInt8)) : Bool) : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L136"
                                        break;
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L138"
                                    if ((_secs <= (0 : go.GoInt) : Bool)) {
                                        _secs = (-1 : go.GoInt);
                                    };
                                    (@:checkr _c ?? throw "null pointer dereference").maxAge = _secs;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L142"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                } else if (__value__ == (("expires" : go.GoString))) {
                                    (@:checkr _c ?? throw "null pointer dereference").rawExpires = _val?.__copy__();
                                    var __tmp__ = go._internal.time.Time_parse.parse(("Mon, 02 Jan 2006 15:04:05 MST" : go.GoString), _val?.__copy__()), _exptime:go._internal.time.Time_time.Time = __tmp__._0, _err:go.Error = __tmp__._1;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L146"
                                    if (_err != null) {
                                        {
                                            var __tmp__ = go._internal.time.Time_parse.parse(("Mon, 02-Jan-2006 15:04:05 MST" : go.GoString), _val?.__copy__());
                                            _exptime = @:tmpset0 __tmp__._0?.__copy__();
                                            _err = @:tmpset0 __tmp__._1;
                                        };
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L148"
                                        if (_err != null) {
                                            (@:checkr _c ?? throw "null pointer dereference").expires = (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time);
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L150"
                                            break;
                                        };
                                    };
                                    (@:checkr _c ?? throw "null pointer dereference").expires = _exptime.uTC()?.__copy__();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L154"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                } else if (__value__ == (("path" : go.GoString))) {
                                    (@:checkr _c ?? throw "null pointer dereference").path = _val?.__copy__();
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L157"
                                    {
                                        __continue__ = true;
                                        break;
                                    };
                                    break;
                                };
                            };
                            break;
                        };
                        if (__continue__) {
                            _i++;
                            continue;
                        };
                    };
(@:checkr _c ?? throw "null pointer dereference").unparsed = ((@:checkr _c ?? throw "null pointer dereference").unparsed.__append__(_parts[(_i : go.GoInt)].__copy__()) : go.Slice<go.GoString>);
                    _i++;
                };
            };
            _cookies = (_cookies.__append__(_c) : go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L163"
        return _cookies;
    }

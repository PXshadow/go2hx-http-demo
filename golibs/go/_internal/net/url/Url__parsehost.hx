package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _parseHost(_host:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L617"
        if (go._internal.strings.Strings_hasprefix.hasPrefix(_host?.__copy__(), ("[" : go.GoString))) {
            var _i = (go._internal.strings.Strings_lastindex.lastIndex(_host?.__copy__(), ("]" : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L621"
            if ((_i < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L622"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("missing \']\' in host" : go.GoString)) };
            };
            var _colonPort = ((_host.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L625"
            if (!go._internal.net.url.Url__validoptionalport._validOptionalPort(_colonPort?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L626"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid port %q after host" : go.GoString), new go.AnyInterface(_colonPort, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
            };
            var _zone = (go._internal.strings.Strings_index.index((_host.__slice__(0, _i) : go.GoString)?.__copy__(), ("%25" : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L636"
            if ((_zone >= (0 : go.GoInt) : Bool)) {
                var __tmp__ = go._internal.net.url.Url__unescape._unescape((_host.__slice__(0, _zone) : go.GoString)?.__copy__(), (3 : go._internal.net.url.Url_t_encoding.T_encoding)), _host1:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L638"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L639"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
                };
                var __tmp__ = go._internal.net.url.Url__unescape._unescape((_host.__slice__(_zone, _i) : go.GoString)?.__copy__(), (4 : go._internal.net.url.Url_t_encoding.T_encoding)), _host2:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L642"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L643"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
                };
                var __tmp__ = go._internal.net.url.Url__unescape._unescape((_host.__slice__(_i) : go.GoString)?.__copy__(), (3 : go._internal.net.url.Url_t_encoding.T_encoding)), _host3:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L646"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L647"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L649"
                return { _0 : ((_host1 + _host2?.__copy__() : go.GoString) + _host3?.__copy__() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            };
        } else {
            var _i = (go._internal.strings.Strings_lastindex.lastIndex(_host?.__copy__(), (":" : go.GoString)) : go.GoInt);
            if (_i != ((-1 : go.GoInt))) {
                var _colonPort = ((_host.__slice__(_i) : go.GoString)?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L653"
                if (!go._internal.net.url.Url__validoptionalport._validOptionalPort(_colonPort?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L654"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid port %q after host" : go.GoString), new go.AnyInterface(_colonPort, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
                };
            };
        };
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L659"
        {
            {
                var __tmp__ = go._internal.net.url.Url__unescape._unescape(_host?.__copy__(), (3 : go._internal.net.url.Url_t_encoding.T_encoding));
                _host = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L660"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L662"
        return { _0 : _host?.__copy__(), _1 : (null : go.Error) };
    }

package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _parse(_rawURL:go.GoString, _viaRequest:Bool):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        var _rest:go.GoString = ("" : go.GoString);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L503"
        if (go._internal.net.url.Url__stringcontainsctlbyte._stringContainsCTLByte(_rawURL?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L504"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("net/url: invalid control character in URL" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L507"
        if (((_rawURL == (go.Go.str() : go.GoString)) && _viaRequest : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L508"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("empty url" : go.GoString)) };
        };
        var _url = (go.Go.setRef(({} : go._internal.net.url.Url_url.URL), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L512"
        if (_rawURL == (("*" : go.GoString))) {
            (@:checkr _url ?? throw "null pointer dereference").path = ("*" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L514"
            return { _0 : _url, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L519"
        {
            {
                var __tmp__ = go._internal.net.url.Url__getscheme._getScheme(_rawURL?.__copy__());
                (@:checkr _url ?? throw "null pointer dereference").scheme = @:tmpset0 __tmp__._0?.__copy__();
                _rest = @:tmpset0 __tmp__._1?.__copy__();
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L520"
                return { _0 : null, _1 : _err };
            };
        };
        (@:checkr _url ?? throw "null pointer dereference").scheme = go._internal.strings.Strings_tolower.toLower((@:checkr _url ?? throw "null pointer dereference").scheme?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L524"
        if ((go._internal.strings.Strings_hassuffix.hasSuffix(_rest?.__copy__(), ("?" : go.GoString)) && (go._internal.strings.Strings_count.count(_rest?.__copy__(), ("?" : go.GoString)) == (1 : go.GoInt)) : Bool)) {
            (@:checkr _url ?? throw "null pointer dereference").forceQuery = true;
            _rest = (_rest.__slice__(0, ((_rest.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        } else {
            {
                var __tmp__ = go._internal.strings.Strings_cut.cut(_rest?.__copy__(), ("?" : go.GoString));
                _rest = @:tmpset0 __tmp__._0?.__copy__();
                (@:checkr _url ?? throw "null pointer dereference").rawQuery = @:tmpset0 __tmp__._1?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L531"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), ("/" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L532"
            if ((@:checkr _url ?? throw "null pointer dereference").scheme != ((go.Go.str() : go.GoString))) {
                (@:checkr _url ?? throw "null pointer dereference").opaque = _rest?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L535"
                return { _0 : _url, _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L537"
            if (_viaRequest) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L538"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid URI for request" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L547"
            {
                var __tmp__ = go._internal.strings.Strings_cut.cut(_rest?.__copy__(), ("/" : go.GoString)), _segment:go.GoString = __tmp__._0, __0:go.GoString = __tmp__._1, __1:Bool = __tmp__._2;
                if (go._internal.strings.Strings_contains.contains(_segment?.__copy__(), (":" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L549"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("first path segment in URL cannot contain colon" : go.GoString)) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L553"
        if ((((((@:checkr _url ?? throw "null pointer dereference").scheme != (go.Go.str() : go.GoString)) || (!_viaRequest && !go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), ("///" : go.GoString)) : Bool) : Bool)) && go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), ("//" : go.GoString)) : Bool)) {
            var _authority:go.GoString = ("" : go.GoString);
            {
                final __tmp__0 = (_rest.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                final __tmp__1 = (go.Go.str() : go.GoString)?.__copy__();
                _authority = @:binopAssign __tmp__0;
                _rest = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L556"
            {
                var _i = (go._internal.strings.Strings_index.index(_authority?.__copy__(), ("/" : go.GoString)) : go.GoInt);
                if ((_i >= (0 : go.GoInt) : Bool)) {
                    {
                        final __tmp__0 = (_authority.__slice__(0, _i) : go.GoString)?.__copy__();
                        final __tmp__1 = (_authority.__slice__(_i) : go.GoString)?.__copy__();
                        _authority = @:binopAssign __tmp__0;
                        _rest = @:binopAssign __tmp__1;
                    };
                };
            };
            {
                var __tmp__ = go._internal.net.url.Url__parseauthority._parseAuthority(_authority?.__copy__());
                (@:checkr _url ?? throw "null pointer dereference").user = @:tmpset0 __tmp__._0;
                (@:checkr _url ?? throw "null pointer dereference").host = @:tmpset0 __tmp__._1?.__copy__();
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L560"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L561"
                return { _0 : null, _1 : _err };
            };
        } else if ((((@:checkr _url ?? throw "null pointer dereference").scheme != (go.Go.str() : go.GoString)) && go._internal.strings.Strings_hasprefix.hasPrefix(_rest?.__copy__(), ("/" : go.GoString)) : Bool)) {
            (@:checkr _url ?? throw "null pointer dereference").omitHost = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L573"
        {
            var _err = (_url._setPath(_rest?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L574"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L576"
        return { _0 : _url, _1 : (null : go.Error) };
    }

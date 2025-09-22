package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _parseQuery(_m:go._internal.net.url.Url_values.Values, _query:go.GoString):go.Error {
        var _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L933"
        while (_query != ((go.Go.str() : go.GoString))) {
            var _key:go.GoString = ("" : go.GoString);
            {
                var __tmp__ = go._internal.strings.Strings_cut.cut(_query?.__copy__(), ("&" : go.GoString));
                _key = @:tmpset0 __tmp__._0?.__copy__();
                _query = @:tmpset0 __tmp__._1?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L936"
            if (go._internal.strings.Strings_contains.contains(_key?.__copy__(), (";" : go.GoString))) {
                _err = go._internal.fmt.Fmt_errorf.errorf(("invalid semicolon separator in query" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L938"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L940"
            if (_key == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L941"
                continue;
            };
            var __tmp__ = go._internal.strings.Strings_cut.cut(_key?.__copy__(), ("=" : go.GoString)), _key:go.GoString = __tmp__._0, _value:go.GoString = __tmp__._1, __0:Bool = __tmp__._2;
            var __tmp__ = go._internal.net.url.Url_queryunescape.queryUnescape(_key?.__copy__()), _key:go.GoString = __tmp__._0, _err1:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L945"
            if (_err1 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L946"
                if (_err == null) {
                    _err = _err1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L949"
                continue;
            };
            {
                var __tmp__ = go._internal.net.url.Url_queryunescape.queryUnescape(_value?.__copy__());
                _value = @:tmpset0 __tmp__._0?.__copy__();
                _err1 = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L952"
            if (_err1 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L953"
                if (_err == null) {
                    _err = _err1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L956"
                continue;
            };
            _m[_key] = ((_m[_key] ?? (null : go.Slice<go.GoString>)).__append__(_value?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L960"
        return _err;
    }

package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function parseQuery(_query:go.GoString):{ var _0 : go._internal.net.url.Url_values.Values; var _1 : go.Error; } {
        var _m = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.url.Url_values.Values) : go._internal.net.url.Url_values.Values);
        var _err = (go._internal.net.url.Url__parsequery._parseQuery(_m, _query?.__copy__()) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L929"
        return { _0 : _m, _1 : _err };
    }

package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function queryUnescape(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L184"
        return go._internal.net.url.Url__unescape._unescape(_s?.__copy__(), (6 : go._internal.net.url.Url_t_encoding.T_encoding));
    }

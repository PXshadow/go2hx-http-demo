package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function queryEscape(_s:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L276"
        return go._internal.net.url.Url__escape._escape(_s?.__copy__(), (6 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__();
    }

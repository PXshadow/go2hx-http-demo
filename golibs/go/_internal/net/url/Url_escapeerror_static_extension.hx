package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.net.url.Url.EscapeError_asInterface) class EscapeError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.net.url.Url_escapeerror.EscapeError):go.GoString {
        @:recv var _e:go._internal.net.url.Url_escapeerror.EscapeError = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L87"
        return (("invalid URL escape " : go.GoString) + go._internal.strconv.Strconv_quote.quote((_e : go.GoString)?.__copy__())?.__copy__() : go.GoString)?.__copy__();
    }
}

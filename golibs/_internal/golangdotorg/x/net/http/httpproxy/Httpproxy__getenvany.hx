package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
function _getEnvAny(_names:haxe.Rest<go.GoString>):go.GoString {
        var _names = new go.Slice<go.GoString>(_names.length, 0, ..._names);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L99"
        if (_names != null) for (__0 => _n in _names) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L100"
            {
                var _val = (go._internal.os.Os_getenv.getenv(_n?.__copy__())?.__copy__() : go.GoString);
                if (_val != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L101"
                    return _val?.__copy__();
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L104"
        return (go.Go.str() : go.GoString)?.__copy__();
    }

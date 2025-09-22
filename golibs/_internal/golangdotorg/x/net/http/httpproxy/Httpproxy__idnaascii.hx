package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
function _idnaASCII(_v:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L309"
        if (_internal.golangdotorg.x.net.http.httpproxy.Httpproxy__isascii._isASCII(_v?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L310"
            return { _0 : _v?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L312"
        return _internal.golangdotorg.x.net.idna.Idna_lookup.lookup.toASCII(_v?.__copy__());
    }

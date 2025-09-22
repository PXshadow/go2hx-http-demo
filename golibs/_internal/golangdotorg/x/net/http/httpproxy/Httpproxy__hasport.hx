package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
function _hasPort(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L297"
        return (go._internal.strings.Strings_lastindex.lastIndex(_s?.__copy__(), (":" : go.GoString)) > go._internal.strings.Strings_lastindex.lastIndex(_s?.__copy__(), ("]" : go.GoString)) : Bool);
    }

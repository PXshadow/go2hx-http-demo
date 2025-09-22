package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
function _canonicalAddr(_url:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        var _addr = (_url.hostname()?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L285"
        {
            var __tmp__ = _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__idnaascii._idnaASCII(_addr?.__copy__()), _v:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                _addr = _v?.__copy__();
            };
        };
        var _port = (_url.port()?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L289"
        if (_port == ((go.Go.str() : go.GoString))) {
            _port = (_internal.golangdotorg.x.net.http.httpproxy.Httpproxy__portmap._portMap[(@:checkr _url ?? throw "null pointer dereference").scheme] ?? ("" : go.GoString))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L292"
        return go._internal.net.Net_joinhostport.joinHostPort(_addr?.__copy__(), _port?.__copy__())?.__copy__();
    }

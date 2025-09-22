package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function punycodeHostPort(_v:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L330"
        if (_internal.golangdotorg.x.net.http.httpguts.Httpguts__isascii._isASCII(_v?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L331"
            return { _0 : _v?.__copy__(), _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_v?.__copy__()), _host:go.GoString = __tmp__._0, _port:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L335"
        if (_err != null) {
            _host = _v?.__copy__();
            _port = (go.Go.str() : go.GoString)?.__copy__();
        };
        {
            var __tmp__ = _internal.golangdotorg.x.net.idna.Idna_toascii.toASCII(_host?.__copy__());
            _host = @:tmpset0 __tmp__._0?.__copy__();
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L343"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L346"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L348"
        if (_port == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L349"
            return { _0 : _host?.__copy__(), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L351"
        return { _0 : go._internal.net.Net_joinhostport.joinHostPort(_host?.__copy__(), _port?.__copy__())?.__copy__(), _1 : (null : go.Error) };
    }

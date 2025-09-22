package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function validHeaderFieldName(_v:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L202"
        if ((_v.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L203"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L205"
        if (_v != null) for (__0 => _r in _v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L206"
            if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_istokenrune.isTokenRune(_r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L207"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L210"
        return true;
    }

package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function _isNotToken(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L101"
        return !_internal.golangdotorg.x.net.http.httpguts.Httpguts_istokenrune.isTokenRune(_r);
    }

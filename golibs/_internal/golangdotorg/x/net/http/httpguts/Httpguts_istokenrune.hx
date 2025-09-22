package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function isTokenRune(_r:go.GoInt32):Bool {
        var _i = (_r : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L97"
        return ((_i < (_internal.golangdotorg.x.net.http.httpguts.Httpguts__istokentable._isTokenTable.length) : Bool) && _internal.golangdotorg.x.net.http.httpguts.Httpguts__istokentable._isTokenTable[(_i : go.GoInt)] : Bool);
    }

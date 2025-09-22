package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function _trimOWS(_x:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L126"
        while ((((_x.length) > (0 : go.GoInt) : Bool) && _internal.golangdotorg.x.net.http.httpguts.Httpguts__isows._isOWS(_x[(0 : go.GoInt)]) : Bool)) {
            _x = (_x.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L129"
        while ((((_x.length) > (0 : go.GoInt) : Bool) && _internal.golangdotorg.x.net.http.httpguts.Httpguts__isows._isOWS(_x[((_x.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
            _x = (_x.__slice__(0, ((_x.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L132"
        return _x?.__copy__();
    }

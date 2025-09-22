package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function validTrailerHeader(_name:go.GoString):Bool {
        _name = go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_name?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/guts.go#L22"
        if ((go._internal.strings.Strings_hasprefix.hasPrefix(_name?.__copy__(), ("If-" : go.GoString)) || (_internal.golangdotorg.x.net.http.httpguts.Httpguts__badtrailer._badTrailer[_name] ?? false) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/guts.go#L23"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/guts.go#L25"
        return true;
    }

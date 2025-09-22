package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function validHeaderFieldValue(_v:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L309"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_v.length) : Bool)) {
                var _b = (_v[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L311"
                if ((_internal.golangdotorg.x.net.http.httpguts.Httpguts__isctl._isCTL(_b) && !_internal.golangdotorg.x.net.http.httpguts.Httpguts__islws._isLWS(_b) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L312"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L315"
        return true;
    }

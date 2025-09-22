package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function _isASCII(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L319"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L320"
                if ((_s[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L321"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L324"
        return true;
    }

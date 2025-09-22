package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function _headerValueContainsToken(_v:go.GoString, _token:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L140"
        {
            var _comma = (go._internal.strings.Strings_indexbyte.indexByte(_v?.__copy__(), (44 : go.GoUInt8)) : go.GoInt);
            while (_comma != ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L141"
                if (_internal.golangdotorg.x.net.http.httpguts.Httpguts__tokenequal._tokenEqual(_internal.golangdotorg.x.net.http.httpguts.Httpguts__trimows._trimOWS((_v.__slice__(0, _comma) : go.GoString).__copy__()).__copy__(), _token.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L142"
                    return true;
                };
_v = (_v.__slice__((_comma + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__();
                _comma = go._internal.strings.Strings_indexbyte.indexByte(_v?.__copy__(), (44 : go.GoUInt8));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L146"
        return _internal.golangdotorg.x.net.http.httpguts.Httpguts__tokenequal._tokenEqual(_internal.golangdotorg.x.net.http.httpguts.Httpguts__trimows._trimOWS(_v?.__copy__())?.__copy__(), _token?.__copy__());
    }

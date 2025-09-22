package _internal.golangdotorg.x.net.http.httpguts;
import go._internal.net.textproto.Textproto;
import go._internal.strings.Strings;
import go._internal.net.Net;
import _internal.golangdotorg.x.net.idna.Idna;
function _tokenEqual(_t1:go.GoString, _t2:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L159"
        if ((_t1.length) != ((_t2.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L160"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L162"
        if (_t1 != null) for (_i => _b in _t1) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L163"
            if ((_b >= (128 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L165"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L167"
            if (_internal.golangdotorg.x.net.http.httpguts.Httpguts__lowerascii._lowerASCII((_b : go.GoUInt8)) != (_internal.golangdotorg.x.net.http.httpguts.Httpguts__lowerascii._lowerASCII(_t2[(_i : go.GoInt)]))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L168"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpguts/httplex.go#L171"
        return true;
    }

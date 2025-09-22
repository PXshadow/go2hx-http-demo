package go._internal.net.http.internal.ascii;
import go._internal.strings.Strings;
function equalFold(_s:go.GoString, _t:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L15"
        if ((_s.length) != ((_t.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L16"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L18"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L19"
                if (go._internal.net.http.internal.ascii.Ascii__lower._lower(_s[(_i : go.GoInt)]) != (go._internal.net.http.internal.ascii.Ascii__lower._lower(_t[(_i : go.GoInt)]))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L20"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L23"
        return true;
    }

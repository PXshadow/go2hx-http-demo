package go._internal.net.http.internal.ascii;
import go._internal.strings.Strings;
function is_(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L47"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L48"
                if ((_s[(_i : go.GoInt)] > (127 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L49"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L52"
        return true;
    }

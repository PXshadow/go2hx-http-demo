package go._internal.net.http.internal.ascii;
import go._internal.strings.Strings;
function _lower(_b:go.GoUInt8):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L28"
        if ((((65 : go.GoUInt8) <= _b : Bool) && (_b <= (90 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L29"
            return (_b + (32 : go.GoUInt8) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L31"
        return _b;
    }

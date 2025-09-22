package go._internal.net.http.internal.ascii;
import go._internal.strings.Strings;
function isPrint(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L37"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L38"
                if (((_s[(_i : go.GoInt)] < (32 : go.GoUInt8) : Bool) || (_s[(_i : go.GoInt)] > (126 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L39"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/ascii/print.go#L42"
        return true;
    }

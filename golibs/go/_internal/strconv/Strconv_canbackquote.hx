package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function canBackquote(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L216"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_s?.__copy__()), _r:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
            _s = (_s.__slice__(_wid) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L219"
            if ((_wid > (1 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L220"
                if (_r == ((65279 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L221"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L223"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L225"
            if (_r == ((65533 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L226"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L228"
            if ((((((_r < (32 : go.GoInt32) : Bool) && (_r != (9 : go.GoInt32)) : Bool)) || _r == ((96 : go.GoInt32)) : Bool) || (_r == (127 : go.GoInt32)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L229"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L232"
        return true;
    }

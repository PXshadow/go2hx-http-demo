package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function formatBool(_b:Bool):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L22"
        if (_b) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L23"
            return ("true" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L25"
        return ("false" : go.GoString);
    }

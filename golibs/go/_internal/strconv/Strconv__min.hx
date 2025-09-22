package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _min(_a:go.GoInt, _b:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L573"
        if ((_a < _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L574"
            return _a;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L576"
        return _b;
    }

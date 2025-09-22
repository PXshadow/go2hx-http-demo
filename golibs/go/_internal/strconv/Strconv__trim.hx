package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _trim(_a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L72"
        while ((((@:checkr _a ?? throw "null pointer dereference")._nd > (0 : go.GoInt) : Bool) && ((@:checkr _a ?? throw "null pointer dereference")._d[((@:checkr _a ?? throw "null pointer dereference")._nd - (1 : go.GoInt) : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L73"
            (@:checkr _a ?? throw "null pointer dereference")._nd--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L75"
        if ((@:checkr _a ?? throw "null pointer dereference")._nd == ((0 : go.GoInt))) {
            (@:checkr _a ?? throw "null pointer dereference")._dp = (0 : go.GoInt);
        };
    }

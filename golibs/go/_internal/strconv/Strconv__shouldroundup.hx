package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _shouldRoundUp(_a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _nd:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L336"
        if (((_nd < (0 : go.GoInt) : Bool) || (_nd >= (@:checkr _a ?? throw "null pointer dereference")._nd : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L337"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L339"
        if ((((@:checkr _a ?? throw "null pointer dereference")._d[(_nd : go.GoInt)] == (53 : go.GoUInt8)) && ((_nd + (1 : go.GoInt) : go.GoInt) == (@:checkr _a ?? throw "null pointer dereference")._nd) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L341"
            if ((@:checkr _a ?? throw "null pointer dereference")._trunc) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L342"
                return true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L344"
            return ((_nd > (0 : go.GoInt) : Bool) && (((((@:checkr _a ?? throw "null pointer dereference")._d[(_nd - (1 : go.GoInt) : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8)) % (2 : go.GoUInt8) : go.GoUInt8) != (0 : go.GoUInt8)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L347"
        return ((@:checkr _a ?? throw "null pointer dereference")._d[(_nd : go.GoInt)] >= (53 : go.GoUInt8) : Bool);
    }

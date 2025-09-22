package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _prefixIsLessThan(_b:go.Slice<go.GoUInt8>, _s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L257"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L258"
                if ((_i >= (_b.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L259"
                    return true;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L261"
                if (_b[(_i : go.GoInt)] != (_s[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L262"
                    return (_b[(_i : go.GoInt)] < _s[(_i : go.GoInt)] : Bool);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L265"
        return false;
    }

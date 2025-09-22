package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _bsearch16(_a:go.Slice<go.GoUInt16>, _x:go.GoUInt16):go.GoInt {
        var __tv0 = (0 : go.GoInt), __tv1 = (_a.length : go.GoInt);
var _j = __tv1, _i = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L505"
        while ((_i < _j : Bool)) {
            var _h = (_i + (((_j - _i : go.GoInt)) >> (1i64 : go.GoUInt64) : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L507"
            if ((_a[(_h : go.GoInt)] < _x : Bool)) {
                _i = (_h + (1 : go.GoInt) : go.GoInt);
            } else {
                _j = _h;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L513"
        return _i;
    }

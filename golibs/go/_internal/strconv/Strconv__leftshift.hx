package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _leftShift(_a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _k:go.GoUInt):Void {
        var _delta = (go._internal.strconv.Strconv__leftcheats._leftcheats[(_k : go.GoInt)]._delta : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L271"
        if (go._internal.strconv.Strconv__prefixislessthan._prefixIsLessThan(((@:checkr _a ?? throw "null pointer dereference")._d.__slice__((0 : go.GoInt), (@:checkr _a ?? throw "null pointer dereference")._nd) : go.Slice<go.GoUInt8>), go._internal.strconv.Strconv__leftcheats._leftcheats[(_k : go.GoInt)]._cutoff?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L272"
            _delta--;
        };
        var _r = ((@:checkr _a ?? throw "null pointer dereference")._nd : go.GoInt);
        var _w = ((@:checkr _a ?? throw "null pointer dereference")._nd + _delta : go.GoInt);
        var _n:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L280"
        {
            _r--;
            while ((_r >= (0 : go.GoInt) : Bool)) {
                _n = (_n + ((((((@:checkr _a ?? throw "null pointer dereference")._d[(_r : go.GoInt)] : go.GoUInt) - (48u32 : go.GoUInt) : go.GoUInt)) << _k : go.GoUInt)) : go.GoUInt);
var _quo = (_n / (10u32 : go.GoUInt) : go.GoUInt);
var _rem = (_n - ((10u32 : go.GoUInt) * _quo : go.GoUInt) : go.GoUInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L284"
                _w--;
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L285"
                if ((_w < ((@:checkr _a ?? throw "null pointer dereference")._d.length) : Bool)) {
                    (@:checkr _a ?? throw "null pointer dereference")._d[(_w : go.GoInt)] = ((_rem + (48u32 : go.GoUInt) : go.GoUInt) : go.GoUInt8);
                } else if (_rem != ((0u32 : go.GoUInt))) {
                    (@:checkr _a ?? throw "null pointer dereference")._trunc = true;
                };
_n = _quo;
                _r--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L294"
        while ((_n > (0u32 : go.GoUInt) : Bool)) {
            var _quo = (_n / (10u32 : go.GoUInt) : go.GoUInt);
            var _rem = (_n - ((10u32 : go.GoUInt) * _quo : go.GoUInt) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L297"
            _w--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L298"
            if ((_w < ((@:checkr _a ?? throw "null pointer dereference")._d.length) : Bool)) {
                (@:checkr _a ?? throw "null pointer dereference")._d[(_w : go.GoInt)] = ((_rem + (48u32 : go.GoUInt) : go.GoUInt) : go.GoUInt8);
            } else if (_rem != ((0u32 : go.GoUInt))) {
                (@:checkr _a ?? throw "null pointer dereference")._trunc = true;
            };
            _n = _quo;
        };
        (@:checkr _a ?? throw "null pointer dereference")._nd = ((@:checkr _a ?? throw "null pointer dereference")._nd + (_delta) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L307"
        if (((@:checkr _a ?? throw "null pointer dereference")._nd >= ((@:checkr _a ?? throw "null pointer dereference")._d.length) : Bool)) {
            (@:checkr _a ?? throw "null pointer dereference")._nd = ((@:checkr _a ?? throw "null pointer dereference")._d.length);
        };
        (@:checkr _a ?? throw "null pointer dereference")._dp = ((@:checkr _a ?? throw "null pointer dereference")._dp + (_delta) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L311"
        go._internal.strconv.Strconv__trim._trim(_a);
    }

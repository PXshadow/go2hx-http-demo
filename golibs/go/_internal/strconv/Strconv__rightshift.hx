package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _rightShift(_a:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _k:go.GoUInt):Void {
        var _r = (0 : go.GoInt);
        var _w = (0 : go.GoInt);
        var _n:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L116"
        while ((_n >> _k : go.GoUInt) == ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L117"
            if ((_r >= (@:checkr _a ?? throw "null pointer dereference")._nd : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L118"
                if (_n == ((0u32 : go.GoUInt))) {
                    (@:checkr _a ?? throw "null pointer dereference")._nd = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L121"
                    return;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L123"
                while ((_n >> _k : go.GoUInt) == ((0u32 : go.GoUInt))) {
                    _n = (_n * (10u32 : go.GoUInt) : go.GoUInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L125"
                    _r++;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L127"
                break;
            };
var _c = ((@:checkr _a ?? throw "null pointer dereference")._d[(_r : go.GoInt)] : go.GoUInt);
_n = (((_n * (10u32 : go.GoUInt) : go.GoUInt) + _c : go.GoUInt) - (48u32 : go.GoUInt) : go.GoUInt);
            _r++;
        };
        (@:checkr _a ?? throw "null pointer dereference")._dp = ((@:checkr _a ?? throw "null pointer dereference")._dp - ((_r - (1 : go.GoInt) : go.GoInt)) : go.GoInt);
        var _mask:go.GoUInt = ((((1u32 : go.GoUInt) << _k : go.GoUInt)) - (1u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L137"
        while ((_r < (@:checkr _a ?? throw "null pointer dereference")._nd : Bool)) {
            var _c = ((@:checkr _a ?? throw "null pointer dereference")._d[(_r : go.GoInt)] : go.GoUInt);
var _dig = (_n >> _k : go.GoUInt);
_n = (_n & (_mask) : go.GoUInt);
(@:checkr _a ?? throw "null pointer dereference")._d[(_w : go.GoInt)] = ((_dig + (48u32 : go.GoUInt) : go.GoUInt) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L142"
            _w++;
_n = (((_n * (10u32 : go.GoUInt) : go.GoUInt) + _c : go.GoUInt) - (48u32 : go.GoUInt) : go.GoUInt);
            _r++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L147"
        while ((_n > (0u32 : go.GoUInt) : Bool)) {
            var _dig = (_n >> _k : go.GoUInt);
            _n = (_n & (_mask) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L150"
            if ((_w < ((@:checkr _a ?? throw "null pointer dereference")._d.length) : Bool)) {
                (@:checkr _a ?? throw "null pointer dereference")._d[(_w : go.GoInt)] = ((_dig + (48u32 : go.GoUInt) : go.GoUInt) : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L152"
                _w++;
            } else if ((_dig > (0u32 : go.GoUInt) : Bool)) {
                (@:checkr _a ?? throw "null pointer dereference")._trunc = true;
            };
            _n = (_n * (10u32 : go.GoUInt) : go.GoUInt);
        };
        (@:checkr _a ?? throw "null pointer dereference")._nd = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L160"
        go._internal.strconv.Strconv__trim._trim(_a);
    }
